from pathlib import Path
p=Path(__file__).resolve().parent
s=(p/'thin36.cpp').read_text()
s=s.replace('e?64:81','e?81:100')
s=s.replace('g=g+M*(sq(q)+sq(b)*I(2)-t*I(3));','''F l=q/sq(F(2)+z[i]),w=q/sq(F(1)+z[i]*I(2));
       // Linear minorant across the two positive-part breakpoints.
       if(shape==1)g=g+M*(sq(q)+sq(b)*I(2)-t*I(3));
       else g=g+M*(sq(q)+(sq(b)+sq(l)+sq(w))*I(2)-t*I(7));''')
s=s.replace('g=g-pos(sq(F(1)/d)-t);','''g=g-pos(sq(F(1)/d)-t);
       if(i<3){
           if(Y[j].r.b>S*51/100 && Y[k].r.b>S*51/100){
               need(shape!=1 && i==2);
               g=g-(F(rat(1,81))-t)*I(2);
           }
       }''')
s=s.replace('if(ds[e].a<S/100)','if(ds[e].a<S/1000)').replace('depth>=22','depth>=18').replace('10000*(c.b-c.a)','0*(c.b-c.a)')
s=s.replace('I(0,rat(1,5000).b)','I(0,rat(1,1000000).b)')
s=s.replace('   for(auto [i,j,k]:ff)if(j>=3){','   int count=0;for(auto [i,j,k]:ff)if(j>=3){').replace('need(shape!=1 && i==2);','need(shape!=1 && i==2); ++count;').replace('   ds[e]=g.d[0];','   need(count==(shape==1?0:1)); ds[e]=g.d[0];')
s=s.replace('int main(){','int main(int argc,char**argv){').replace('    deep=leaves=0;', '    if(argc>1 && shape!=atoi(argv[1]))continue;\n    deep=leaves=0;')
(p/'thin38.cpp').write_text(s)

