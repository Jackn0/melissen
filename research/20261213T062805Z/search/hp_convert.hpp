// Read a cover of a fundamental half-cell. Each row has six integers over 10^12.
constexpr Z SCALE=1000000000000LL;
I pr(Z n){return rat(n,SCALE);}
I pospart(I t){return I(max(Z(0),t.a),max(Z(0),t.b));}
I cospi(Z k){
 k%=2*SCALE;
 if(k>SCALE)k=2*SCALE-k;
 return I(tr(pr(k).b)[2].a,tr(pr(k).a)[2].b);
}
I rcos(Z a,Z b){
 I p=cospi(a),q=cospi(b);
 Z l=min(p.a,q.a),h=max(p.b,q.b);
 for(Z k=(a+SCALE-1)/SCALE;k<=b/SCALE;k++){
   if(k%2)l=-S;else h=S;
 }
 return I(l,h);
}
void convert(const char* p,int n){
 ifstream f(p);
 if(!f||n<1||n>8192)throw logic_error("mass input");
 vector<Mass> groups(n);vector<int> count(n);
 int rows=0;
 Z x0,x1,y0,y1,a,b;
 I all=0;
 while(f>>x0){
   if(!(f>>x1>>y0>>y1>>a>>b))throw logic_error("short row");
   if(x0<0||x0>x1||x1>SCALE||y0<0||y0>y1||y1>2*SCALE||a<0||a>b||b>SCALE)
     throw logic_error("bounds");
   ++rows;
   int j=min<Z>(n-1,(x0+x1)*n/(2*SCALE));
   Mass &m=groups[j];
   I xx(pr(x0).a,pr(x1).b),mm(pr(a).a,pr(b).b);
   if(!count[j]++)m.h=xx;
   else m.h=I(min(m.h.a,xx.a),max(m.h.b,xx.b));
   I q=-rcos(y0,y1),s=-rcos(2*y0,2*y1);
   all=all+mm;
   m.total=m.total+mm;
   m.a=m.a+pospart(q)*mm;m.b=m.b+pospart(-q)*mm;
   m.c=m.c+pospart(s)*mm;m.d=m.d+pospart(-s)*mm;
 }
 if(!f.eof()||all.a>S||all.b<S)throw logic_error("mass total");
 for(int j=0;j<n;j++)if(count[j]){
   const auto &m=groups[j];
   for(int k:{-1,1})data1.push_back({1+m.h*k,m.total,m.a,m.b,m.c,m.d});
 }
 cout<<"rows "<<rows<<" scale "<<S<<" mass "<<all.a<<" "<<all.b<<" groups "<<data1.size()/2<<endl;
}
