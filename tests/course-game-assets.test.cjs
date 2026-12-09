'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const {packageStage}=require('../scripts/stage-package.cjs');
const root=path.join(__dirname,'..');
const manifest=require('../manifest.json');
const games=require('../course-games.js');
test('every Island 1 Gorilla Tickler stage has a lesson-aware game mapping',()=>{
  const island=require('../course-index.json').islands[0];
  const expected=island.lessons.flatMap(l=>l.journeys.flatMap(j=>j.stages.filter(s=>/Gorilla Tickler/i.test(s.name)).map(s=>[String(s.id),l.number])));
  assert.equal(expected.length,14);
  assert.deepEqual(Object.entries(games).sort(),expected.sort());
});
test('each Island 1 Brain Drain stage has its own lesson mapping and converted questions',()=>{
  const brain=require('../course-brain-games.js');
  assert.deepEqual(brain,{'106253':2,'106477':8});
  const rows=require('./brain-drain-all-candidates.sample.json');
  const xml=fs.readFileSync(path.join(root,'assets/brain-course-config.xml'),'utf8');
  for(const id of Object.keys(brain)) {
    const packaged=packageStage('brain',rows.filter(r=>r.stage_id===id));
    assert.ok(xml.includes(packaged.xml));
  }
});
test('course uses an auto-start Gorilla Tickler player while retaining the original game',()=>{
  const config=fs.readFileSync(path.join(root,'system/data/config-course.xml'),'utf8');
  assert.match(config,/resources\/games\/gorilla_tickler\/gorilla_tickler_course\.swf/);
  for(const file of ['resources/games/gorilla_tickler/gorilla_tickler.swf','resources/games/gorilla_tickler/gorilla_tickler_course.swf']) {
    const size=fs.statSync(path.join(root,file)).size;assert.ok(size>0);assert.equal(manifest.files[file],size);
  }
});
test('the linked game stages have independent wordlists and all required audio',()=>{
  const sample=require('./wordlist-106217.sample.json');
  const p=packageStage('word',sample);
  assert.equal(fs.readFileSync(path.join(root,p.xmlPath),'utf8'),p.xml);
  for(const stage of Object.keys(games)) {
    const dir=`assets/stage-wordlists/stage_${stage}`;
    const xml=`${dir}/stage_${stage}.xml`;
    assert.ok(fs.existsSync(path.join(root,xml)));
    for(let i=0;i<10;i++) {
      const file=`${dir}/sounds/new_${i}.mp3`;
      assert.ok(fs.statSync(path.join(root,file)).size>0);
      assert.equal(manifest.files[file],fs.statSync(path.join(root,file)).size);
    }
    assert.equal(manifest.files[xml],fs.statSync(path.join(root,xml)).size);
  }
  for(const file of ['nlp-course.swf','system/data/config-course.xml','system/data/wordlists-course.xml','system/features/profile_control/profile-course.swf'])
    assert.equal(manifest.files[file],fs.statSync(path.join(root,file)).size);
});
