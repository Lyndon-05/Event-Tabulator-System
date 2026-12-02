const fs = require('fs'), vm = require('vm'), assert = require('assert');
async function test() {
    let ready, poll, reloads=0, onInput;
    let current=1;
    const status={textContent:''}, input={value:'10',addEventListener:(_,fn)=>{onInput=fn;}};
    const form={querySelectorAll:()=>[input],addEventListener:()=>{},hasAttribute:()=>false};
    const sheet={dataset:{watchUrl:'/current',categoryId:'1',categoryReady:'true'},querySelector:()=>status};
    const document={hidden:false,addEventListener:(event,fn)=>{if(event==='DOMContentLoaded')ready=fn;},querySelector:()=>null,querySelectorAll:selector=>selector.includes('category-watch')?[sheet]:selector.includes('score-form')?[form]:[]};
    vm.runInNewContext(fs.readFileSync('public/pageant-category-watch.js','utf8'),{document,window:{location:{reload:()=>reloads++}},fetch:async()=>({ok:true,json:async()=>({category_id:current,ready:true})}),setInterval:fn=>{poll=fn;},Set,Object,Number,String});
    ready(); await new Promise(resolve=>setImmediate(resolve));
    input.value='11'; onInput(); current=2; await poll();
    assert.equal(reloads,0); assert.match(status.textContent,/unsaved edits/);
    input.value='10'; onInput(); await poll(); assert.equal(reloads,1);
    console.log('PASS category transition waits for unsaved edits and reloads when safe');
}
test().catch(error=>{console.error(error);process.exitCode=1;});