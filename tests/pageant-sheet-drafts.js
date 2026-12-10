const fs = require('fs'), vm = require('vm'), assert = require('assert');
const store = new Map();
const sessionStorage = {getItem:k=>store.get(k) ?? null, setItem:(k,v)=>store.set(k,v), removeItem:k=>store.delete(k)};
function page(sheetVersion = 'version', fieldName = 'scores[1]') {
    const handlers = {}, forms = ['a','b'].map(id => {
        const field = {name:fieldName,value:'10'}, version = {value:sheetVersion}, attrs = new Set(), notices = [];
        return {dataset:{pageantScoreForm:id}, field, attrs, notices, querySelectorAll:()=>[field], querySelector:()=>version,
            hasAttribute:name=>attrs.has(name), setAttribute:name=>attrs.add(name), prepend:node=>notices.push(node)};
    });
    const document = {querySelector:()=>({dataset:{pageantDraftUser:'7'}}), querySelectorAll:()=>forms,
        addEventListener:(name,fn)=>{handlers[name]=fn;}, createElement:()=>({setAttribute(){}})};
    vm.runInNewContext(fs.readFileSync('public/pageant-sheet-drafts.js','utf8'), {document,sessionStorage,alert:()=>{}});
    handlers.DOMContentLoaded();
    return {forms, submit:form=>handlers.submit({target:form,defaultPrevented:false,preventDefault(){throw Error('unexpected block')}})};
}
const first = page(); first.forms[1].field.value='42';
first.forms[0].matches=()=>true; first.submit(first.forms[0]);
const second = page();
assert.equal(second.forms[1].field.value,'42');
assert(second.forms[1].hasAttribute('data-pageant-restored'));
assert.equal(second.forms[0].field.value,'10');
console.log('PASS unsaved scores in another sheet survive a save and remain marked unsaved');
for (const [version, name] of [['changed', 'scores[1]'], ['version', 'scores[2]']]) {
    store.set('pageant-draft:7:b', JSON.stringify({version:'version',names:['scores[1]'],values:['42']}));
    const conflict = page(version, name).forms[1];
    assert.equal(conflict.field.value, '10');
    assert(!conflict.hasAttribute('data-pageant-restored'));
    assert(conflict.notices.some(notice => notice.textContent.includes('could not be restored')));
    assert(store.has('pageant-draft:7:b'));
}
console.log('PASS changed version or fields prevent automatic restoration and retain the draft');