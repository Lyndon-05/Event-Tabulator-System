const fs = require('fs'), vm = require('vm'), assert = require('assert');
class Element {
    constructor(value = '') { this.value = value; this.textContent = ''; this.disabled = false; this.listeners = {}; this.dataset = {}; }
    addEventListener(type, fn) { this.listeners[type] = fn; }
    fire(type, event = {}) { this.listeners[type](event); }
}
const a = new Element('0'), b = new Element('0'), finish = new Element(), save = new Element(), message = new Element(), form = new Element();
const nodes = {'[data-volley-enabled]':{dataset:{volleyEnabled:'1'}}, '[data-current-score="a"]':a, '[data-current-score="b"]':b, '[data-finish-set]':finish, '[data-volley-save]':save, '[data-set-message]':message, '[data-volley-set]':new Element(), '[data-volley-won-a]':new Element(), '[data-volley-won-b]':new Element()};
for (let n=1;n<=5;n++) { nodes[`[data-set-display="${n}"]`] = new Element(); for (const side of ['a','b']) nodes[`[data-set-number="${n}"][data-set-side="${side}"]`] = new Element(); }
const board={querySelector:selector=>nodes[selector],closest:()=>form};
let ready, beforeUnload;
const document={addEventListener:(_,fn)=>{ready=fn;},querySelectorAll:()=>[board]};
vm.runInNewContext(fs.readFileSync('public/volleyball-scoreboard.js','utf8'),{document,window:{addEventListener:(_,fn)=>{beforeUnload=fn;}}});
ready();
assert.equal(nodes['[data-volley-set]'].textContent,'Set 1'); assert.equal(save.disabled,true);
a.value='25'; a.fire('input'); b.value='20'; b.fire('input');
assert.equal(nodes['[data-volley-set]'].textContent,'Set 1'); assert.equal(save.disabled,true);
finish.fire('click'); assert.equal(nodes['[data-set-display="1"]'].textContent,'25 : 20'); assert.equal(nodes['[data-volley-set]'].textContent,'Set 2'); assert.equal(save.disabled,false);
assert.equal(nodes['[data-volley-won-a]'].textContent,'1');
a.value='12'; a.fire('input'); assert.equal(save.disabled,true); let blocked=false; form.fire('submit',{preventDefault:()=>{blocked=true;}}); assert.equal(blocked,true);
b.value='12'; finish.fire('click'); assert.equal(nodes['[data-volley-set]'].textContent,'Set 2');
b.value='25'; finish.fire('click'); assert.equal(nodes['[data-set-display="2"]'].textContent,'12 : 25'); assert.equal(nodes['[data-volley-won-b]'].textContent,'1');
let warned=false; beforeUnload({preventDefault:()=>{warned=true;}}); assert.equal(warned,true);
console.log('PASS current set starts at 1, explicit progression, read-only history and unsaved warning');