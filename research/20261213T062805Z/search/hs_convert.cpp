#include "hs_dyadic.hpp"
#include <iostream>
#include <fstream>
#include <vector>
#include <cstdlib>
using namespace std;
constexpr Z SCALE=1000000000000LL;
I pr(Z x0,Z x1){return I(rat(x0,SCALE).a,rat(x1,SCALE).b);}
I pos(I x){return I(max(0LL,x.a),max(0LL,x.b));}
I cap(I x,Z a,Z b){return I(max(a,x.a),min(b,x.b));}
I cos_eval(I x){
 if(x.a<0||x.b>S)throw logic_error("cos domain");
 I y=sq(pi*x),c=1;
 for(int j=15;j>=1;j--)c=1-c*y*rat(1,2*j*(2*j-1));
 return cap(c+I(-1,1),-S,S);
}
constexpr int CO=65536;
I cos_table[CO+1];
I cos1(Z t){
 t%=2*S;
 if(t<0)t=-t;
 if(t>S)t=2*S-t;
 return I(cos_table[(t+S/CO-1)/(S/CO)].a,cos_table[t/(S/CO)].b);
}
I range_cos(I t){
 I p=cos1(t.a),q=cos1(t.b);
 Z a=min(p.a,q.a),b=max(p.b,q.b);
 for(Z k=((t.a>>B));k*S<=t.b;++k)if(k*S>=t.a){
    if(k%2)a=-S;else b=S;
 }
 return I(a,b);
}
I log_small(I x){
 if(x.a<S||x.b>2*S)throw logic_error("log domain");
 I v=(x-1)/(x+1),u=sq(v),w=0;
 for(int j=15;j>=0;j--)w=rat(1,2*j+1)+u*w;
 return 2*v*w+I(-1,1);
}
I minuslog(Z x){
 static I l2=log_small(2);
 if(x<=0||x>S)throw logic_error("log");
 int k=0;
 while(x<S){x*=2;k++;}
 return l2*k-log_small(I(x,x));
}
I em1rel(I v){
 if(v.a<0||v.b>16*S)throw logic_error("em1");
 I x=v*rat(1,16),p=1;
 for(int j=15;j>=1;j--)p=1+p*x*rat(1,j+1);
 p=p+I(0,1);
 for(int k=0;k<4;k++){p=p*(1+x*p*rat(1,2));x=2*x;}
 return p;
}
I unit_primitive(I r,I a,I q){
 if(a.b==0)return I(0);
 I v=r*a;
 I l=pos(I(minuslog(v.b).a,minuslog(v.a).b));
 return a*(1+l*em1rel(l*(1-q)))/q;
}
struct Bin{I h,m,c1p,c1n,c2p,c2n;bool active=false;};
vector<Bin> bins;
Z cells=0;int ntiles=0,ndisk=0;
void add_cell(I x,I y,I m){
 if(!m.b)return;
 x=cap(x,0,S);
 int j=min<Z>(bins.size()-1,((x.a+x.b)*Z(bins.size()))/(2*S));
 auto &b=bins[j];
 if(!b.active){b.active=true;b.h=x;}
 else b.h=I(min(b.h.a,x.a),max(b.h.b,x.b));
 I v=range_cos(y),w=range_cos(y*2);
 b.m=b.m+m;
 b.c1p=b.c1p+m*pos(v);b.c1n=b.c1n+m*pos(-v);
 b.c2p=b.c2p+m*pos(w);b.c2n=b.c2n+m*pos(-w);
 cells++;
}
I qlo,qhi,alpha;
void disk(I x,I y,I r,int res,bool half){
 int n=(r.b*res+S-1)/S;
 if(n<1||n>16384)throw logic_error("radial resolution");
 int nt=1;while(nt*7<11*n)nt*=2;
 if(nt>2*CO)throw logic_error("angular resolution");
 I v0=unit_primitive(r,1,qlo),v1=unit_primitive(r,1,qhi);
 I scale=alpha*pi*sq(r);
 for(int i=1;i<=n;i++){
    I a=rat(n*n-i*i,n*n);
    I w0=unit_primitive(r,a,qlo),w1=unit_primitive(r,a,qhi);
    I whole=scale*pos(I((v1-w1).a,(v0-w0).b));
    v0=w0;v1=w1;
    int k=1;while(k*7<i*11)k*=2;
    I dm=whole*rat(1,4*k);
    I t=r*I(rat(i-1,n).a,rat(i,n).b);
    int step=CO/(2*k);
    if(!step)throw logic_error("angle grid");
    for(int j=0;j<k;j++){
       I X=t*I(cos_table[(j+1)*step].a,cos_table[j*step].b);
       I Y=t*I(cos_table[(k-j)*step].a,cos_table[(k-j-1)*step].b);
       add_cell(x+X,y+Y,dm);add_cell(x+X,y-Y,dm);
       if(!half){add_cell(x-X,y+Y,dm);add_cell(x-X,y-Y,dm);}
    }
 }
}
void printp(ostream& f,I x){
 f<<Z((W(x.a)*SCALE)>>B)<<' '<<Z((W(x.b)*SCALE+S-1)>>B);
}
int main(int argc,char**argv){
 if(argc<4){cerr<<"usage: hs_convert tail.dat disks.dat output.dat [512] [1024]\n";return 1;}
 int N=argc>4?atoi(argv[4]):512,res=argc>5?atoi(argv[5]):1024;
 if(N<1||N>8192||res<1||res>16384)throw logic_error("resolution");
 for(int i=0;i<=CO;i++)cos_table[i]=cos_eval(rat(i,CO));
 bins.resize(N);
 ifstream tail(argv[1]),full(argv[2]);
 Z x0,x1,y0,y1,m0,m1,s0,s1,a0,a1;
 if(!(tail>>s0>>s1>>a0>>a1)||s0<1300000000000LL||s1>2*SCALE||s0>s1||a0<0||a0>a1)throw logic_error("header");
 qlo=pr(s0-SCALE,s0-SCALE);qhi=pr(s1-SCALE,s1-SCALE);alpha=pr(a0,a1);
 while(tail>>x0){
   if(!(tail>>x1>>y0>>y1>>m0>>m1)||x0<0||x1>SCALE||x1<x0||y0<0||y1>2*SCALE||y0>y1||m0<0||m0>m1)throw logic_error("tail");
   add_cell(pr(x0,x1),pr(y0,y1),pr(m0,m1));
   ntiles++;
 }
 if(!tail.eof()||!ntiles)throw logic_error("tail EOF");
 disk(0,0,1,res,true);
 while(full>>x0){
   if(!(full>>x1>>y0>>y1>>m0>>m1)||x0<0||x1>SCALE||x1<x0||y0<0||y1>2*SCALE||y0>y1||m0<=0||m0>m1||m1>SCALE)throw logic_error("disk");
   disk(pr(x0,x1),pr(y0,y1),pr(m0,m1),res,false);
   ndisk++;
 }
 if(!full.eof()||!ndisk)throw logic_error("disk EOF");
 ofstream f(argv[3]);if(!f)throw logic_error("output");
 I M=0,a=0,b=0;int active=0;
 for(auto &r:bins)if(r.active){
   ++active;M=M+r.m;a=a+r.c1p-r.c1n;b=b+r.c2p-r.c2n;
   printp(f,r.h);
   for(auto v:{r.m,r.c1p,r.c1n,r.c2p,r.c2n}){f<<' ';printp(f,v);}
   f<<'\n';
 }
 f.close();if(!f)throw logic_error("export");
 cout<<"tail "<<ntiles<<" disks "<<ndisk<<" sectors "<<cells-ntiles<<" bins "<<active<<" mass ";printp(cout,M);
 cout<<" cos1 ";printp(cout,a);cout<<" cos2 ";printp(cout,b);cout<<"\n";
}
