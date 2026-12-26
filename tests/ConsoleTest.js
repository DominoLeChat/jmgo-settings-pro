// Run the exact embedded page script against a minimal offline DOM and simulated API.
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
const page=fs.readFileSync('scripts/console.html','utf8'),script=page.split('<script>')[1].split('</script>')[0];
class Element {
 constructor(tag){this.tag=tag;this.children=[];this.value='';this.style={};this.classList={add(){}}}
 append(...x){this.children.push(...x)}
 replaceChildren(...x){this.children=x}
 setAttribute(k,v){this[k]=v}
 getAttribute(k){return this[k]}
 removeAttribute(k){delete this[k]}
 getContext(){return new Proxy({},{get:()=>()=>{},set:()=>true})}
 remove(){}
 showModal(){this.open=true}
 close(){this.open=false}
 focus(){}
}
const elements={},q=k=>elements[k]??=new Element(k);
const views=['home','picture','remote','health','more'];
for(const v of views){const b=new Element('button');b['data-view']=v;q('#tabs').append(b)}

// The projector's own list of readings, so that a new one cannot be forgotten on the page.
const ent=fs.readFileSync('java/com/jmgo/setting/mqtt/Ent.java','utf8');
const known=ent.split('\n').filter(x=>/add\(new Ent\("\w+",/.test(x)&&!x.includes('.sens()')).map(x=>x.match(/new Ent\("(\w+)"/)[1]).concat([1,2,3,4].map(i=>'laser'+i+'_temp'));
assert(known.length>60);
const values={dmd_temp:'62',laser_max:'50',thermal_fresh:'ON',dmd_margin:'13',laser_margin:'8',laser_shutdown_margin:'8.5',mcu_fault:'OFF',white_duv:'-0.006',white_kelvin:'6500',volume:'12',gaming_mode:'OFF',memc:'1',hdr_mode:'auto',hdr_detected:'ON',low_latency_active:'OFF',iris:'OFF',iris_position:'dynamic',contrast_auto:'OFF',source:'HDMI',input:'HDMI',picture_mode:'cinema',fan1_rpm:'764',fan2_rpm:'930',boot_time:'2026-01-01T00:00:00+00:00'};
const types={gaming_mode:{type:'switch'},iris:{type:'switch'},contrast_auto:{type:'switch'},volume:{type:'number',min:0,max:100,step:1},white_duv:{type:'number',min:-.032,max:.032,step:.002},
 iris_position:{type:'select',options:['dynamic','2','3','4','5','6','7']},picture_mode:{type:'select',options:['standard','cinema']},memc:{type:'select',options:['0','1','2','3']}};
let moves=[],keys=[],keyRunning=false,line=0,menu='ok';
let powers=[],powerDown=true;
let commands=[],controls=true,reply='ok',down=false,sample=1000000,timers=[];
const items=()=>known.map(key=>({key,name:key,unit:'',value:values[key]??'1',...(controls?types[key]:{})}));
const context=vm.createContext({
 document:{activeElement:q('body'),documentElement:q('html'),querySelector:q,getElementById:()=>null,createElement:t=>new Element(t),addEventListener(){}},
 window:{scrollTo(){}},getComputedStyle:()=>({getPropertyValue:()=>'#fff'}),confirm:()=>true,setInterval(){},clearTimeout(id){timers[id-1]=null},
 setTimeout(f,ms){timers.push({f,ms});return timers.length},AbortController,
 fetch:async(path,opts)=>{
  if(down)throw new TypeError('offline');
  if(path==='/pair')return opts.body==='123456'?{ok:true,json:async()=>({token:'ABCDEFGHIJKLMNOP'})}:{status:401};
  if(opts.headers.Authorization!=='Bearer ABCDEFGHIJKLMNOP')return {status:401};
  if(path==='/files')return {ok:true,json:async()=>[]};
  if(path==='/command'&&opts.body.startsWith('menu=')){
   const op=opts.body.slice(5);keys.push(op);assert(!keyRunning,'one key at a time');keyRunning=true;await new Promise(r=>setImmediate(r));keyRunning=false;
   if(op==='down')line++;if(op==='up')line--;
   return {ok:true,json:async()=>menu==='ok'?{result:'ok',rows:['Picture mode','Brightness','Contrast'].map((name,i)=>({name,id:'row_'+(i+2),focus:i===line}))}:{result:menu}}
  }
  if(path==='/command'&&opts.body.startsWith('power=')){powers.push(opts.body.slice(6));if(reply==='ok'&&powerDown)down=true;return {ok:true,json:async()=>({result:reply})}}
  if(path==='/command'&&opts.body.startsWith('focus=')){moves.push(opts.body.slice(6));return {ok:true,json:async()=>({result:reply})}}
  if(path==='/command'){commands.push(opts.body);const [k,v]=opts.body.split('=');if(reply==='ok')values[k]=v;return {ok:true,json:async()=>({result:reply})}}
  return {ok:true,json:async()=>({controls,files:true,items:items(),mqtt:'connected',sample:sample+=26000,age:0})};
 }
});
vm.runInContext(script,context);
const idle=async()=>{for(let i=0;i<12;i++)await new Promise(r=>setImmediate(r))};
const flatten=x=>[x,...x.children.flatMap(flatten)];
const text=root=>flatten(q(root)).map(x=>x.textContent??'').join('|');
const field=(root,label)=>flatten(q(root)).find(x=>x['aria-label']===label);
const run=ms=>{const due=timers.filter(t=>t&&t.ms===ms);timers=timers.map(t=>t&&t.ms===ms?null:t);due.forEach(t=>t.f())};
async function pair(code){q('#code').value=code;await q('#pair').onsubmit({preventDefault(){}});await idle()}
async function tab(n){q('#tabs').children.find(x=>x['data-view']===n).onclick();await idle()}
(async()=>{
 await pair('000000');assert.match(q('#hint').textContent,/Code not accepted/);
 await pair('123456');assert(q('#pair').hidden&&!q('nav').hidden);
 assert.match(text('#home'),/62 °C/);assert.match(text('#home'),/13 °C below shutdown, which is at 75 °C/);assert.match(text('#home'),/Temperatures are normal/);

 // Every reading is on a page, directly or through the heat scale.
 for(const v of views)await tab(v);
 const used=new Set([...script.matchAll(/group\(root,[^;]*?'([a-z0-9_ ]+)'/g)].flatMap(m=>m[1].split(' ')));
 const indirect=['iris','input','input_signal','input_fps','dmd_temp','laser_max','dmd_margin','laser_margin','laser_shutdown_margin','thermal_fresh','sample_age','fan1_rpm','fan2_rpm'];
 assert.deepEqual(known.filter(k=>!used.has(k)&&!indirect.includes(k)),[]);

 // Heat: the alert starts 2.5 °C before laser dimming and 5 °C before DMD shutdown.
 Object.assign(values,{laser_max:'55.5',laser_margin:'2.5',laser_shutdown_margin:'3'});await q('#refresh').onclick();await tab('health');
 assert.match(text('#health'),/The laser is close to the limit/);
 Object.assign(values,{dmd_temp:'70',dmd_margin:'5'});await q('#refresh').onclick();assert.match(text('#health'),/The DMD chip and the laser are close/);
 values.thermal_fresh='OFF';await q('#refresh').onclick();assert.match(text('#health'),/No recent temperature reading/);
 Object.assign(values,{laser_max:'50',laser_margin:'8',laser_shutdown_margin:'8.5',dmd_temp:'62',dmd_margin:'13',thermal_fresh:'ON'});await q('#refresh').onclick();

 await tab('home');await field('#home','Gaming mode').onclick();
 await tab('picture');assert(flatten(field('#picture','Motion compensation')).slice(1).every(b=>b.disabled));
 await tab('home');await field('#home','Gaming mode').onclick();
 assert.deepEqual(commands,['gaming_mode=ON','gaming_mode=OFF']);commands=[];

 // A slider writes on release, several taps on + make one change, and Undo restores the value.
 await tab('picture');const name='Green / magenta (Duv)';
 let f=field('#picture',name);f.value='-0.02';f.oninput();assert.deepEqual(commands,[]);
 await f.onchange();await field('#picture','Undo '+name).onclick();
 assert.deepEqual(commands,['white_duv=-0.02','white_duv=-0.006']);commands=[];
 for(let i=0;i<3;i++)field('#picture','Raise '+name).onclick();
 assert.deepEqual(commands,[]);run(600);await idle();assert.deepEqual(commands,['white_duv=0.000']);commands=[];

 // A refusal is explained and the old value comes back.
 reply='manual colour required';f=field('#picture',name);f.value='0.01';await f.onchange();
 assert.match(q('#notice').textContent,/colour temperature to manual/);assert.equal(Number(field('#picture',name).value),0);reply='ok';commands=[];
 values.contrast_auto='ON';await q('#refresh').onclick();assert(!field('#picture','Auto contrast').disabled);

 // Focus: every tap is one movement, in order. Autofocus holds the steps back while it runs.
 const lens=n=>field('#picture','Focus: '+n);
 for(const n of ['small step forward','small step forward','large step back'])lens(n).onclick();await idle();assert.deepEqual(moves,['+1','+1','-3']);moves=[];
 reply='focusing';lens('small step back').onclick();lens('small step back').onclick();await idle();assert.deepEqual(moves,['-1']);assert.match(q('#notice').textContent,/Autofocus is running/);reply='ok';moves=[];
 const auto=()=>flatten(q('#picture')).find(x=>x.id==='c-focus-auto');auto().onclick();await idle();assert.deepEqual(moves,['auto']);assert(auto().disabled&&lens('small step back').disabled);
 assert.deepEqual(commands,[]);

 // The iris: Dynamic or one fixed position, as in the projector menu.
 const iris=()=>field('#picture','Iris position').children,stop=n=>iris().find(b=>b.textContent===n);
 assert.deepEqual(iris().map(b=>b.textContent),['Dynamic','F/2','F/3','F/4','F/5','F/6','F/7']);assert.equal(stop('Dynamic')['aria-checked'],'true');
 stop('F/4').onclick();await idle();assert.deepEqual(commands,['iris_position=4']);assert.equal(stop('F/4')['aria-checked'],'true');
 assert(stop('Dynamic').disabled&&!stop('F/2').disabled);assert.match(text('#picture'),/Turn off Auto contrast to use Dynamic/);
 values.contrast_auto='OFF';await q('#refresh').onclick();assert(!stop('Dynamic').disabled);
 reply='rate limited';stop('F/2').onclick();await idle();assert.match(q('#notice').textContent,/five seconds/);assert.equal(stop('F/4')['aria-checked'],'true');reply='ok';commands=[];

 // Remote
 await tab('remote');assert.equal(q('#nativeRows').children[0].textContent,'Picture mode');
 // Quick taps are all sent, in order, with one request each, and the list follows without replacing its buttons.
 const pad=label=>flatten(q('#nativeKeys')).find(x=>x['aria-label']===label||x.textContent===label),first=q('#nativeRows').children[0];
 const here=()=>q('#nativeRows').children.filter(x=>x['aria-current']==='true').map(x=>x.textContent);
 assert.deepEqual(here(),['Picture mode']);keys=[];
 for(const k of ['Down','Down','Up','OK'])pad(k).onclick();
 for(let i=0;i<4;i++)await idle();
 assert.deepEqual(keys,['down','down','up','ok']);assert.deepEqual(here(),['Brightness']);assert.equal(q('#nativeRows').children[0],first);
 keys=[];q('#nativeRows').children[2].onclick();await idle();assert.deepEqual(keys,['row_4']);
 menu='Confirm locally for this setting';pad('OK').onclick();await idle();assert.match(q('#notice').textContent,/projector remote/);assert.equal(q('#nativeRows').children.length,3);
 menu='Finish on the projector';pad('OK').onclick();await idle();assert.match(q('#nativeMsg').textContent,/Another window covers the menu/);
 menu='Open All Settings or close any Android dialog';pad('Back').onclick();await idle();assert.match(q('#nativeMsg').textContent,/menu is closed/);assert.equal(q('#nativeRows').children.length,0);
 pad('Open').onclick();await idle();assert.match(q('#nativeMsg').textContent,/did not open the menu/);
 menu='ok';pad('Open').onclick();await idle();assert.equal(q('#nativeRows').children.length,3);
 q('#find').value='keyst';q('#find').oninput();assert.match(text('#found'),/Auto keystone/);
 q('#find').value='update';q('#find').oninput();assert(flatten(q('#found')).filter(x=>x.tag==='button').every(x=>x.disabled));

 down=true;await q('#refresh').onclick();assert(!q('#offline').hidden);assert.match(q('#status').textContent,/Not connected/);
 down=false;await q('#refresh').onclick();assert(q('#offline').hidden);

 // Power: one command, the page says why the projector went silent, and notices when it stayed on.
 const choose=async n=>{const before=powers.length;q('#powerOpen').onclick();assert(q('#power').open);q('#powerRows').children.find(b=>b.textContent===n).onclick();await idle();assert(!q('#power').open&&q('#sure').open);assert.equal(powers.length,before);assert.equal(q('#sureYes').textContent,n);q('#sureYes').onclick();await idle();assert(!q('#sure').open)};
 assert.deepEqual(q('#powerRows').children.map(b=>b.textContent),['Standby','Restart','Shut down']);assert(!q('#powerOpen').hidden);
 q('#powerOpen').onclick();q('#powerCancel').onclick();assert(!q('#power').open);
 q('#powerOpen').onclick();q('#powerRows').children[2].onclick();q('#sureNo').onclick();await idle();assert(!q('#sure').open);assert.deepEqual(powers,[]);
 for(const [n,op,said] of [['Standby','standby',/in standby/],['Restart','restart',/is restarting/],['Shut down','shutdown',/is shut down/]]){
  await choose(n);assert.deepEqual(powers.splice(0),[op]);run(6000);await idle();
  assert.match(q('#offline').textContent,said);assert(!q('#offline').hidden&&q('#powerOpen').hidden);run(25000);await idle();assert.match(q('#offline').textContent,said);
  down=false;await q('#refresh').onclick();assert(q('#offline').hidden&&!q('#powerOpen').hidden);
 }
 down=true;await q('#refresh').onclick();assert.match(q('#offline').textContent,/may be asleep/);down=false;await q('#refresh').onclick();
 powerDown=false;await choose('Standby');run(6000);await idle();run(25000);await idle();assert.match(q('#notice').textContent,/still on/);assert(q('#offline').hidden);
 reply='refused by firmware';await choose('Restart');assert.match(q('#notice').textContent,/refused this change/);reply='ok';powerDown=true;powers=[];

 await q('#lock').onclick();assert(!q('#pair').hidden&&q('nav').hidden);
 controls=false;await pair('123456');await tab('picture');assert(!field('#picture',name)&&!field('#picture','Focus: small step back'));
 assert(q('#powerOpen').hidden);
 await tab('remote');assert(q('#remoteOn').hidden&&!q('#remoteLocked').hidden);
 await tab('more');assert(q('#sending').hidden);await tab('home');assert(!field('#home','Gaming mode'));assert.deepEqual(commands,[]);
 console.log('Pairing, tabs, all readings, heat, switches, sliders, undo, refusals, remote, power, reconnection and read-only passed');
})().catch(e=>{console.error(e);process.exitCode=1});
