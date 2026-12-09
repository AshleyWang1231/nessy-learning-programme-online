'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const {createStageResultReceiver} = require('../stage-results.js');

test('accepts a matching result once and records the exact stage and score', () => {
  const stored = [];
  const r = createStageResultReceiver({stageId:'106217', gameId:'JP7IM4NZ', total:10, save:x=>stored.push(x)});
  assert.equal(r.accept('JP7IM4NZ',8,2,true,'01:10'), false);
  assert.equal(r.start(), true);
  assert.equal(r.accept('JP7IM4NZ',8,2,true,'01:10'), true);
  assert.equal(r.accept('JP7IM4NZ',8,2,true,'01:10'), false);
  assert.deepEqual(stored,[{stageId:'106217',gameId:'JP7IM4NZ',hits:8,misses:2,time:'01:10'}]);
});

test('ignores wrong games, multiplayer, malformed scores and abandoned attempts', () => {
  const stored = [];
  const r = createStageResultReceiver({stageId:'106224',gameId:'JP7IM4NZ',total:10,save:x=>stored.push(x)});
  r.start();
  for(const args of [['other',10,0,true,''],['JP7IM4NZ',10,0,false,''],['JP7IM4NZ',-1,11,true,''],['JP7IM4NZ',9,0,true,''],['JP7IM4NZ',1.5,8.5,true,'']]) assert.equal(r.accept(...args),false);
  r.cancel();
  assert.equal(r.accept('JP7IM4NZ',10,0,true,''),false);
  assert.deepEqual(stored,[]);
});

test('a failed save remains retryable and a second start cannot replace a live attempt', () => {
  let calls=0;
  const r=createStageResultReceiver({stageId:'106217',gameId:'JP7IM4NZ',total:10,save:()=>{if(++calls===1) throw Error('storage unavailable');}});
  assert.equal(r.start(),true); assert.equal(r.start(),false);
  assert.throws(()=>r.accept('JP7IM4NZ',0,10,true,''),/storage unavailable/);
  assert.equal(r.accept('JP7IM4NZ',0,10,true,''),true);
});

test('an early Brain Drain result records answered and planned questions separately', () => {
  const saved=[];
  const r=createStageResultReceiver({stageId:'106477',gameId:'SC16IR93',total:10,allowEarlyEnd:true,save:x=>saved.push(x)});
  r.start();
  assert.equal(r.accept('SC16IR93',0,4,true,'01:17'),true);
  assert.deepEqual(saved,[{stageId:'106477',gameId:'SC16IR93',hits:0,misses:4,time:'01:17',total:10,endedEarly:true}]);
});
