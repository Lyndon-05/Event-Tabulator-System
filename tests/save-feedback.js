const fs=require('fs'),vm=require('vm'),assert=require('assert');
let submit,ready,timer,scroll=null,storageValue=null;
class HTMLFormElement { constructor(){this.method='post';this.target='';this.action='http://localhost/save';} closest(){return null;} }
const feedback={hidden:false,querySelector:()=>({addEventListener:()=>{}})};
const details={id:'open-record',tagName:'DETAILS',open:false};
const document={addEventListener:(event,fn)=>{if(event==='submit')submit=fn;else ready=fn;},querySelector:()=>feedback,querySelectorAll:()=>[details],getElementById:()=>details};
const sessionStorage={setItem:(_,v)=>{storageValue=v;},getItem:()=>storageValue,removeItem:()=>{storageValue=null;}};
const window={sessionStorage,scrollY:450,scrollTo:(_,y)=>{scroll=y;}};
const location={href:'http://localhost/page?event=1',origin:'http://localhost',pathname:'/page',search:'?event=1'};
vm.runInNewContext(fs.readFileSync('public/save-feedback.js','utf8'),{document,window,location,HTMLFormElement,URL,URLSearchParams,Date,JSON,Number,queueMicrotask:fn=>fn(),requestAnimationFrame:fn=>fn(),setTimeout:fn=>{timer=fn;}});
submit({target:new HTMLFormElement(),defaultPrevented:false}); assert(storageValue);
ready(); assert.equal(scroll,450); assert.equal(details.open,true); timer(); assert.equal(feedback.hidden,true);
storageValue=null; submit({target:new HTMLFormElement(),defaultPrevented:true}); assert.equal(storageValue,null);
scroll=null; storageValue=JSON.stringify({path:'/page',search:'',y:275,details:[],time:Date.now()}); ready(); assert.equal(scroll,275);
scroll=null; storageValue=JSON.stringify({path:'/different',search:'',y:999,details:[],time:Date.now()}); ready(); assert.equal(scroll,null);
console.log('PASS successful save restores position and details; feedback dismisses; cancelled submission ignored');