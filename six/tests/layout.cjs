// Standalone numerical regression and event-handler tests. Node, no packages.
const fs=require('node:fs'),assert=require('node:assert/strict'),vm=require('node:vm');
const html=fs.readFileSync(__dirname+'/../layout.html','utf8');
const scripts=[...html.matchAll(/<script[^>]*>([\s\S]*?)<\/script>/g)].map(m=>m[1]);
const elem=()=>({style:{},children:[],value:6,addEventListener(k,fn){this[k]=fn},setAttribute(k,v){this[k]=v}});
const elements=Object.fromEntries([...html.matchAll(/ id="([^"]+)"/g)].map(m=>[m[1],elem()]));
for(const [id,key] of [['presets','sides'],['steps','step']]){
  const exp=new RegExp('data-'+key+'="([^"]+)"','g');
  elements[id].children=[...html.matchAll(exp)].map(m=>Object.assign(elem(),{dataset:{[key]:m[1]}}));
}
const context=vm.createContext({document:{getElementById:id=>elements[id]}});
vm.runInContext(scripts.join('\n'),context);
const construct=context.construct;
const dist=(p,q)=>Math.hypot(p[0]-q[0],p[1]-q[1]);
let err=0,cases=0;
function check(s,n=6){
  const {discs,V,unit,area,value,R}=construct(s,n);
  assert.equal(discs.length,n);
  for(let i=0;i<3;i++)assert(Math.abs(dist(V[(i+1)%3],V[(i+2)%3])-s[i]/unit)<1e-12);
  for(const [i,{pos:p,r}] of discs.entries()){
    assert(r>0);
    if(i>0)assert(discs[i-1].r>=r-1e-12);
    for(let j=0;j<i;j++)err=Math.max(err,r+discs[j].r-dist(p,discs[j].pos));
    for(let j=0;j<3;j++){
      const a=V[j],b=V[(j+1)%3],num=(b[0]-a[0])*(p[1]-a[1])-(b[1]-a[1])*(p[0]-a[0]);
      err=Math.max(err,r-num/dist(a,b));
    }
  }
  assert(err<1e-10,JSON.stringify({err,s,n}));
  assert(Math.abs(area/(Math.PI*R*R)-value)<1e-10);
  cases++;
}
for(const x of [[1,1,2],[1,4,5],[0,4,4],[-1,4,5],[5,3,1],[Infinity,2,3]])assert.throws(()=>construct(x,6));
for(const n of [0,1.2,7])assert.throws(()=>construct([1,1,1],n));
let seed=6789;
function rand(){seed=(1664525*seed+1013904223)>>>0;return (seed+.5)/2**32}
for(let k=0;k<5000;k++){
  const [a,b,c]=[rand(),rand(),rand()];
  for(let n=1;n<=6;n++)check([a+b,b+c,c+a],n);
}
for(const b of elements.presets.children){
  b.onclick();
  for(const x of elements.steps.children){
    x.onclick();
    assert.equal(elements.error.hidden,true);
    assert.equal((elements.figure.innerHTML.match(/<circle /g)||[]).length,Number(x.dataset.step));
    assert.equal((elements.rows.innerHTML.match(/<tr /g)||[]).length,Number(x.dataset.step));
    check(b.dataset.sides.split(' ').map(Number),Number(x.dataset.step));
  }
}
elements.a.value=-3;elements.a.input();assert.equal(elements.drawing.hidden,true);
elements.presets.children[0].onclick();assert.equal(elements.drawing.hidden,false);
if(process.env.PREVIEW_SVG)fs.writeFileSync(process.env.PREVIEW_SVG,elements.figure.innerHTML+'\n');
for(const v of [[1,1,1e-5],[1,1,1.9999999],[2,2.00000001,2],[9.4e15,8e15,5.5e15],[1,1.1,2.09999]])check(v);
const E=construct([6,6,6],6);
assert.equal(E.used,2);
assert(Math.abs(E.R*E.unit-Math.sqrt(3))<1e-14);
assert(Math.abs(E.area*E.unit**2-Math.PI*(4+6/(1+Math.sqrt(3))**4))<1e-13);
console.log('N=1..6. Numerical tests:',cases,'max normalized geometric violation:',err);
for(const s of [[6,6,6],[3,4,5],[2,9,10],[6,7,8]]){
  const u=construct(s,6); console.log('sides',s,'radii',u.discs.map(x=>+(x.r*u.unit).toPrecision(10)).join(','),'area',u.area*u.unit**2,'packing fraction',u.ratio);
}
console.log('PASS invalid inputs, presets, step handlers, SVG/table counts, area formula, geometric constraints');
