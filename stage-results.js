(function (root, factory) {
  const api = factory();
  if (typeof module === 'object' && module.exports) module.exports = api;
  else root.NessyStageResults = api;
})(typeof globalThis === 'object' ? globalThis : this, function () {
  'use strict';
  function createStageResultReceiver({stageId, gameId, total, save}) {
    if (!/^\d+$/.test(stageId) || typeof gameId !== 'string' || !gameId || !Number.isInteger(total) || total < 1 || typeof save !== 'function') throw Error('invalid stage configuration');
    let active = false;
    return {
      start() { if (active) return false; active = true; return true; },
      cancel() { active = false; },
      accept(id, hits, misses, singlePlayer, time) {
        if (!active || id !== gameId || singlePlayer !== true || !Number.isInteger(hits) || !Number.isInteger(misses) || hits < 0 || misses < 0 || hits + misses !== total || typeof time !== 'string') return false;
        save({stageId, gameId, hits, misses, time});
        active = false;
        return true;
      },
    };
  }
  return {createStageResultReceiver};
});
