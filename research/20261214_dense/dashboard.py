"""Package a local HTML reader for the exact audit table. No external assets."""
import csv,json
from fractions import Fraction as Q
from pathlib import Path
from variation import build

rows={}
for r in csv.DictReader(Path("margins.tsv").read_text().splitlines(),delimiter="\t"):
    rows.setdefault(r["phase"],[]).append([int(r["curvature"])]+
        [float(Q(r[s])) for s in ("period","gain_normalized","margin")])
disks=[[k,x,y] for (k,x,y),_ in build(128)]
data=json.dumps([rows,disks],separators=(',',':'))
page="""<!doctype html><html lang="zh"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>顶角与贪心面积</title>
<style>
*{box-sizing:border-box}body{background:#f5f3ed;color:#172d38;margin:0;font:16px/1.7 -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif}main{max-width:1020px;margin:auto;padding:36px 24px}h1,h2,h3,p{margin:0 0 12px}small{letter-spacing:.07em;color:#536669}h1{font:600 clamp(30px,5vw,49px)/1.35 Georgia,"Songti SC",serif;margin:15px 0}header{border-bottom:1px solid #b6bbb4;padding:0 0 18px}a{color:#00615b;text-underline-offset:4px}section{margin:28px 0}article{background:white;border:1px solid #d6dcd7;border-radius:14px;padding:20px}svg{width:100%;max-height:330px;display:block}label,button,select{font:inherit}select,button{padding:5px 11px;border:1px solid #a7b5b1;color:#173842;background:#fff;border-radius:7px}button{background:#17615a;color:white;cursor:pointer}.bar,.numbers{display:flex;flex-wrap:wrap;gap:10px 24px;align-items:center}.numbers{justify-content:space-between;font-size:14px;padding-top:15px;border-top:1px solid #dde1dd}.numbers b{display:block;font:600 23px/1.4 ui-monospace,monospace}.grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}#slack{color:#006b55}.note{color:#536669;font-size:14px}footer{border-top:1px solid #b6bbb4;padding:16px 0}@media(max-width:650px){.grid{display:block}.grid article{margin:12px 0}article{padding:14px}main{padding:24px 16px}}
</style><main>
<header><small>圆填充研究　 /　 2026.12.14　 /　 研究稿</small>
<h1>尖角三角形中，大圆错位能占优吗？</h1>
<p>当两个底角都充分小，且第 N 个贪心半径至少为内切半径的 1/128，研究稿给出全局贪心比较。角度界尚未显式化。任意三角形、任意 N 的问题仍未解决。</p>
<a href="REPORT.md">阅读主稿</a>　<a href="REVIEW.md">复核说明</a>　<a href="RESEARCH-LOG.md">研究记录</a></header>
<section><h2>两枚相切大圆上方的极限空隙</h2>
<p>深绿色圆在选定阈值下计入一阶比较。橙色圆对应同时碰到两条斜边的极限位置。虚线表示平墙向外的相对位移，竖向倍率只为示意。</p>
<article>
<div class="bar"><label>位置 u　<select id="position"></select></label><label>阈值 t　<select id="threshold"></select></label><button id="worst">查看最小余量</button></div>
<svg id="plot" viewBox="-0.06 -0.40 2.12 1.46" role="img" aria-label="两枚单位圆与平墙的接触空隙和插值折线"></svg>
<div class="numbers" aria-live="polite"><div>计入的上侧圆数<b id="count"></b></div><div>单位周期收益<b id="base"></b></div><div>归一化增益上界<b id="gain"></b></div><div>差值<b id="slack"></b></div></div>
</article><p class="note">比较值来自 <a href="margins.tsv">559 组精确分数</a>，页面显示小数。差值是一阶系数的余量，不能解读为最终布局的面积百分比。</p></section>
<section class="grid"><article><h3>所有正阈值的一阶比较</h3><p>把折线下的三角形面积逐个分配给触墙圆，能对任意顶角位置证明严格的一阶不等式。仍须证明极限接触结构符合条件。</p><a href="ALL_PHASES.md">连续位置的证明</a></article>
<article><h3>很小的阈值与多层接触</h3><p>任意层数的指定相切结构也能比较。要求左右位置不过分偏斜，核心圆达到阈值，其余空隙按贪心填充。</p><a href="EXTENSION.md">适用条件与推导</a></article></section>
<footer><p>计算复核通过，几何论证待外审。未获得一般证明、严格反例或通用多项式算法。</p><a href="audit.py">分数核查</a>　<a href="tail.cpp">小阈值程序</a>　<a href="replay.log">复算记录</a>　<a href="lean.log">Lean 记录</a>　<a href="upstream.log">上游验证</a></footer>
</main><script>
const [table,disks]=__DATA__;
const el=id=>document.getElementById(id),pos=el('position'),threshold=el('threshold');
for(const p of Object.keys(table))pos.add(new Option(p,p));
function redraw(){
 const row=table[pos.value].find(r=>r[0]===+threshold.value);
 const [k,P,E,S]=row,[a,b]=pos.value.split('/').map(Number),u=a/b;
 const circle=(x,y,r,fill)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+fill+'" stroke="#23404b" stroke-width=".0017"/>';
 let out='<path d="M0 0L'+(2*u)+' '+(-1.25*u*(1-u))+'L2 0Z" stroke="#d56c28" stroke-width=".008" stroke-dasharray=".02 .018" fill="#fdf0da"/>';
 out+=circle(0,1,1,'#dce4e5')+circle(2,1,1,'#dce4e5');
 out+='<path d="M-.02 0H2.02" stroke="#183746" stroke-width=".008"/>';
 let n=0;
 for(const [i,x,y] of disks){let marker=y===1&&x*b===2*i*a;if(i<=k)n++;out+=circle(x/i,y/i,1/i,marker?'#e88832':i<=k?'#19756b':'#f4f6f6')}
 el('plot').innerHTML=out;el('count').textContent=n;
 for(const [id,v] of [['base',P],['gain',E],['slack',S]])el(id).textContent=v.toFixed(8);
}
function show(k){threshold.replaceChildren();for(const [i] of table[pos.value])threshold.add(new Option('1/'+i,i));threshold.value=String(k);if(threshold.selectedIndex<0)threshold.selectedIndex=threshold.options.length-1;redraw()}
function reset(){pos.value='1/2';show(124)}
pos.onchange=()=>show(threshold.value);threshold.onchange=redraw;el('worst').onclick=reset;reset();
</script></html>"""
Path('index.html').write_text(page.replace('__DATA__',data))

