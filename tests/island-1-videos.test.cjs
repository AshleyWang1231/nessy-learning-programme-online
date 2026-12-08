'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = path.join(__dirname, '..');
test('every Island 1 video stage has a local playable file', () => {
 const course = require('../course-index.json');
 const videos = require('../island-1-videos.json');
 const stages = course.islands[0].lessons.flatMap(l => l.journeys.flatMap(j => j.stages));
 const expected = stages.filter(s => /^(strategy|phonic|mnemonic) video:/i.test(s.name));
 assert.equal(expected.length, 52);
 assert.equal(Object.keys(videos).length, expected.length);
 for (const stage of expected) {
   const file = videos[stage.id];
   assert.match(file, /^assets\/island-1-videos\/[a-z0-9_-]+\/[a-z0-9_.-]+\.mp4$/i);
   assert.ok(fs.statSync(path.join(root,file)).size > 0, `${stage.id} ${file}`);
 }
});
