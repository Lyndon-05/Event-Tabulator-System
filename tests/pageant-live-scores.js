const fs = require('fs');
const vm = require('vm');
const assert = require('assert');

async function run() {
    const cell = { dataset: { scoreEntry: '7', scoreJudge: '2' }, textContent: 'Not submitted' };
    const status = { textContent: '' };
    const button = { disabled: false };
    const count = {textContent:''}, state = {textContent:''}, lockState = {textContent:'', dataset:{locked:'false'}};
    const row = {dataset:{progressJudge:'2'},querySelector: selector => selector.includes('count') ? count : selector.includes('lock') ? lockState : state};
    const section = { querySelector: selector => selector.includes('status') ? status : button, querySelectorAll: () => [row] };
    const table = { dataset: { liveUrl: '/scores', candidateIds:'7', judgeIds:'2', divisionAssignments:'["7:Mr"]' }, closest: () => section, querySelectorAll: () => [cell] };
    let poll;
    let data = { current: true, entry_ids:[7], judge_ids:[2], division_assignments:[{entry_id:7,division:'Mr'}], locks_available:true, locked_judge_ids:[], scores: [{ entry_id: 7, judge_id: 2, score: '18.50' }] };
    let fail = false;
    const document = { hidden: false, querySelectorAll: () => [table], addEventListener: () => {} };
    const context = { document, fetch: async () => { if (fail) throw new Error('offline'); return { ok: true, json: async () => data }; }, setInterval: callback => { poll = callback; return 1; }, clearInterval: () => {}, Map, String };
    vm.runInNewContext(fs.readFileSync('public/pageant-live-scores.js', 'utf8'), context);
    await new Promise(resolve => setImmediate(resolve));
    assert.equal(cell.textContent, '18.50');
    assert.equal(count.textContent, '1 / 1 scores'); assert.equal(state.textContent, 'Complete');
    table.dataset.allowLockUpdates = '';
    data.locked_judge_ids = [2]; await poll();
    assert.equal(button.disabled, false);
    assert.equal(lockState.textContent, 'Sheet locked');
    assert.match(status.textContent, /unlock controls/);
    data.locked_judge_ids = []; await poll();
    assert.equal(button.disabled, false);
    assert.equal(lockState.textContent, 'Sheet not locked');
    fail = true; await poll();
    assert.equal(cell.textContent, '18.50');
    assert.match(status.textContent, /unavailable/);
    fail = false; data = { current: true, scores: [], entry_ids:[7,8], judge_ids:[2], locks_available:true, locked_judge_ids:[] }; await poll();
    assert.equal(button.disabled, true);
    assert.match(status.textContent, /list has changed/);
    console.log('PASS live updates, connection failure and roster change');
}
run().catch(error => { console.error(error); process.exitCode = 1; });