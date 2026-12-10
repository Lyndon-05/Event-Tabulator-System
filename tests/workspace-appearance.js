const fs = require('fs'), vm = require('vm'), assert = require('assert');
function setup(initial, blocked = false) {
    const values = new Map(initial ? [['adfc-workspace-appearance', initial]] : []), handlers = {}, attributes = {}, label = {};
    const button = {setAttribute:(key,value)=>{attributes[key]=value;}, querySelector:()=>label, addEventListener:(name,fn)=>{handlers[name]=fn;}};
    const document = {documentElement:{dataset:{}}, querySelectorAll:()=>[button], addEventListener:(name,fn)=>{handlers[name]=fn;}};
    const localStorage = {getItem:key=>{if(blocked) throw Error(); return values.get(key);}, setItem:(key,value)=>{if(blocked) throw Error(); values.set(key,value);}};
    vm.runInNewContext(fs.readFileSync('public/workspace-appearance.js','utf8'), {document,localStorage});
    handlers.DOMContentLoaded();
    return {document,handlers,attributes,label,values};
}
const page = setup(); assert.equal(page.document.documentElement.dataset.workspaceTheme,'light'); page.handlers.click();
assert.equal(page.document.documentElement.dataset.workspaceTheme,'dark'); assert.equal(page.attributes['aria-pressed'],'true'); assert.equal(page.label.textContent,'Light mode'); assert.equal(page.values.get('adfc-workspace-appearance'),'dark');
const restored = setup('dark'); assert.equal(restored.document.documentElement.dataset.workspaceTheme,'dark'); restored.handlers.click(); assert.equal(restored.document.documentElement.dataset.workspaceTheme,'light');
const unavailable = setup(null,true); unavailable.handlers.click(); assert.equal(unavailable.document.documentElement.dataset.workspaceTheme,'dark');
console.log('PASS workspace appearance toggle, persistence and storage fallback');