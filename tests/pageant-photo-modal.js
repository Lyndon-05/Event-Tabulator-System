const assert = require('assert');
const fs = require('fs');
const vm = require('vm');

function element(extra = {}) {
    return Object.assign({ listeners: {}, hidden: false, addEventListener(type, fn) { this.listeners[type] = fn; }, focus() { this.focused = true; } }, extra);
}
const title = element();
const image = element({ removeAttribute(name) { delete this[name]; } });
const error = element();
const close = element();
const dialog = element({ querySelector(selector) { return { '[data-photo-title]': title, '[data-photo-image]': image, '[data-photo-error]': error, '[data-photo-close]': close }[selector]; }, showModal() { this.open = true; }, close() { this.open = false; this.listeners.close(); } });
const link = element({ href: '/admin/participants/21/photo', dataset: { candidateName: 'Ms. Engineering' }, isConnected: true });
const document = element({ querySelector() { return dialog; }, querySelectorAll() { return [link]; } });
vm.runInNewContext(fs.readFileSync(__dirname + '/../public/pageant-photo-modal.js', 'utf8'), { document });
document.listeners.DOMContentLoaded();
let prevented = false;
link.listeners.click({ button: 0, preventDefault() { prevented = true; } });
assert(prevented && dialog.open && close.focused);
assert.strictEqual(image.src, link.href);
assert.strictEqual(image.alt, 'Photo of Ms. Engineering');
image.listeners.error();
assert(image.hidden && !error.hidden);
close.listeners.click();
assert(!dialog.open && link.focused && !('src' in image));
prevented = false;
link.listeners.click({ button: 0, ctrlKey: true, preventDefault() { prevented = true; } });
assert(!prevented && !dialog.open);
console.log('PASS photo dialog opening, error state, closing, focus return and modified links');