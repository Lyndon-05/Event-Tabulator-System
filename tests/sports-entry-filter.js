const assert = require('assert');
const fs = require('fs');
const vm = require('vm');
let ready, change;
const event = {value: '', addEventListener: (_, fn) => { change = fn; }};
function select() { return {value:'', disabled:false, options:[{value:''},{value:'1',dataset:{eventId:'10'}},{value:'2',dataset:{eventId:'20'}}]}; }
const a = select(), b = select(), help = {};
const form = {querySelector: selector => ({'[name="event_id"]':event,'[name="entry_a_id"]':a,'[name="entry_b_id"]':b,'[data-entry-help]':help})[selector]};
const document = {addEventListener: (_, fn) => {ready = fn;}, querySelectorAll: () => [form]};
vm.runInNewContext(fs.readFileSync('public/sports-entry-filter.js','utf8'), {document});
ready(); assert(a.disabled && b.disabled);
event.value='10'; change(); assert(!a.disabled && !b.disabled && !a.options[1].hidden && a.options[2].hidden);
a.options[1].selected=true; a.value='1'; event.value='20'; change(); assert.strictEqual(a.value,''); assert(a.options[1].hidden && !a.options[2].hidden);
event.value='30'; change(); assert(a.disabled && b.disabled && help.textContent.includes('No registered'));
console.log('PASS event entry filtering and empty states');
