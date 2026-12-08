'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const {convertStage} = require('../scripts/wordlist-adapter.cjs');
const sample = require('./wordlist-106217.sample.json');

test('preserves the actual stage words and their distinct audio references', () => {
  const result = convertStage(sample);
  assert.equal(result.stageId, '106217');
  assert.deepEqual(result.words.map(w => w.text), ['cat','fat','hat','sat','can','fan','man','ran','van','has']);
  assert.equal(new Set(result.words.map(w => w.audioPath)).size, 10);
  assert.match(result.xml, /^<list name="cvc a" location="" sentence="">/);
  assert.match(result.xml, /<word soundFileName="new_9\.mp3">has<\/word>/);
  assert.equal(result.words[9].filename, 'new_9.mp3');
  assert.match(result.words[9].audioPath, /^\/media\//);
});

test('escapes words in generated XML', () => {
  const row = {...sample[0]};
  const data = JSON.parse(row.links_json); data.word[0][0].text = 'a & <b>'; row.links_json = JSON.stringify(data);
  assert.match(convertStage([row]).xml, /a &amp; &lt;b&gt;/);
});

test('rejects mixed stages, missing audio and duplicate words', () => {
  assert.throws(() => convertStage([sample[0], {...sample[1], stage_id:'other'}]), /stage/);
  const row = {...sample[0]}; const data = JSON.parse(row.links_json); data.word[0][0].audio = ''; row.links_json = JSON.stringify(data);
  assert.throws(() => convertStage([row]), /audio/);
  assert.throws(() => convertStage([sample[0],sample[0]]), /duplicate/);
});

test('rejects malformed or unsafe media paths', () => {
  for (const bad of ['/media/../secret.mp3','https://evil.invalid/x.mp3','/media/a/x.mp3?x=1','/media/a/%2e%2e.mp3']) {
    const row = {...sample[0]}; const data = JSON.parse(row.links_json); data.word[0][0].audio = bad; row.links_json = JSON.stringify(data);
    assert.throws(() => convertStage([row]), /audio/);
  }
});
