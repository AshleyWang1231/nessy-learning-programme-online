'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const {createPersistenceQueue} = require('../course-persistence.js');

test('flush waits for the latest write and serializes snapshots', async () => {
  const writes = [], releases = [];
  const q = createPersistenceQueue(value => new Promise(resolve => { writes.push(value); releases.push(resolve); }));
  q.mark('first');
  const first = q.flush();
  await new Promise(r => setImmediate(r));
  q.mark('second');
  const second = q.flush();
  await new Promise(r => setImmediate(r));
  assert.deepEqual(writes, ['first']);
  releases.shift()(true); await first;
  await new Promise(r => setImmediate(r));
  assert.deepEqual(writes, ['first','second']);
  let finished=false; second.then(()=>finished=true);
  await new Promise(r => setImmediate(r)); assert.equal(finished,false);
  releases.shift()(true); assert.equal(await second,true);
});

test('failed writes stay dirty and can be retried', async () => {
  let calls=0;
  const q=createPersistenceQueue(async () => ++calls>1);
  q.mark('value');
  assert.equal(await q.flush(),false);
  assert.equal(await q.flush(),true);
  assert.equal(calls,2);
});

test('a reset queued behind an in-flight save is the final persisted snapshot', async () => {
  const writes=[], releases=[];
  const q=createPersistenceQueue(snapshot => new Promise(resolve => {writes.push(snapshot); releases.push(resolve);}));
  q.mark({progress: 'old'});
  const saving=q.flush();
  await new Promise(r=>setImmediate(r));
  q.mark({progress: null});
  const resetting=q.flush();
  releases.shift()(true); await saving;
  await new Promise(r=>setImmediate(r));
  assert.deepEqual(writes,[{progress:'old'},{progress:null}]);
  releases.shift()(true);
  assert.equal(await resetting,true);
  assert.equal(writes.at(-1).progress,null);
});
