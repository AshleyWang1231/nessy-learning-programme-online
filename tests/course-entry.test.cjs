const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
test('Island 1 fills the browser without requesting native fullscreen',async()=>{
  const buttons=[{dataset:{island:'1'},addEventListener(type,fn){this.click=fn;}}];
  const app={innerHTML:'',querySelectorAll(selector){return selector==='[data-island]'?buttons:[];}};
  let fullscreen=0, shell;
  const document={getElementById:id=>id==='app'?app:{},createElement(tag){const e={tag,style:{},setAttribute(){},append(child){this.child=child;},requestFullscreen(){fullscreen++;return Promise.resolve();}};if(tag==='div')shell=e;return e;},body:{append(){}},addEventListener(){}};
  const c={document,location:{hash:'',href:'',origin:'http://localhost'},addEventListener(){},fetch:async url=>({ok:true,json:async()=>url==='course-index.json'?{islands:[{number:1,lessons:[]},{number:2,lessons:[]}]}:{}}),NessyCourseGames:{'106217':2},NessyBrainGames:{},scrollTo(){},localStorage:{getItem(){return null;}}};
  c.window=c;
  vm.runInNewContext(fs.readFileSync(require.resolve('../course.js'),'utf8'),c);
  await new Promise(r=>setImmediate(r));
  assert.doesNotMatch(app.innerHTML,/View lessons/);
  assert.match(app.innerHTML,/data-island="1"\s*>/);
  assert.match(app.innerHTML,/data-island="2"\s+disabled>/);
  buttons[0].click();
  assert.equal(fullscreen,0);
  assert.equal(shell.child.src,'course-game.html?stage=106217');
});

test('returning home keeps the game frame and resumes it on the next visit',async()=>{
  const buttons=[{dataset:{island:'1'},addEventListener(type,fn){this.click=fn;}}];
  const listeners={}; let frame, shell, created=0;
  const app={innerHTML:'',querySelectorAll(){return buttons;}};
  const child={postMessage(message){child.message=message;}};
  const document={getElementById:id=>id==='app'?app:{},createElement(tag){
    if(tag==='iframe') return frame={setAttribute(){},contentWindow:child};
    created++; return shell={style:{},append(){}};
  },body:{append(){}},addEventListener(){}};
  const c={document,location:{origin:'http://localhost',pathname:'/'},history:{replaceState(){}},
    addEventListener(k,fn){listeners[k]=fn;},removeEventListener(){},fetch:async url=>({ok:true,json:async()=>url==='course-index.json'?{islands:[{number:1}]}:{}}),
    NessyCourseGames:{},NessyBrainGames:{},scrollTo(){},localStorage:{getItem(){return null;},setItem(){}}};
  c.window=c;vm.runInNewContext(fs.readFileSync(require.resolve('../course.js'),'utf8'),c);
  await new Promise(r=>setImmediate(r)); buttons[0].click();
  listeners.message({origin:'http://localhost',source:frame.contentWindow,data:{type:'nessy-course-return'}});
  assert.equal(shell.hidden,true);
  buttons[0].click();
  assert.equal(created,1);assert.equal(shell.hidden,false);
  assert.equal(child.message.type,'nessy-course-resume');
});
