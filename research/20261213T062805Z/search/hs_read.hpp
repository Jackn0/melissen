constexpr Z SCALE=1000000000000LL;
I pr(Z n){return rat(n,SCALE);}
void convert(const char* p,int n){
 ifstream f(p);
 if(!f||n<1||n>8192)throw logic_error("mass input");
 vector<Mass> groups(n);vector<int> count(n);
 int rows=0;
 Z x0,x1;
 I all=0;
 while(f>>x0){
   if(!(f>>x1)||x0<0||x0>x1||x1>SCALE)throw logic_error("box");
   ++rows;
   int j=min<Z>(n-1,(x0+x1)*n/(2*SCALE));
   Mass &m=groups[j];
   I xx(pr(x0).a,pr(x1).b);
   if(!count[j]++)m.h=xx;
   else m.h=I(min(m.h.a,xx.a),max(m.h.b,xx.b));
   auto read=[&](I &k){
      Z a,b;
      if(!(f>>a>>b)||a<0||a>b)throw logic_error("mass");
      k=k+I(pr(a).a,pr(b).b);
   };
   read(m.total);read(m.b);read(m.a);read(m.d);read(m.c);
 }
 if(!f.eof())throw logic_error("mass EOF");
 for(int j=0;j<n;j++)if(count[j]){
   const auto &m=groups[j];all=all+m.total;
   for(int k:{-1,1})data1.push_back({1+m.h*k,m.total,m.a,m.b,m.c,m.d});
 }
 if(!all.a)throw logic_error("empty");
 cout<<"rows "<<rows<<" scale "<<S<<" mass "<<all.a<<" "<<all.b<<" groups "<<data1.size()/2<<endl;
}
