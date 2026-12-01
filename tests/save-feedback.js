const fs=require('fs'),vm=require('vm'),assert=require('assert');
let submit,ready,invalid,dismiss,scroll=null,storageValue=null;
class HTMLFormElement { constructor(){this.method='post';this.target='';this.action='http://localhost/save';} closest(){return null;} }
const feedback={hidden:false,querySelector:()=>({addEventListener:(_,fn)=>{dismiss=fn;}})};
const details={id:'open-record',tagName:'DETAILS',open:false};
const document={addEventListener:(event,fn)=>{if(event==='submit')submit=fn;else if(event==='invalid')invalid=fn;else if(event==='DOMContentLoaded')ready=fn;},querySelector:selector=>selector==='[data-save-feedback]'?feedback:null,querySelectorAll:()=>[details],getElementById:()=>details,createElement:()=>({setAttribute(){}})};
const sessionStorage={setItem:(_,v)=>{storageValue=v;},getItem:()=>storageValue,removeItem:()=>{storageValue=null;}};
const window={sessionStorage,scrollY:450,scrollTo:(_,y)=>{scroll=y;}};
const location={href:'http://localhost/page?event=1',origin:'http://localhost',pathname:'/page',search:'?event=1'};
vm.runInNewContext(fs.readFileSync('public/save-feedback.js','utf8'),{document,window,location,HTMLFormElement,URL,URLSearchParams,Date,JSON,Number,queueMicrotask:fn=>fn(),requestAnimationFrame:fn=>fn()});
submit({target:new HTMLFormElement(),defaultPrevented:false}); assert(storageValue);
ready(); assert.equal(scroll,450); assert.equal(details.open,true); assert.equal(feedback.hidden,false); dismiss(); assert.equal(feedback.hidden,true);
storageValue=null; submit({target:new HTMLFormElement(),defaultPrevented:true}); assert.equal(storageValue,null);
scroll=null; storageValue=JSON.stringify({path:'/page',search:'',y:275,details:[],time:Date.now()}); ready(); assert.equal(scroll,275);
scroll=null; storageValue=JSON.stringify({path:'/different',search:'',y:999,details:[],time:Date.now()}); ready(); assert.equal(scroll,null);
let notice; const form={method:'post',querySelector:()=>notice,prepend:item=>{notice=item;}}; invalid({target:{form}}); assert.match(notice.textContent,/Not saved/); const first=notice; invalid({target:{form}}); assert.strictEqual(notice,first);
console.log('PASS persistent success, invalid form feedback, position restoration and cancelled submissions');