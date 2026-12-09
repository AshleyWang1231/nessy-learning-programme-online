'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');

test('Island 1 opens the playable game directly and still offers the lesson list',async()=>{
  const buttons=[{dataset:{island:'1'},addEventListener(type,fn){this.click=fn;}}];
  const app={innerHTML:'',querySelectorAll(selector){return selector==='[data-island]'?buttons:[];}};
  const home={};
  const location={hash:'',href:''};
  const data={islands:[{number:1,lessons:[]}]};
  const c={document:{getElementById:id=>id==='app'?app:home},location,
    fetch:async url=>({ok:true,json:async()=>url==='course-index.json'?data:{}}),
    NessyCourseGames:{'106217':2},NessyBrainGames:{},scrollTo(){},localStorage:{getItem(){return null;}}};
  c.window=c;
  vm.runInNewContext(fs.readFileSync(require.resolve('../course.js'),'utf8'),c);
  await new Promise(r=>setImmediate(r));
  assert.match(app.innerHTML,/View lessons/);
  buttons[0].click();
  assert.equal(location.href,'course-game.html?stage=106217');
});
