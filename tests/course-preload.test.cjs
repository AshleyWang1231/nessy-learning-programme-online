'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');

function prefetch({saveData = false, modern = true} = {}) {
  const links = [];
  const c = {
    navigator: {connection: {saveData}},
    WebAssembly: {validate: () => modern}, Uint8Array,
    document: {createElement: () => ({}), head: {append: link => links.push(link)}},
    setTimeout: fn => fn(),
  };
  c.window = c;
  vm.runInNewContext(fs.readFileSync(require.resolve('../course-preload.js'), 'utf8'), c);
  return links.map(link => link.href);
}

test('preloads only the compatible Ruffle runtime and the island game', () => {
  const modern = prefetch();
  assert.ok(modern.includes('ruffle/172de42e6619eac8f371.wasm'));
  assert.ok(!modern.includes('ruffle/878d548199cddef07035.wasm'));
  assert.ok(modern.includes('resources/games/gorilla_tickler/gorilla_tickler_course.swf'));
  assert.ok(prefetch({modern:false}).includes('ruffle/878d548199cddef07035.wasm'));
});

test('does not preload on a data-saving connection', () => {
  assert.equal(prefetch({saveData:true}).length, 0);
});
