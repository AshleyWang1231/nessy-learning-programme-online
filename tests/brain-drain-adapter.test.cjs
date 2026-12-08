const {test}=require('node:test');
const assert=require('node:assert/strict');
const {translate, toXml}=require('../scripts/brain-drain-adapter.cjs');
const word = text => [[{type:'word', text}]];
test('converts a four-option question without losing the answer',()=>{
  const result=translate({question_id:'103149',question_name:'Put it on.',links_json:JSON.stringify({correctWord:word('hat'),wrongAnswers:[...word('hid'),...word('hot'),...word('his')]})});
  assert.deepEqual(result,{id:'103149',prompt:'Put it on.',options:['hat','hid','hot','his'],correct:1});
});
test('rejects incomplete or ambiguous questions instead of inventing options',()=>{
  assert.throws(()=>translate({question_id:'1',question_name:'Test',links_json:JSON.stringify({correctWord:word('cat'),wrongAnswers:word('cat')})}),/four distinct/);
});
test('translates all ten questions of the observed Lesson 2 sample',()=>{
  const rows=require('./brain-drain-106253.sample.json');
  const questions=rows.map(translate);
  assert.equal(questions.length,10);
  assert.deepEqual(questions.map(q=>q.options[q.correct-1]),['hat','dog','hop','bed','hit','job','bus','hot','fit','mug']);
});
test('generates valid question XML and escapes data in text and attributes',()=>{
  const xml=toXml([{id:'1',prompt:'A < B & C',options:['a&b','c<d','"e"',"f'g"],correct:1}]);
  assert.match(xml,/correct="1"/);
  assert.match(xml,/a="a&amp;b"/);
  assert.match(xml,/c="&quot;e&quot;"/);
  assert.match(xml,/>A &lt; B &amp; C<\/question>/);
});
test('rejects non-word and unresolved option data',()=>{
  const question={question_id:'2',question_name:'Choose',links_json:JSON.stringify({correctWord:[[{type:'sentence',text:'cat'}]],wrongAnswers:[...word('dog'),...word('pig'),...word('hen')]})};
  assert.throws(()=>translate(question),/unresolved word/);
});
test('rejects multiple correct answers even if four choices are present',()=>{
  const question={question_id:'3',question_name:'Choose',links_json:JSON.stringify({correctWord:[...word('cat'),...word('dog')],wrongAnswers:[...word('pig'),...word('hen')]})};
  assert.throws(()=>translate(question),/one answer/);
});
test('converts every indexed Brain Drain question from the observed course snapshot',()=>{
  const rows=require('./brain-drain-all-candidates.sample.json');
  const stages=new Map();
  for (const row of rows) {
    const converted=translate(row);
    assert.equal(converted.options.length,4);
    assert.equal(converted.options[converted.correct-1],JSON.parse(row.links_json).correctWord[0][0].text);
    stages.set(row.stage_id,(stages.get(row.stage_id)||0)+1);
  }
  assert.equal(rows.length,110);
  assert.equal(stages.size,11);
  assert.ok([...stages.values()].every(count=>count===10));
});
