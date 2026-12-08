const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const dataPath = path.join(__dirname, '..', 'course-index.json');

test('course index covers the observed ten islands and one hundred unique lessons', () => {
  const data = JSON.parse(fs.readFileSync(dataPath, 'utf8'));
  assert.equal(data.islands.length, 10);
  const lessons = data.islands.flatMap(island => island.lessons);
  assert.equal(lessons.length, 100);
  assert.deepEqual(lessons.map(x => x.number), Array.from({length: 100}, (_, i) => i + 1));
  assert.equal(lessons[0].name, 'Letter sounds');
  assert.equal(lessons[4].name, 'sh');
  assert.equal(lessons[9].name, 'Tricky words 1');
  assert.ok(lessons.every(x => x.name && x.journeys.length));
  const stages = lessons.flatMap(lesson => lesson.journeys.flatMap(journey => journey.stages));
  assert.equal(stages.length, 1716);
  assert.equal(new Set(stages.map(stage => stage.id)).size, 1716);
});

test('legacy player remains available and the new entry does not silently replace it', () => {
  assert.ok(fs.existsSync(path.join(__dirname, '..', 'legacy.html')));
  assert.match(fs.readFileSync(path.join(__dirname, '..', 'legacy.html'), 'utf8'), /nlp-web\.swf/);
});
