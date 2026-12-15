// Offline Chromium printing from REPORT.html, with chapter breaks and a source index.
const path=require('node:path'),fs=require('node:fs'),{chromium}=require('playwright-core');
const {pathToFileURL}=require('node:url');
const root=path.resolve(__dirname,'..');
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM,headless:true,args:['--disable-gpu','--disable-background-networking']});
 try{
  const page=await browser.newPage({viewport:{width:850,height:1200},offline:true});
  await page.goto(pathToFileURL(path.join(root,'REPORT.html')).href);
  await page.emulateMedia({media:'print'});
  const src=fs.readFileSync(process.env.MATH_FONT).toString("base64");
  await page.addStyleTag({content:`
   @font-face{font-family:ReportMath;src:url(data:font/otf;base64,${src}) format("opentype");font-style:normal;font-weight:normal}
   @page{size:A4;margin:0}
   *{box-sizing:border-box}html,body{width:210mm;margin:0;padding:0;background:white;color:#182f2c;-webkit-print-color-adjust:exact;print-color-adjust:exact}
   body{font:15px/1.67 "WenQuanYi Micro Hei",sans-serif}
   .sheet{width:210mm;height:296.8mm;margin:0;position:relative;padding:13.4mm 17mm 13mm;break-after:page}
   .sheet:last-child{break-after:auto}
   .kicker,.pageno{display:flex;align-items:center;justify-content:space-between;color:#42655e;font-size:12.2px;line-height:1.4}
   .kicker{border-bottom:1.25px solid #347869;padding-bottom:9px;margin-bottom:18px;font-weight:600;letter-spacing:.035em}
   .pageno{position:absolute;bottom:12mm;left:17mm;right:17mm;padding-top:8px;border-top:1px solid #b3ccc4}
   .chapter{--size:14.8px;font-size:var(--size);line-height:1.68;overflow-wrap:break-word}
   h1{font-size:1.92em;font-weight:700;line-height:1.4;letter-spacing:-.025em;margin:0 0 .4em}
   h2{border:none;line-height:1.4;font-size:1.53em;margin:1.1em 0 .5em;padding:0;letter-spacing:-.01em}
   h3{font-size:1.27em;line-height:1.4;margin:1em 0 .45em;color:#165549}
   h2:first-child,h3:first-child{margin-top:0}
   p,ol,ul{margin:.61em 0}li{margin:.42em 0}h1+p{font-size:.88em;line-height:1.5}
   .entry{padding:12px 17px;border-left:3.5px solid #0e6d5a}
   strong,b,h1,h2{color:#123b33}
   a,.ref{color:#0b6857;text-decoration:none}
   code{font: .84em/1.4 "DejaVu Sans Mono",monospace;padding:0 2px;background:#edf4ef}
   .equation{display:flex;align-items:center;justify-content:center;overflow:visible;background:#f1f6f3;max-width:100%;padding:8px 7px;margin:.5em 0;border-radius:5px}
   math,math *{font-family:ReportMath,math}.equation math{font-family:ReportMath,math}math{font-size:1.1em;color:#152b28}
   math[display=block]{font-size:1.1em;margin:.16em auto}
   .wide{margin:.6em 0}
   table{font-size:.92em;line-height:1.55}td,th{padding:.44em .46em}td{color:#183d34}
   .eg{display:grid;grid-template-columns:44% 1fr;gap:14px;align-items:center;border:1px solid #cfdfd8;border-radius:9px;margin-top:1.05em;padding:10px 15px 10px 6px}
   .eg svg{display:block;width:100%}.eg p{font-size:.94em;margin:.18em 0}.eg b{font-size:1.06em}.eg .important{font-size:1.12em;color:#91421c}
   .notes{background:#f1f5f1;padding:.8em 1em;margin-top:.9em;font-size:.9em;border-radius:5px}
   .notes p:first-child{margin-top:0}.notes p:last-child{margin-bottom:0}
   .chapter>ol[start="4"]{margin-top:0}
   .chapter .source{font-size:.89em;margin-top:.8em}
   .chapter .source a{display:block;margin-bottom:.32em}
  `});
  await page.evaluate(async()=>{await document.fonts.load('16px ReportMath');await document.fonts.ready});
  const data=await page.evaluate(async ({example})=>{
    const src=document.querySelector('article');
    const parts=Array.from({length:6},()=>[]);
    const split={sec2:1,sec5:2,sec7:3,sec10:4,sec11:5};
    let j=0;
    for(const p of [...src.children]){
      if(p.tagName==='FOOTER')continue;
      if(p.id in split)j=split[p.id];
      for(const a of p.querySelectorAll('a')){
        if(a.protocol==='file:'){
          const s=document.createElement('span');s.className='ref';s.textContent=a.textContent;a.replaceWith(s);
        }
      }
      parts[j].push(p.outerHTML);
    }
    const eg='<div class="eg">'+example+'<div><b>边长 6 的等边三角形</b><p>绿色为内切圆，蓝色为三枚角链圆，橙色为两枚侧缝圆。编号表示放入顺序。</p><p class="important">六圆面积和为 π(29/2 − 6√3)</p><p>覆盖率约为 82.78%。</p></div></div>';
    parts[0].splice(4,0,eg);
    parts[5].push('<h3>形式化核验索引</h3><table><thead><tr><th>检查事项</th><th>随附源码</th></tr></thead><tbody>'+
      [['独立题面与实际放圆规则','Independent/Statement.lean'],['欧氏全局最优和面积公式','Six/Result.lean'],['两种题面等价、严格正半径','Independent/Review.lean · Positive.lean'],['以各前缀面积检验贪心','Witness/Prefix.lean'],['编译声明与公理依赖','tests/inspect.lean · Audit.lean'],['完整复现与补充核查','README.html · REVIEW.html']].map(([a,b])=>'<tr><td>'+a+'</td><td><code>'+b+'</code></td></tr>').join('')+'</tbody></table>');
    parts[5].push('<div class="notes"><p><b>核验记录</b>　332 个主工程和上游模块从源码重建，另有 1 个前缀等价模块。主定理只依赖 propext、Classical.choice、Quot.sound。随附程序给出构造和复算示例，源代码及核查日志见交付包。</p><p>核验使用 Lean 4.34.1 的内核，尚无第三方同行评议。定理范围截至六圆。</p></div>');
    parts[5].push('<div class="source"><a href="https://armj.math.stonybrook.edu/html-articles/Files-2015-2024/16-47/">原问题　Ninjbat · Armenian Journal of Mathematics</a><a href="https://github.com/bence-hervay/malfatti/tree/30eb1dcb9c8e720dace16f857a967b0f4d967ed0">上游证明　Bence Hervay · github.com/bence-hervay/malfatti · 30eb1dc</a></div>');
    const titles=['结果与题意','构造与面积公式','精确计算与贪心规则','全局上界与接触图','连续形状与整数证书','适用范围与核验索引'];
    document.body.innerHTML=parts.map((p,i)=>'<div class="sheet"><div class="kicker"><span>三角形圆填充研究　/　Melissen 猜想</span><span>'+titles[i]+'</span></div><div class="chapter">'+p.join('\n')+'</div><div class="pageno"><span>Lean 4.34.1　·　2026 年 12 月 14 日</span><span>0'+(i+1)+'　/　06</span></div></div>').join('\n');
    await document.fonts.ready;
    const sizes=[];
    for(const [i,e] of [...document.querySelectorAll('.chapter')].entries()){
      const footer=e.parentElement.querySelector('.pageno');
      const gap=()=>Math.round(footer.getBoundingClientRect().top-e.getBoundingClientRect().bottom);
      let px=16.4;
      do{
        e.style.setProperty('--size',px+'px');
        if(gap()>=19)break;
        px=Math.round((px-.1)*10)/10;
      }while(px>=12);
      const bad=[...e.querySelectorAll('.equation math, table')].filter(m=>m.getBoundingClientRect().width>e.getBoundingClientRect().width+0.5).length;
      sizes.push({page:i+1,px,gap:gap(),bad});
    }
    return sizes
  },{example:fs.readFileSync(path.join(root,'example.svg'),'utf8')});
  console.log(data);
  if(data.some(x=>x.gap<11||x.bad>0)) throw Error("overflow");
  fs.mkdirSync(path.join(root,'output/pdf'),{recursive:true});
  await page.pdf({path:path.join(root,'output/pdf/Melissen-six.pdf'),printBackground:true,preferCSSPageSize:true,displayHeaderFooter:false,tagged:true,outline:true});
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
