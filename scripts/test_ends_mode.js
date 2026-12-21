// scripts/test_ends_mode.js [moment.js]
// Tests the ends mode of dynamic-atlas-v8/moment.js (9.6.6: fade is the
// default, xian's "ship it" in chat 2026-12-21) on the real functions, lifted
// out of the file with a stubbed location: the default, the hash writer
// omitting the default and carrying a chosen hold, the reader on both modes,
// on no mode (null, so applyMoment leaves the default) and on a bogus one.
// Plain node, no jsdom. Run: node scripts/test_ends_mode.js dynamic-atlas-v8/moment.js
// Prints "N passed, M failed" and exits 1 on any failure. 7 cases.
const fs=require('fs'); const src=fs.readFileSync((process.argv[2] || 'dynamic-atlas-v8/moment.js'),'utf8');
const grab=(name)=>{const i=src.indexOf('function '+name+'('); let d=0,j=src.indexOf('{',i); for(let k=j;k<src.length;k++){if(src[k]==='{')d++; if(src[k]==='}'){d--; if(!d) return src.slice(i,k+1);}}};
let code=src.slice(src.indexOf('var LAYER_IDS'), src.indexOf('var FADE_SPAN_YEARS'))+'\n'+grab('readHash')+'\n'+grab('currentHash')+'\n';
code+="var currentYear=1600; function formatHashYear(y){return y+'CE';} function enabledLayerNames(){return ['political','religion'];} function parseHashYear(s){return 1600;}\n";
let pass=0,fail=0; const ok=(c,n)=>{c?pass++:(fail++,console.log('FAIL: '+n));};
const run=(hash,extra)=>new Function('URLSearchParams','location',code+extra)(URLSearchParams,{hash});
ok(run('', "return ENDS_MODE;")==='fade','1: default mode is fade');
ok(run('', "return currentHash();")==='#t=1600CE&layers=political,religion','2: hash omits the default mode');
ok(run('', "ENDS_MODE='hold'; return currentHash();")==='#t=1600CE&layers=political,religion&ends=hold','3: hash carries hold when chosen');
ok(run('#t=1600CE&layers=political&ends=hold', "return readHash().ends;")==='hold','4: &ends=hold parses');
ok(run('#t=1600CE&layers=political&ends=fade', "return readHash().ends;")==='fade','5: &ends=fade parses');
ok(run('#t=1600CE&layers=political', "return readHash().ends;")==null,'6: no &ends= leaves the default');
ok(run('#t=1600CE&ends=bogus', "return readHash().ends;")==null,'7: a bogus mode is ignored');
console.log('ends mode tests: '+pass+' passed, '+fail+' failed'); process.exit(fail?1:0);
