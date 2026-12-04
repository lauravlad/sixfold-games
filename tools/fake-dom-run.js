// run the page script once with a tiny fake DOM to catch load-time errors that a syntax check misses
const fs=require('fs'); const code=fs.readFileSync(process.argv[2],'utf8');
const el=()=>new Proxy(function(){}, {get:(t,p)=>p==='dataset'?{}:p==='style'?{}:p==='classList'?{add(){},remove(){},toggle(){}}:p==='querySelectorAll'?()=>[]:p==='querySelector'?()=>null:p==='getContext'?()=>null:p==='clientWidth'||p==='clientHeight'?0:el(), set:()=>true, apply:()=>el()});
global.window=global; global.document={getElementById:()=>el(),querySelector:()=>null,querySelectorAll:()=>[],body:{dataset:{}},documentElement:{}, createElement:()=>el()};
global.localStorage={getItem:()=>null,setItem(){}}; global.addEventListener=()=>{}; global.getComputedStyle=()=>({getPropertyValue:()=>''}); global.scrollTo=()=>{}; global.location={search:'',href:'',hash:''}; global.matchMedia=()=>({matches:false,addEventListener(){}});
try { new Function(code)(); console.log('LOAD_OK'); process.exit(0); } catch(e){ console.log('LOAD_ERROR', e.message); process.exit(1); }
