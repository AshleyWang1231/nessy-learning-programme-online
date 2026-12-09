(function () {
  'use strict';
  const stageId = new URLSearchParams(location.search).get('stage');
  const lesson = window.NessyCourseGames[stageId];
  const status = document.createElement('p');
  status.setAttribute('role', 'status');
  document.addEventListener('DOMContentLoaded', () => document.body.append(status));
  if (!lesson) {
    status.textContent = 'This activity is not available yet.';
    return;
  }
  const receiver = window.NessyStageResults.createStageResultReceiver({
    stageId, gameId: 'JP7IM4NZ', total: 10,
    save: result => localStorage.setItem('nessy.course.stage.' + stageId, JSON.stringify(result)),
  });
  let requested = false;
  let pendingSave = null;
  document.addEventListener('DOMContentLoaded', () => {
    const back = document.getElementById('course-back');
    back.href = 'index.html#lesson-1-' + lesson;
    back.addEventListener('click', async event => {
      if (!pendingSave) return;
      event.preventDefault();
      if (await pendingSave) location.href = back.href;
    });
  });
  window.nlpProbeHomeReady = () => {
    if (requested) return;
    requested = true;
    setTimeout(() => {
      try {
        const player = document.querySelector('ruffle-player');
        if (!receiver.start() || !player || !player.nlpLaunchProbe(stageId)) {
          receiver.cancel();
          status.textContent = 'The activity could not start. Please reload and try again.';
        }
      } catch (error) {
        receiver.cancel();
        status.textContent = 'The activity could not start. Please reload and try again.';
      }
    }, 0);
  };
  window.nlpProbeGameStarted = (id, wordlist) => {
    if (id === 'JP7IM4NZ' && wordlist === 'stage_' + stageId) receiver.start();
    else receiver.cancel();
  };
  window.nlpProbeGameResults = (id, hits, misses, single, time, legacyError, wordlist) => {
    if (wordlist !== 'stage_' + stageId) return;
    if (pendingSave) return;
    const operation = (async () => {
      status.textContent = 'Saving your activity…';
      try {
        if (legacyError !== false || !await window.nlpCourseCommit()) throw Error('legacy save failed');
        if (!receiver.accept(id, hits, misses, single, time)) throw Error('invalid result');
        status.textContent = 'Activity result saved: ' + hits + '/' + (hits + misses) + '.';
        return true;
      } catch (error) {
        status.textContent = 'The activity result could not be saved in this browser.';
        return false;
      }
    })();
    pendingSave = operation;
    operation.then(() => { if (pendingSave === operation) pendingSave = null; });
  };
})();
