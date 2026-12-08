'use strict';

// Converts one observed word-question stage to the isolated legacy cvc a format.
// The caller must arrange for each audio file and the manifest to be served.
function convertStage(rows) {
  if (!Array.isArray(rows) || !rows.length || !rows[0].stage_id) throw Error('missing stage');
  const stageId = String(rows[0].stage_id);
  const seen = new Set();
  const words = rows.map((row, index) => {
    if (String(row.stage_id) !== stageId || row.question_type_id !== '82293') throw Error('invalid stage');
    const groups = JSON.parse(row.links_json).word;
    if (!Array.isArray(groups) || groups.length !== 1 || !Array.isArray(groups[0]) || groups[0].length !== 1) throw Error('unresolved word');
    const word = groups[0][0];
    if (word.type !== 'word' || typeof word.text !== 'string' || !word.text.trim()) throw Error('unresolved word');
    const text = word.text.trim();
    const key = text.toLowerCase();
    if (seen.has(key)) throw Error('duplicate word');
    seen.add(key);
    const audioPath = word.audio;
    if (typeof audioPath !== 'string' || !/^\/media\/[a-zA-Z0-9_-]+\/[a-zA-Z0-9_-]+\.mp3$/i.test(audioPath)) throw Error('invalid audio path');
    return {text, audioPath, filename: `new_${index}.mp3`};
  });
  const escape = value => value.replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&apos;'}[c]));
  const xml = '<list name="cvc a" location="" sentence="">\n' + words.map(w => `<word soundFileName="${w.filename}">${escape(w.text)}</word>`).join('\n') + '\n</list>';
  return {stageId, words, xml};
}
module.exports = {convertStage};
