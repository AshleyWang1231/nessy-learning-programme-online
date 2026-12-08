'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const {packageStage} = require('../scripts/stage-package.cjs');
const words = require('./wordlist-106217.sample.json');
const questions = require('./brain-drain-106253.sample.json');

test('packages a word stage in a distinct path with all source sounds', () => {
  const p = packageStage('word', words);
  assert.equal(p.id, '106217');
  assert.equal(p.packageName, 'stage_106217');
  assert.equal(p.xmlPath, 'assets/stage-wordlists/stage_106217/stage_106217.xml');
  assert.equal(p.audio.length, 10);
  assert.equal(p.audio[0].destination, 'assets/stage-wordlists/stage_106217/sounds/new_0.mp3');
  assert.equal(p.audio[0].source, '/media/27772/cat_uk.mp3');
  assert.match(p.xml, /soundFileName="new_0\.mp3">cat<\/word>/);
});

test('packages the Brain Drain questions under their own stage name', () => {
  const p = packageStage('brain', questions);
  assert.equal(p.id, '106253');
  assert.match(p.xml, /^<wordlist name="stage_106253">/);
  assert.equal((p.xml.match(/<question /g) || []).length, 10);
  assert.match(p.xml, /a="hat"/);
});

test('rejects mixed stages, wrong question counts and invalid identifiers', () => {
  assert.throws(() => packageStage('word', words.slice(0, 9)), /10/);
  assert.throws(() => packageStage('brain', [...questions.slice(0, 9), {...questions[9],stage_id:'other'}]), /stage/);
  assert.throws(() => packageStage('word', words.map(r => ({...r,stage_id:'../x'}))), /stage/);
});
