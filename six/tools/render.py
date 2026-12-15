"""Build offline HTML versions of the reports. Optional, never used by Lean.
Rendered with Python Markdown 3.8.2 and latex2mathml 3.78.1."""
import re, html
from pathlib import Path
import markdown
from latex2mathml.converter import convert

doc='''<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>@TITLE</title><style>
:root{--ink:#173733;--text:#243e3b;--link:#006454;--tint:#eef4f1;--edge:#dce6df;--paper:#fff}
*{box-sizing:border-box}
body{margin:auto;background:var(--paper);color:var(--text);font:17px/1.88 system-ui,"PingFang SC",sans-serif;overflow-wrap:anywhere}
h1,h2,h3,b,strong{color:var(--ink)}h1{font-size:clamp(27px,3.3vw,40px);line-height:1.4;margin:0 0 .25em;letter-spacing:-.02em}
h2{border-top:1px solid var(--edge);padding-top:1.3em;font-size:25px;line-height:1.46;margin:2.2em 0 .9em}
h3{font-size:20px;line-height:1.48;margin:1.55em 0 .6em}
nav{max-width:1190px;margin:0 auto 40px;padding:21px 32px;font-size:14px;display:flex;align-items:center;flex-wrap:wrap;gap:16px;border-bottom:1px solid var(--edge)}
nav a:first-child{margin-right:auto;color:var(--ink);font-weight:650}nav a{text-decoration:none}
a{color:var(--link);text-decoration-thickness:1px;text-underline-offset:4px}
a:hover{color:#9d461e;text-decoration:underline}
main{display:grid;grid-template-columns:230px minmax(0,825px);gap:60px;max-width:1190px;margin:0 auto 90px;padding:0 32px;align-items:start}
aside{position:sticky;top:30px;font-size:14px;max-height:90vh;overflow:auto}
aside p{font-weight:600;color:#64756c;margin:4px 0 11px}
aside a{display:block;color:#34534e;text-decoration:none;border-left:2px solid var(--edge);padding:6px 13px;line-height:1.55}
aside a:hover{border-color:#be693a}
h1+p{color:#63746d;font-size:14px}
p,ul,ol{margin:1.05em 0}li{margin:.55em 0}li::marker{color:#006454;font-weight:600}
ul,ol{padding-left:1.55em}
code,pre{font: .88em/1.6 "SFMono-Regular",Consolas,monospace}
code{background:var(--tint);padding:2px 4px;border-radius:4px;overflow-wrap:anywhere}pre{background:var(--tint);padding:12px 16px;overflow:auto}pre code{padding:0;font-size:1em}
.wide{overflow-x:auto}table{width:100%;border-collapse:collapse;font-size:15px;line-height:1.6;font-variant-numeric:tabular-nums}tr{border-bottom:1px solid var(--edge)}th,td{padding:10px 13px;text-align:left}th{background:var(--tint);white-space:nowrap}
math{font-family:math,"STIX Two Math","Cambria Math","STIXGeneral","DejaVu Serif",serif;font-size:1.10em;color:#173733}mi[mathvariant=normal]{text-transform:none}math[display=block]{font-size:1.18em;margin:.35em auto;min-width:max-content}
.equation{overflow-x:auto;overflow-y:hidden;max-width:100%;margin:1em 0;padding:8px;background:#f5f8f5;border-radius:6px}
.entry{border-left:4px solid #146555;background:#f2f7f2;padding:15px 20px}
footer{margin-top:45px;padding-top:14px;border-top:1px solid var(--edge);font-size:14px}
footer a{margin-right:20px}
@media(max-width:880px){main{display:block;padding:0 20px;margin-bottom:50px}nav{padding:18px 20px;margin-bottom:25px}aside{position:static;margin-bottom:28px}aside p{display:none}aside a{display:inline-block;padding:3px 8px;margin:3px;border:1px solid var(--edge);border-radius:5px;font-size:13px}body{font-size:16px}h2{font-size:21px}td{padding:8px}}
@media print{aside,nav,footer{display:none}main{display:block;padding:0}body{font-size:11pt}h2,h3{break-after:avoid}table,.equation{break-inside:avoid}.equation{background:white}.wide,pre,.equation{overflow:visible}pre{white-space:pre-wrap}a{text-decoration:none;color:inherit}}
</style></head>
<body id="top"><nav><a href="index.html">← 六圆研究</a><a href="REPORT.html">数学报告</a><a href="REVIEW.html">证明核查</a><a href="README.html">复现</a><a href="layout.html">构造演示 ↗</a></nav>
<main><aside><p>本文目录</p>@TOC</aside><article>@BODY<footer><a href="#top">回到顶部 ↑</a><a href="@SOURCE">Markdown 源文</a></footer></article></main>
</body></html>
'''
def render(stem):
    raw=Path(stem+'.md').read_text()
    tokens={}
    def math(m):
        if not m[1]:return m[0]
        block=len(m[1])==2
        code=m[2].strip()
        val=convert(code,display='block' if block else 'inline')
        # Avoid browsers looking for mathematical-italic Greek outside their fallback fonts.
        val=re.sub(r'<mi>(&#x003[0-9A-F]{2};)</mi>',r'<mi mathvariant="normal">\1</mi>',val)
        if re.search(r'\\[a-zA-Z]+',val):print('potential commands',val[:120])
        key=f'XFORMULATOKEN{len(tokens)}ENDX'
        tokens[key]='<div class="equation">'+val+'</div>' if block else val
        return '\n\n'+key+'\n\n' if block else key
    raw=re.sub(r'```[\s\S]*?```|`[^`\n]+`|(\$\$?)([^$]+?)\1',math,raw)
    body=markdown.markdown(raw,extensions=['tables','fenced_code','sane_lists'])
    for k,v in tokens.items():
        if v.startswith('<div'):body=body.replace('<p>'+k+'</p>',v)
        body=body.replace(k,v)
    body=re.sub(r'href="(REPORT|README|REVIEW)\.md"',r'href="\1.html"',body)
    body=body.replace('<table>','<div class="wide"><table>').replace('</table>','</table></div>')
    if stem=='REPORT':body=body.replace('<p><strong>结论','<p class="entry"><strong>结论',1)
    toc=[]
    def header(m):
        idx='sec'+str(len(toc)+1)
        toc.append('<a href="#'+idx+'">'+m[2]+'</a>')
        return '<h'+m[1]+' id="'+idx+'">'+m[2]+'</h'+m[1]+'>'
    body=re.sub(r'<h([2-3])>([^\n]+?)</h\1>',header,body)
    title=re.search('<h1>(.+?)</h1>',body)[1]
    out=doc.replace('@TITLE',title).replace('@TOC','\n'.join(toc)).replace('@BODY',body).replace('@SOURCE',stem+'.md')
    assert 'XFORMULATOKEN' not in out
    Path(stem+'.html').write_text(out)
    print(stem,len(tokens),'formulas',len(toc),'headings')
if __name__=='__main__':
    for name in ['REPORT','REVIEW','README']:
        if Path(name+'.md').exists():render(name)

