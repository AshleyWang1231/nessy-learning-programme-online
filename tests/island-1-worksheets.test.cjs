'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = path.join(__dirname, '..');

test('Island 1 worksheet mappings point to local PDF files and real course stages', () => {
  const course = require('../course-index.json');
  const worksheets = require('../island-1-worksheets.json');
  const stages = course.islands[0].lessons.flatMap(l => l.journeys.flatMap(j => j.stages));
  const ids = new Set(stages.map(s => String(s.id)));
  assert.equal(Object.keys(worksheets).length, 123);
  for (const [id, file] of Object.entries(worksheets)) {
    assert.ok(ids.has(id), `unknown stage ${id}`);
    assert.match(file, /^assets\/island-1-worksheets\/[a-z0-9_-]+\/[a-z0-9_.-]+\.pdf$/i);
    const data = fs.readFileSync(path.join(root, file));
    assert.equal(data.subarray(0, 5).toString(), '%PDF-', `${id} is not a PDF`);
  }
});
