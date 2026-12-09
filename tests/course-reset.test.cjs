'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const vm = require('node:vm');
const fs = require('node:fs');
const {createPersistenceQueue} = require('../course-persistence.js');

test('reset waits for pending profile save and clears only course results', async () => {
  const stored=new Map(), writes=[], release=[];
  const database={transaction() {
    const tx={objectStore(){return {put(value,key){
      writes.push(value);
      release.push(()=>{stored.set(key,value);tx.oncomplete();});
    }}}}; return tx;
  }};
  const indexedDB={open(){const request={};queueMicrotask(()=>{request.result=database;request.onsuccess();});return request;}};
  const storage={'nessy.course.stage.106217':'result','unrelated':'keep',removeItem(key){delete this[key];}};
  let reloaded=false;
  const c={TextEncoder,TextDecoder,indexedDB,localStorage:storage,location:{reload(){reloaded=true;}},
    navigator:{},document:{addEventListener(){}},addEventListener(){},setTimeout,clearTimeout,
    requestAnimationFrame(){},Event:class {},screen:{width:1,height:1},alert(){throw Error('unexpected alert');},
    NessyCoursePersistence:{createPersistenceQueue},dispatchEvent(){}};
  c.window=c;
  vm.runInNewContext(fs.readFileSync(require.resolve('../course-host.js'),'utf8'),c);
  c.nlpHost('FileSystem.saveFile',['test/profile','old']);
  const pending=c.nlpCourseCommit();
  await new Promise(r=>setImmediate(r));
  const reset=c.nlpReset();
  await new Promise(r=>setImmediate(r));
  assert.equal(writes.length,1);
  release.shift()(); await pending;
  await new Promise(r=>setImmediate(r));
  assert.equal(writes.length,2);
  release.shift()(); await reset;
  assert.equal(reloaded,true);
  assert.equal(stored.get('state').o.length,0);
  assert.equal(storage['nessy.course.stage.106217'],undefined);
  assert.equal(storage.unrelated,'keep');
});
