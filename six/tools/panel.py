"""Generate the offline research index from local metadata and the record."""
import json,datetime,html,re,pathlib
P=pathlib.Path
now=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).strftime('%Y-%m-%d %H:%M')
meta=json.loads(P('notes/status.json').read_text())
src=meta['sources']
meta['updatedAt']=now
P('research-project.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2))
def link(h,t):return '<a href="'+html.escape(h)+'">'+html.escape(t)+'</a>'
def li(t):return '<li>'+t+'</li>'
def stage(i,s,t,x,f):
    return '<section><small>'+f'{i:02d}　'+s+'</small><h3>'+link(f,t+' ↗')+'</h3><p>'+x+'</p></section>'
cols=''.join(stage(j,*s) for j,s in enumerate(meta['steps'],1))
files=''.join(li(link(str(p),p.stem)) for p in sorted(P('Six').glob('*.lean')))
keys=[('Independent/Statement.lean','原始欧氏题面'),('Six/Result.lean','主定理和面积公式'),
      ('Independent/Review.lean','两种题面的等价性'),('Independent/Positive.lean','半径的正性与唯一性'),
      ('Witness/Prefix.lean','任意布局的贪心核验准则'),('exact/solve.py','有理数边长的精确计算器'),('logs/exact-example.log','等边三角形的精确结果'),('logs/statements.log','Lean 打印的完整题面'),('logs/verify.log','主验证日志'),('logs/inspect.log','编译后依赖核查'),('logs/axioms.log','917 条公理查询'),
      ('logs/crosscheck.log','逐图有理数复算'),('logs/replay-upstream.log','四圆上游重放'),('logs/local-replay.log','五圆与六圆重放'),('logs/prefix-axioms.log','前缀准则的公理核查'),
      ('logs/isolated.log','从 Mathlib 重建全部模块'),('logs/indexed-replay.log','独立题面重放'),('logs/fresh-root.log','主定理的空环境重放'),('logs/final-checked/run.log','完整终检与脚本校验')]
fromline=meta['knownBoundary']
P('index.html').write_text(f'''<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>{meta['title']}</title>
<style>
:root{{--ink:#153732;--info:#51665f;--accent:#0b6958;--rule:#d8dfd8;--paper:#f4f5ef}}
*{{box-sizing:border-box}}body{{background:var(--paper);color:var(--ink);max-width:1180px;margin:0 auto;padding:22px 26px 68px;font:16px/1.72 system-ui,sans-serif;overflow-wrap:anywhere;font-variant-numeric:tabular-nums}}
nav,.row,.links{{display:flex;align-items:center;gap:19px;flex-wrap:wrap}}nav{{padding:4px 0 20px;border-bottom:1px solid var(--rule);font-size:14px}}
nav b{{margin-right:auto;letter-spacing:.03em}}a{{color:var(--accent);text-underline-offset:4px}}a:hover{{color:#99491e}}nav a,section a{{text-decoration:none}}section a:hover{{text-decoration:underline}}
header{{display:grid;grid-template-columns:1.17fr 1fr;align-items:center;gap:32px;padding:36px 0 28px}}
h1,h2,h3,p,figure{{margin:0}}h1{{font-size:clamp(31px,4.2vw,51px);line-height:1.27;margin:9px 0 17px;letter-spacing:-.025em}}h2{{font-size:25px;margin:36px 0 10px;line-height:1.43}}h3{{font-size:18px;line-height:1.45}}
p{{color:var(--info)}}header p:first-of-type{{font-size:18px;color:var(--ink);margin-bottom:8px}}small{{font-size:13px;color:var(--info);letter-spacing:.02em}}header small{{color:var(--accent)}}
.links{{gap:9px;margin-top:21px}}.links a{{padding:8px 16px;border-radius:9px;background:white;border:1px solid var(--rule);text-decoration:none}}.links a:first-child{{background:var(--accent);color:white;border-color:var(--accent)}}.links a:hover{{box-shadow:0 0 0 2px var(--rule)}}
figure,section,details,.card{{background:white;border:1px solid var(--rule);border-radius:14px}}figure{{padding:12px 12px 16px}}figure img{{width:100%;display:block;max-height:272px}}figcaption{{font-size:14px;color:var(--info);text-align:center;padding-top:8px}}figcaption b{{color:#ab461b}}
.nums{{display:grid;grid-template-columns:repeat(4,1fr);gap:12px}}.card{{padding:14px 20px}}.card small{{display:block}}.card b{{font-size:27px;letter-spacing:-.01em}}main{{display:grid;grid-template-columns:repeat(3,1fr);gap:13px;margin:19px 0 23px}}section{{padding:20px 22px}}section h3{{margin:7px 0}}section p{{font-size:15px}}details{{padding:14px 19px;margin-top:15px}}summary{{cursor:pointer;font-weight:600}}ul{{padding-left:22px;margin:12px 0 5px}}li{{padding:3px 0}}details ul{{columns:3}}li{{break-inside:avoid}}footer{{font-size:14px;padding-top:18px;margin-top:28px;border-top:1px solid var(--rule)}}footer .row{{margin-top:15px}}
@media(max-width:800px){{header{{grid-template-columns:1fr;gap:18px;padding:22px 0}}main{{grid-template-columns:1fr 1fr}}.nums{{grid-template-columns:repeat(2,1fr)}}details ul{{columns:2}}nav{{gap:12px}}nav b{{width:100%}}}}
@media(max-width:520px){{body{{padding:17px 14px 35px}}main{{grid-template-columns:1fr}}.card{{padding:9px 13px}}.card b{{font-size:22px}}.links a{{font-size:14px;padding:7px 11px}}figure img{{max-height:206px}}header p:first-of-type{{font-size:17px}}details ul{{columns:1}}}}
</style></head>
<body>
<nav><b>三角形圆填充研究　/　Melissen 猜想</b><a href="REPORT.html">数学报告</a><a href="output/pdf/Melissen-six.pdf">PDF</a><a href="REVIEW.html">证明核查</a><a href="README.html">复现步骤</a><a href="notes/log.md">研究记录</a></nav>
<header>
<div><small>Lean 4.34.1　·　2026 年 12 月 14 日　·　DSW</small><h1>三角形内逐步放入最大圆<br>前六步均全局最优</h1>
<p>{fromline}</p><p>{meta['blocker']}</p>
<div class="links"><a href="layout.html">输入三边看布局 ↗</a><a href="REPORT.html">阅读证明</a><a href="Independent/Statement.lean">查看题面</a><a href="README.html#sec2">精确计算</a></div>
</div>
<figure><a href="layout.html"><img src="example.svg" alt="边长为 6 的等边三角形中，第五、六圆位于左下角的两处侧缝"></a><figcaption>等边三角形中，<b>第五、六枚圆</b> 落在角链两侧的缝隙。</figcaption></figure></header>
<div class="nums"><div class="card"><small>已证的圆数</small><b>1 至 6</b></div><div class="card"><small>五圆与六圆的图目录</small><b>399 + 2,530</b></div><div class="card"><small>给出辅助圆的分区</small><b>12,820</b></div><div class="card"><small>主工程及补充模块重放</small><b>332 + 1</b></div></div>
<h2>证明思路与源码</h2><p>先构造每步可放的最大圆，再排除任何总面积更大的布局。点击标题可查看相应的 Lean 文件。</p>
<main>{cols}</main>
<h2>审查入口</h2>
<p>主结论只依赖 Lean 的三项标准公理。<a href="REVIEW.html">核查报告</a> 记录了证明的覆盖范围、使用的依赖、负例测试和复查局限。</p>
<details open><summary>关键文件与日志</summary><ul>{''.join(li(link(p,t)) for p,t in keys)}</ul></details>
<details><summary>所有手写的主证明模块</summary><ul>{files}</ul></details>
<details><summary>参考资料与归属</summary><ul style="columns:1">{''.join(li(link(s['url'],s['claim'])) for s in src)}{li(link('licenses/NOTICE.md','上游代码和许可证说明'))}</ul></details>
<footer><p>更新于 {now} 上海时间。所有网页可离线阅读。交互页面使用浮点近似，实数证明和演示程序分别检验。</p>
<div class="row"><a href="README.html">复现与环境</a><a href="verify.sh">验证脚本</a><a href="sources.sha256">主源码校验值</a><a href="notes/log.md">研究过程</a></div></footer>
</body></html>''')

