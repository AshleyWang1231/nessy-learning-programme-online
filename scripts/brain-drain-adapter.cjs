'use strict';

// Only translates verified four-choice word questions; it does not launch a SWF.
function translate(row) {
  const links = JSON.parse(row.links_json);
  const read = group => {
    if (!Array.isArray(group) || group.length !== 1 || group[0].type !== 'word' || !group[0].text) throw Error('unresolved word');
    return group[0].text;
  };
  if (!row.question_id || !row.question_name || !Array.isArray(links.correctWord) || !Array.isArray(links.wrongAnswers)) throw Error('missing question data');
  const options = [...links.correctWord, ...links.wrongAnswers].map(read);
  if (links.correctWord.length !== 1 || options.length !== 4 || new Set(options.map(x=>x.toLowerCase())).size !== 4) throw Error('expected four distinct choices with one answer');
  return {id: row.question_id, prompt: row.question_name, options, correct: 1};
}
function xmlEscape(value) {
  return String(value).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&apos;'}[c]));
}
function toXml(questions) {
  return questions.map(q => {
    if (!Array.isArray(q.options) || q.options.length !== 4 || !Number.isInteger(q.correct) || q.correct < 1 || q.correct > 4) throw Error('invalid question');
    const attrs = q.options.map((value, i) => `${'abcd'[i]}="${xmlEscape(value)}"`).join(' ');
    return `<question correct="${q.correct}" ${attrs}>${xmlEscape(q.prompt)}</question>`;
  }).join('\n');
}
module.exports = {translate, toXml};
