const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
test('Island 1 fills the browser without requesting native fullscreen',async()=>{
  const buttons=[{dataset:{island:'1'},addEventListener(type,fn){this.click=fn;}}];
  const app={innerHTML:'',querySelectorAll(selector){return selector==='[data-island]'?buttons:[];}};
  let fullscreen=0, shell;
  const document={getElementById:id=>id==='app'?app:{},createElement(tag){const e={tag,style:{},setAttribute(){},append(child){this.child=child;},requestFullscreen(){fullscreen++;return Promise.resolve();}};if(tag==='div')shell=e;return e;},body:{append(){}},addEventListener(){}};
  const c={document,location:{hash:'',href:'',origin:'http://localhost'},addEventListener(){},fetch:async url=>({ok:true,json:async()=>url==='course-index.json'?{islands:[{number:1,lessons:[]}]}:{}}),NessyCourseGames:{'106217':2},NessyBrainGames:{},scrollTo(){},localStorage:{getItem(){return null;}}};
  c.window=c;
  vm.runInNewContext(fs.readFileSync(require.resolve('../course.js'),'utf8'),c);
  await new Promise(r=>setImmediate(r));
  assert.doesNotMatch(app.innerHTML,/View lessons|Coming later/);
  buttons[0].click();
  assert.equal(fullscreen,0);
  assert.equal(shell.child.src,'course-game.html?stage=106217');
});
