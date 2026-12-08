'use strict';
const {convertStage} = require('./wordlist-adapter.cjs');
const {translate, toXml} = require('./brain-drain-adapter.cjs');

// Build separate, addressable content for each activity; callers copy audio
// only from a trusted local media directory and verify it exists.
function packageStage(kind, rows) {
  if (!Array.isArray(rows) || rows.length !== 10) throw Error('expected 10 questions');
  const id = String(rows[0].stage_id || '');
  if (!/^\d+$/.test(id) || rows.some(r => String(r.stage_id) !== id)) throw Error('invalid stage');
  const packageName = `stage_${id}`;
  if (kind === 'word') {
    const converted = convertStage(rows);
    const folder = `assets/stage-wordlists/${packageName}`;
    return {id, packageName, xmlPath: `${folder}/${packageName}.xml`, xml: converted.xml,
      audio: converted.words.map(w => ({source: w.audioPath, destination: `${folder}/sounds/${w.filename}`}))};
  }
  if (kind === 'brain') {
    const xml = toXml(rows.map(translate));
    return {id, packageName, xml: `<wordlist name="${packageName}">\n${xml}\n</wordlist>`};
  }
  throw Error('unsupported stage type');
}
module.exports = {packageStage};
