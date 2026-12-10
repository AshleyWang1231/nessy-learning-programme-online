'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
const receiver=require('../stage-results.js');

function fixture(commit, stage='106217') {
  const events={}, backEvents={}, entries=new Map();
  const back={href:'http://localhost/index.html#lesson-1-2',addEventListener(k,f){backEvents[k]=f;}};
  const status={setAttribute(){},textContent:''};
  const c={URLSearchParams,location:{search:'?stage='+stage,href:''},setTimeout:fn=>fn(),addEventListener(){},
    document:{createElement(){return status;},addEventListener(k,f){(events[k]??=[]).push(f);},
      body:{append(){}},querySelector(){return {nlpLaunchProbe(){return true;}};},getElementById(){return back;}},
    localStorage:{setItem(k,v){entries.set(k,v);}},NessyStageResults:receiver,NessyCourseGames:{'106217':2},NessyBrainGames:{'106477':8},nlpCourseCommit:commit};
  c.window=c;vm.runInNewContext(fs.readFileSync(require.resolve('../course-game.js'),'utf8'),c);
  for(const f of events.DOMContentLoaded)f();
  c.nlpProbeHomeReady();
  return {c,status,entries,backEvents};
}

test('completion and return wait for the legacy database commit',async()=>{
  let release;const f=fixture(()=>new Promise(r=>release=r));
  f.c.nlpProbeGameResults('JP7IM4NZ',8,2,true,'01:00',false,'stage_106217');
  assert.equal(f.entries.size,0);
  let prevented=false;
  const returning=f.backEvents.click({preventDefault(){prevented=true;}});
  assert.equal(prevented,true);assert.equal(f.c.location.href,'');
  release(true);await returning;
  assert.equal(JSON.parse(f.entries.get('nessy.course.stage.106217')).hits,8);
  assert.match(f.c.location.href,/index\.html$/);
});

test('Brain Drain early end is saved with actual answers and returns to its lesson',async()=>{
  const f=fixture(async()=>true,'106477');
  f.c.nlpProbeGameResults('SC16IR93',0,4,true,'01:17',false,'stage_106477');
  await new Promise(r=>setImmediate(r));
  const saved=JSON.parse(f.entries.get('nessy.course.stage.106477'));
  assert.equal(saved.misses,4);assert.equal(saved.total,10);assert.equal(saved.endedEarly,true);
  assert.match(f.status.textContent,/4 answered/);
});

test('a failed legacy commit does not record a completed activity',async()=>{
  const f=fixture(async()=>false);
  f.c.nlpProbeGameResults('JP7IM4NZ',8,2,true,'01:00',false,'stage_106217');
  await new Promise(r=>setImmediate(r));
  assert.equal(f.entries.size,0);
  assert.match(f.status.textContent,/could not be saved/);
});

test('replaying the same activity records a new result, but another word list is ignored',async()=>{
  const f=fixture(async()=>true);
  f.c.nlpProbeGameResults('JP7IM4NZ',8,2,true,'01:00',false,'stage_106217');
  await new Promise(r=>setImmediate(r));
  assert.equal(JSON.parse(f.entries.get('nessy.course.stage.106217')).hits,8);
  f.c.nlpProbeGameStarted('JP7IM4NZ','stage_106217');
  f.c.nlpProbeGameResults('JP7IM4NZ',9,1,true,'00:50',false,'stage_106217');
  await new Promise(r=>setImmediate(r));
  assert.equal(JSON.parse(f.entries.get('nessy.course.stage.106217')).hits,9);
  f.c.nlpProbeGameStarted('JP7IM4NZ','cvc a');
  f.c.nlpProbeGameResults('JP7IM4NZ',10,0,true,'00:40',false,'cvc a');
  await new Promise(r=>setImmediate(r));
  assert.equal(JSON.parse(f.entries.get('nessy.course.stage.106217')).hits,9);
});
test('embedded return waits for profile commit and sends the saved nugget total',async()=>{
  let release; const f=fixture(()=>new Promise(r=>release=r));
  const messages=[];
  f.c.parent={postMessage(message,origin){messages.push({message,origin});}};
  f.c.location.origin='http://localhost';
  f.c.nlpCourseNuggets=()=>7;
  let prevented=false;
  const returning=f.backEvents.click({preventDefault(){prevented=true;}});
  assert.equal(prevented,true); assert.equal(messages.length,0);
  release(true); await returning;
  assert.equal(messages[0].message.nuggets,7);
  assert.equal(messages[0].message.hash,'');
});
