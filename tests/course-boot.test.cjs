'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const vm = require('node:vm');
const fs = require('node:fs');
const {createPersistenceQueue} = require('../course-persistence.js');

async function boot(bundle, saved = null) {
  const requested = [];
  const path = 'user/records/_profile.nlp';
  const database = {transaction() { return {objectStore() { return {get() {
    const q = {}; queueMicrotask(() => {q.result = saved; q.onsuccess();}); return q;
  }}; }}; }};
  const indexedDB = {open() { const q = {}; queueMicrotask(() => {q.result = database; q.onsuccess();}); return q; }};
  const c = {TextEncoder,TextDecoder,indexedDB,navigator:{},location:{search:''},document:{addEventListener(){}},
    addEventListener(){},setTimeout,clearTimeout,requestAnimationFrame(){},Event:class {},screen:{width:1,height:1},
    NessyCoursePersistence:{createPersistenceQueue},dispatchEvent(){},initSqlJs:async()=>({}),
    atob: s => Buffer.from(s,'base64').toString('binary'),
    fetch: async url => {
      requested.push(url);
      if (url === 'manifest.json') return {ok:true,json:async()=>({files:{[path]:3},dirs:[]})};
      if (url === 'course-starter-data.json') return {ok:bundle !== null,json:async()=>bundle};
      if (url === path) return {ok:true,arrayBuffer:async()=>Uint8Array.from([1,2,3]).buffer};
      throw Error('Unexpected request: ' + url);
    }};
  c.window=c;
  vm.runInNewContext(fs.readFileSync(require.resolve('../course-host.js'),'utf8'),c);
  await c.nlpBoot(()=>{});
  return {requested,c,path};
}

test('loads starter databases from one bundle without separate requests',async()=>{
  const f=await boot({'user/records/_profile.nlp':'AQID'});
  assert.ok(f.requested.includes('course-starter-data.json'));
  assert.ok(!f.requested.includes(f.path));
  assert.equal(f.c.nlpHost('FileSystem.getFileSize',[f.path]),3);
});

test('falls back to original database file when bundled data is unavailable',async()=>{
  const f=await boot(null);
  assert.ok(f.requested.includes(f.path));
  assert.equal(f.c.nlpHost('FileSystem.getFileSize',[f.path]),3);
});

test('saved database takes precedence over starter data',async()=>{
  const path='user/records/_profile.nlp';
  const f=await boot({[path]:'AQID'},{o:[[path,new TextEncoder().encode('saved')]],d:[],n:[]});
  assert.ok(!f.requested.includes(path));
  assert.equal(f.c.nlpHost('FileSystem.loadFile',[path]),'saved');
});

test('rejects a starter file with an unexpected size',async()=>{
  const f=await boot({'user/records/_profile.nlp':'AQI='});
  assert.ok(f.requested.includes(f.path));
});

test('starter bundle matches the packaged databases',()=>{
  const bundle=JSON.parse(fs.readFileSync(require.resolve('../course-starter-data.json'),'utf8'));
  const manifest=JSON.parse(fs.readFileSync(require.resolve('../manifest.json'),'utf8'));
  const files=Object.keys(manifest.files).filter(name=>name.startsWith('user/') && name.endsWith('.nlp')).sort();
  assert.deepEqual(Object.keys(bundle).sort(),files);
  for (const file of files) assert.deepEqual(Buffer.from(bundle[file],'base64'),fs.readFileSync(require('node:path').join(__dirname,'..',file)));
});
