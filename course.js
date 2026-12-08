(() => {
  const app = document.getElementById('app');
  const escape = value => String(value).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  let data;
  function map() {
    app.innerHTML = `<div class="course-wrap"><div class="intro"><div><span class="tag">READING & SPELLING</span><h1>Choose an island</h1><p>Explore the course, one lesson at a time.</p></div></div><div class="island-grid">${data.islands.map(i=>`<button class="island-card" data-island="${i.number}"><img src="assets/course/island-${i.number}.png" alt=""><b>Island ${i.number}</b></button>`).join('')}</div></div>`;
    app.querySelectorAll('[data-island]').forEach(b=>b.addEventListener('click',()=>island(Number(b.dataset.island))));window.scrollTo(0,0);
  }
  function island(number) {
    const item=data.islands.find(i=>i.number===number);if(!item)return map();
    app.innerHTML=`<div class="course-wrap"><button class="back" id="back">← All islands</button><div class="panel"><div class="panel-head"><img src="assets/course/island-${number}.png" alt=""><div><span class="tag" style="color:#4b8aa6">READING & SPELLING</span><h2>Island ${number}</h2><p>Choose a lesson</p></div></div><div class="lesson-list">${item.lessons.map(l=>`<button class="lesson" data-lesson="${l.number}"><span class="num">${l.number}</span><span><strong>${escape(l.name)}</strong><small>${l.journeys.length} learning ${l.journeys.length===1?'journey':'journeys'}</small></span><span class="arrow">›</span></button>`).join('')}</div></div></div>`;
    document.getElementById('back').onclick=map;app.querySelectorAll('[data-lesson]').forEach(b=>b.onclick=()=>lesson(number,Number(b.dataset.lesson)));window.scrollTo(0,0);
  }
  function lesson(islandNumber,number) {
    const islandData=data.islands.find(i=>i.number===islandNumber);const entry=islandData?.lessons.find(l=>l.number===number);if(!entry)return map();
    app.innerHTML=`<div class="course-wrap"><button class="back" id="back">← Island ${islandNumber}</button><div class="panel"><div class="panel-head"><span class="num">${entry.number}</span><div><span class="tag" style="color:#4b8aa6">ISLAND ${islandNumber} · LESSON ${entry.number}</span><h2>${escape(entry.name)}</h2><p>Learning activities</p></div></div><div class="lesson-detail"><div class="notice"><strong>Classic games are ready to explore.</strong> This course list is not yet connected to individual games. Open the classic programme and choose a game or word list there.<br><a class="classic-button" href="legacy.html">Open classic programme →</a></div>${entry.journeys.map(j=>`<section class="journey"><h3>${escape(j.name)}</h3>${j.stages.map(s=>`<div class="stage"><span>${escape(s.name)}</span><small>Not yet linked</small></div>`).join('')}</section>`).join('')}<p class="caption">Course sequence: Reading & Spelling en-GB 4.0.2. Classic-game links and learning progress are still being connected.</p></div></div></div>`;
    document.getElementById('back').onclick=()=>island(islandNumber);window.scrollTo(0,0);
  }
  document.getElementById('home').onclick=()=>{if(data)map()};
  fetch('course-index.json').then(r=>{if(!r.ok)throw Error('course data unavailable');return r.json()}).then(result=>{data=result;map()}).catch(()=>{app.innerHTML='<div class="course-wrap"><div class="error">The course list could not be loaded. <a href="legacy.html">Open the classic programme</a></div></div>'});
})();
