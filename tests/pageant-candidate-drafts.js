const fs = require('fs'), vm = require('vm'), assert = require('assert');
const data = new Map();
const storage = {getItem: key => data.get(key), setItem: (key, value) => data.set(key, value), removeItem: key => data.delete(key)};
function form(id, number, name, error = false) {
    const input = {value: number, defaultValue: number};
    const select = {value: name, options: [{value: '', defaultSelected: !name}, {value: 'Mr. AB', defaultSelected: !!name}]};
    return {dataset: {candidateProfile: id}, input, select, hasAttribute: () => error, querySelector: selector => selector.includes('production_number') ? input : select, addEventListener(_, fn) { this.submit = fn; }};
}
function load(forms) {
    const section = {dataset: {eventId: '1'}, open: false, querySelectorAll: () => forms};
    vm.runInNewContext(fs.readFileSync('public/pageant-candidate-drafts.js', 'utf8'), {document: {querySelectorAll: selector => selector === '[data-candidate-settings]' ? [section] : []}, window: {sessionStorage: storage}, location: {pathname: '/panel'}, Date, JSON, queueMicrotask: fn => fn()});
    return section;
}
let a = form('1', '', ''), b = form('2', '', '');
let section = load([a, b]);
a.input.value = '1'; a.select.value = 'Mr. AB'; b.input.value = '2'; b.select.value = 'Mr. AB';
a.submit({defaultPrevented: false});
a = form('1', '1', 'Mr. AB'); b = form('2', '', ''); section = load([a, b]);
assert(section.open); assert.equal(a.input.value, '1'); assert.equal(b.input.value, '2'); assert.equal(b.select.value, 'Mr. AB');
a.input.value = '3'; a.submit({defaultPrevented: false});
a = form('1', '1', 'Mr. AB', true); b = form('2', '', ''); section = load([a, b]);
assert(section.open); assert.equal(a.input.value, '3'); assert.equal(b.input.value, '2');
console.log('PASS candidate drafts survive saves and validation errors');
const savedPhoto = {hidden: false}, preview = {hidden: true, removeAttribute() { this.src = ''; }}, message = {textContent: 'Saved photo.'};
const photoInput = {files: [], form: {querySelector: selector => selector.includes('photo-saved') ? savedPhoto : selector.includes('photo-preview') ? preview : message}, addEventListener(_, fn) { this.change = fn; }};
const revoked = [];
vm.runInNewContext(fs.readFileSync('public/pageant-candidate-drafts.js', 'utf8'), {document: {querySelectorAll: selector => selector === '[data-candidate-photo-input]' ? [photoInput] : []}, window: {sessionStorage: storage}, location: {pathname: '/panel'}, Date, JSON, URL: {createObjectURL: () => 'blob:test', revokeObjectURL: url => revoked.push(url)}, queueMicrotask: fn => fn()});
photoInput.files = [{type: 'image/png', size: 100}]; photoInput.change();
assert(savedPhoto.hidden); assert(!preview.hidden); assert.equal(preview.src, 'blob:test');
photoInput.files = []; photoInput.change();
assert(!savedPhoto.hidden); assert(preview.hidden); assert.deepEqual(revoked, ['blob:test']);
photoInput.files = [{type: 'image/gif', size: 100}]; photoInput.change();
assert(!savedPhoto.hidden); assert(preview.hidden);
console.log('PASS saved photo returns when replacement is cleared or invalid');