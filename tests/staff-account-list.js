const assert = require('assert');
const fs = require('fs');
const vm = require('vm');

function fixture(names, searchable) {
    const items = names.map(([name, username]) => ({ dataset: { name, username }, hidden: false }));
    const toggle = { hidden: true, attributes: {}, addEventListener(event, fn) { this[event] = fn; }, setAttribute(key, value) { this.attributes[key] = value; } };
    const search = searchable ? { value: '', addEventListener(event, fn) { this[event] = fn; } } : null;
    const noResults = searchable ? { hidden: true } : null;
    return { items, toggle, search, noResults, querySelectorAll() { return items; }, querySelector(selector) { return { '[data-staff-toggle]': toggle, '[data-staff-search]': search, '[data-staff-no-results]': noResults }[selector]; } };
}
const names = Array.from({ length: 7 }, (_, i) => [`Person ${i + 1}`, `user${i + 1}`]);
const apps = fixture(names, false), passwords = fixture(names, true);
vm.runInNewContext(fs.readFileSync('public/staff-account-list.js', 'utf8'), { document: { querySelectorAll: () => [apps, passwords] } });
assert.equal(apps.items.filter(item => !item.hidden).length, 5);
assert.equal(passwords.items.filter(item => !item.hidden).length, 5);
apps.toggle.click(); assert.equal(apps.items.filter(item => !item.hidden).length, 7);
assert.equal(passwords.items.filter(item => !item.hidden).length, 5);
apps.toggle.click(); assert.equal(apps.items.filter(item => !item.hidden).length, 5);
passwords.search.value = '  USER7 '; passwords.search.input();
assert.deepEqual(passwords.items.filter(item => !item.hidden).map(item => item.dataset.username), ['user7']);
passwords.search.value = 'missing'; passwords.search.input(); assert.equal(passwords.noResults.hidden, false);
passwords.search.value = ''; passwords.search.input(); assert.equal(passwords.noResults.hidden, true); assert.equal(passwords.items.filter(item => !item.hidden).length, 5);
passwords.toggle.click(); assert.equal(passwords.items.filter(item => !item.hidden).length, 7);
console.log('PASS staff list limits, independent expansion, search and empty state');