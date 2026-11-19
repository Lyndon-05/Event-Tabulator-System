const fs = require('fs');
const vm = require('vm');
const assert = require('assert');

class Element {
    constructor() { this.listeners = {}; this.value = ''; this.textContent = ''; this.hidden = true; this.attrs = {}; this.readOnly = false; }
    addEventListener(name, fn) { this.listeners[name] = fn; }
    setAttribute(name, value) { this.attrs[name] = value; }
    fire(name) { this.listeners[name](); }
}
const input = new Element(); input.value = '10:00';
const shot = new Element(), message = new Element(), gameToggle = new Element(), shotToggle = new Element(), gameReset = new Element(), shotReset = new Element(), gameIcon = new Element(), shotIcon = new Element(), actions = [new Element(), new Element()];
gameToggle.querySelector = () => gameIcon; shotToggle.querySelector = () => shotIcon;
const nodes = {'[data-clock-input]':input,'[data-shot-display]':shot,'[data-clock-message]':message,'[data-clock-toggle]':gameToggle,'[data-shot-toggle]':shotToggle,'[data-clock-reset]':gameReset,'[data-shot-reset]':shotReset};
const board = {querySelector: selector => nodes[selector],querySelectorAll: () => actions};
let ready, tick, now = 1000;
const document = {activeElement:null,addEventListener: (_, callback) => { ready = callback; },querySelectorAll: selector => selector === '[data-local-clocks]' ? [board] : []};
vm.runInNewContext(fs.readFileSync('public/sports-scoreboard.js','utf8'), {document, Date:{now:()=>now}, setInterval: callback=>{tick=callback;}, Event:class {}});
ready();
assert.equal(input.value,'10:00'); assert.equal(input.disabled,false); assert.equal(shot.textContent,'24'); assert.equal(actions[0].hidden,false);
input.value='1:30'; gameToggle.fire('click'); assert.equal(gameToggle.attrs['aria-label'],'Pause game clock');
now += 5000; tick(); assert.equal(input.value,'1:25');
gameToggle.fire('click'); assert.equal(gameToggle.attrs['aria-label'],'Start game clock');
gameReset.fire('click'); assert.equal(input.value,'10:00');
input.value='bad'; gameToggle.fire('click'); assert.match(message.textContent,/minutes:seconds/);
shotToggle.fire('click'); now += 3000; tick(); assert.equal(shot.textContent,'21');
shotReset.fire('click'); assert.equal(shot.textContent,'24');
console.log('PASS inline game and shot clocks, play/pause, reset and validation');