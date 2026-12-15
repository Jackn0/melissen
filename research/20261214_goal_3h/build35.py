"""Attach each single-wall face to the all-disk face on the other side of its edge."""
from pathlib import Path
p=Path(__file__).resolve().parent
s=(p/'apex33.cpp').read_text()
rows=[]
for i,line in enumerate((p/'coupled35.log').read_text().splitlines()):
    typ,l,u,*d=line.split()
    k,P,C,v,w,b,j,t,a,y,sl=map(int,d)
    row=[k,P+350,C,v,w,b-400,j+200,t,a,y]
    rows.append('{rat(%d,4),rat(%d,4),'%(int(float(l)*4),int(float(u)*4))+','.join('z(%d)'%x for x in row)+'},')
s=s[:s.index('{rat(128,16)')]+'\n'.join(rows)+'\n'+s[s.index('};\nRow t;'):]
s=s.replace('it<12','it<4').replace('it>=4&&','true&&').replace('it<4&&','false&&')
s=s.replace('int it,kind;','int it,kind,mask;')
s=s.replace('if(kind==0)return energy({a,b,r},0,false,0)-F(t.b);','''if(kind==0){
    F f=energy({a,b,r},0,false,0)-F(t.b);
    if(mask&1) f=f+energy({F(0),a,b},1,true,0)+F(t.j);
    if(mask&2) f=f+energy({F(0),b,r},1,true,0)+F(t.j);
    if(mask&4) f=f+energy({F(0),a,r},1,true,0)+F(t.j);
    return f;
 }''')
a=s.index('    for(kind=0;')
b=s.index('      auto t0=',a)
s=s[:a]+'''    for(int test=0;test<10;test++){
      kind=test<7?0:(test==7?4:test==8?6:8);
      mask=test<7?test:0;
      if(argc>=3&&test!=atoi(argv[2]))continue;
'''+s[b:]
s=s.replace('<<it<<" "<<kind','<<it<<" "<<test')
(p/'apex35.cpp').write_text(s)

