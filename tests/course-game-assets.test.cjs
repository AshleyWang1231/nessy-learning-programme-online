'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const {packageStage}=require('../scripts/stage-package.cjs');
const root=path.join(__dirname,'..');
const manifest=require('../manifest.json');
test('the linked game stages have independent wordlists and all required audio',()=>{
  const sample=require('./wordlist-106217.sample.json');
  const p=packageStage('word',sample);
  assert.equal(fs.readFileSync(path.join(root,p.xmlPath),'utf8'),p.xml);
  for(const stage of ['106217','106224']) {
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
