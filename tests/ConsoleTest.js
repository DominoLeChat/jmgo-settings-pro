// Run the exact embedded page script against a minimal offline DOM and simulated API.
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
const script=fs.readFileSync('scripts/console.html','utf8').split('<script>')[1].split('</script>')[0];
class Element {
 constructor(tag){this.classList={add(){}};this.tag=tag;this.children=[];this.value=''}
 showModal(){this.open=true}
 close(){this.open=false}
 remove(){}
 append(...children){this.children.push(...children)}
 replaceChildren(){this.children=[]}
 setAttribute(k,v){this[k]=v}
 matches(){return false}
 add(x){this.children.push(x)}
 focus(){}
 reportValidity(){return true}
}
const elements={},q=k=>elements[k]??=new Element(k);
const items=[['dmd_temp','thermal','62'],['thermal_fresh','health','ON'],['dmd_margin','health','13'],['mcu_fault','health','OFF'],['white_duv','picture','-0.006','number'],['gaming_mode','state','OFF','switch'],['volume','picture','12','number'],['firmware','versions','1.1.52.6'],['mqtt_bytes','diag','420']].map(([key,group,value,type])=>({name:key,key,group,value,type}));
let commands=[],controls=true;
const context=vm.createContext({
 document:{activeElement:q('body'),querySelector:q,createElement:t=>new Element(t)},Option:class{},confirm:()=>true,
 setInterval(){},clearTimeout(){},setTimeout(){},AbortController,
 fetch:async(path,opts)=>{
  if(path==='/pair')return opts.body==='123456'?{ok:true,json:async()=>({token:'ABCDEFGHIJKLMNOP'})}:{status:401};
  if(opts.headers.Authorization!=='Bearer ABCDEFGHIJKLMNOP')return {status:401};
  if(path==='/command'&&opts.body.startsWith('menu='))return {ok:true,json:async()=>({result:'ok',rows:[{name:'Picture mode',id:'row_2'}]})};
  if(path==='/command'){commands.push(opts.body);const [k,v]=opts.body.split('=');items.find(x=>x.key===k).value=v;}
  return {ok:true,json:async()=>({result:'ok',controls,remote:controls,items:controls?items:items.map(x=>({...x,type:null})),mqtt:'connected',expires:55,time:Date.now()})};
 }
});
vm.runInContext(script,context);
const idle=()=>new Promise(r=>setImmediate(r));
async function pair(code){q('#code').value=code;q('#pair').onsubmit({preventDefault(){}});await idle()}
function tab(n){q('nav').children.find(x=>x.textContent===n).onclick()}
(async()=>{
 await pair('000000');assert.match(q('#hint').textContent,/Check code/);
 await pair('123456');assert.equal(q('#cards').children.length,2);
 assert.equal(q('#cards').children[0].children[1].textContent,'62 / 75 °C');
 const flatten=x=>[x,...x.children.flatMap(flatten)];
 const field=(root,key)=>flatten(q(root)).find(x=>x['aria-label']===key);
 await vm.runInContext("navigate('view')",context);
 assert.equal(q('#nativeRows').children[0].textContent,'Picture mode');
 q('#nativeClose').onclick();assert(!q('#native').open);
 await field('#game','gaming_mode').onclick();
 for(const name of ['Projection','Picture','Sound','Network','Bluetooth','Inputs','General','System']){
  tab(name);assert(q('#rows').children.length>0);
 }
 tab('Picture');
 let f=field('#rows','white_duv');f.value='-0.02';f.oninput();
 assert.deepEqual(commands,['gaming_mode=ON']);
 await f.onchange();const u=field('#rows','Undo white_duv');assert(!u.disabled);await u.onclick();
 assert.deepEqual(commands,['gaming_mode=ON','white_duv=-0.02','white_duv=-0.006']);
 await q('#lock').onclick();controls=false;await pair('123456');tab('Picture');
 assert(q('#nativeOpen').hidden&&q('#upload').hidden);
 assert(!field('#rows','white_duv'));assert(!field('#game','gaming_mode'));
 console.log('Pairing UI, tabs, switches, temperatures, release-only sliders, undo and read-only passed');
})().catch(e=>{console.error(e);process.exitCode=1});
