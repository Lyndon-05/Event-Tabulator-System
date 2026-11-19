const fs = require('fs');
const vm = require('vm');
const assert = require('assert');

async function run() {
    const cell = { dataset: { scoreEntry: '7', scoreJudge: '2' }, textContent: 'Not submitted' };
    const status = { textContent: '' };
    const button = { disabled: false };
    const section = { querySelector: selector => selector.includes('status') ? status : button };
    const table = { dataset: { liveUrl: '/scores' }, closest: () => section, querySelectorAll: () => [cell] };
    let poll;
    let data = { current: true, scores: [{ entry_id: 7, judge_id: 2, score: '18.50' }] };
    let fail = false;
    const document = { hidden: false, querySelectorAll: () => [table], addEventListener: () => {} };
    const context = { document, fetch: async () => { if (fail) throw new Error('offline'); return { ok: true, json: async () => data }; }, setInterval: callback => { poll = callback; return 1; }, clearInterval: () => {}, Map, String };
    vm.runInNewContext(fs.readFileSync('public/pageant-live-scores.js', 'utf8'), context);
    await new Promise(resolve => setImmediate(resolve));
    assert.equal(cell.textContent, '18.50');
    fail = true; await poll();
    assert.equal(cell.textContent, '18.50');
    assert.match(status.textContent, /unavailable/);
    fail = false; data = { current: false, scores: [] }; await poll();
    assert.equal(button.disabled, true);
    assert.match(status.textContent, /category has changed/);
    console.log('PASS live updates, connection failure and category change');
}
run().catch(error => { console.error(error); process.exitCode = 1; });