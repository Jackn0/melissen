// Dyadic verification, charges for L domains with finite exterior radii <=64.
// Compile from the run folder: c++ -O3 -std=c++17 -ftrapv balance/prove.cpp -o /tmp/mel_balance
#include "../edge/dyadic.hpp"
#include <iostream>
#include <chrono>
using namespace std;
using F=J<4>;
using Box=array<I,4>;
const I ip=inv(pi),quarter=rat(1,4),third=rat(1,3),one64=rat(1,64);
const F unit(1);
struct Row{I L,U,H,K,P,A,B,u,v,b,w,c,g;};
I z(Z n){return rat(n,1000000);}
Row table[]={
// L,U,max exterior curvature*64, K, wall, intercept,slope, sqrt, square, pure, wall-pair, nonwall pair with opposite wall, nonwall only
 {rat(147,10),16,rat(1182,1000),z(55064),z(449189),z(449088),z(837307),z(1484564),z(13210),z(72045),z(306828),z(34745),0},
 {rat(134,10),rat(147,10),rat(1406,1000),z(55672),z(447212),z(447050),z(1429213),z(2761808),0,z(102599),z(431768),z(59850),0},
 {rat(115,10),rat(134,10),rat(1848,1000),z(55656),z(446520),z(446349),z(1276150),z(2443644),0,z(164875),z(703819),z(76236),0},
 {9,rat(115,10),rat(2779,1000),z(57537),z(440523),z(440357),z(1090108),z(2051968),z(1427),z(218873),z(822460),z(324900),z(656600)},
 {6,9,rat(5136,1000),z(56925),z(435927),z(435729),z(1000619),z(1873328),0,z(291079),z(1006034),z(607640),z(821460)},
 {3,6,rat(13100,1000),z(53539),z(434948),z(434819),z(834983),z(1525581),0,z(368716),z(1378864),z(560715),z(1023485)},
 {1,3,49,z(-7006),z(494069),z(493930),z(395718),z(294143),z(32860),z(515998),z(1789005),z(1065970),z(1459947)}
};
Row t;
int it,kind;
F gain(const F&a,const F&b,const F&c,const F&s){
 F d=a+b+c+s*2;
 if(d.r.a>=S)return F(0);
 F G=unit/sq(d)-unit;
 if(G.r.a<0){
    G.r=I(0,G.r.b);
    for(I& x:G.d)x=I(min(0LL,x.a),max(0LL,x.b));
 }
 for(auto pr:{make_pair(&a,&b),make_pair(&a,&c),make_pair(&b,&c)}){
    F w=s+*pr.first+*pr.second;
    if(d.r.a+2*w.r.a<S)G=G+gain(*pr.first,*pr.second,d,w);
 }
 return G;
}
F energy(const array<F,3>&x,int nex){
 // First nex entries are exterior curvatures times 64 (walls 0), remaining entries radii.
 array<F,3> k;
 for(int i=0;i<3;i++)k[i]=(i<nex?x[i]*one64:unit/x[i]);
 const F&a=k[0];const F&b=k[1];const F&c=k[2];
 F s=root(a*b+a*c+b*c),h=unit/s;
 F balance=F(rat(1,2))-gain(a,b,c,s);
 for(int i=0;i<3;i++){
    if(k[i].r.b==0){balance=balance-h*t.P;continue;}
    F w=h*k[i],al=angle(w);
    // dA/dk_i is -2 A_i/k_i, A_i=(k_i h - atan(k_i h))/(pi k_i^2).
    I Ai=(w.r-al.r)*ip/sq(k[i].r);
    F area(Ai);
    for(int j=0;j<4;j++)area.d[j]=(-2*Ai/k[i].r)*k[i].d[j];
    balance=balance+area*(1-t.K);
    if(i<nex){
        balance=balance-al*(F(t.A)/k[i]+F(t.B));
    }else{
        I beta=nex==2?third:(nex==0&&i==2?I(0):quarter);
        F lam=root(x[i])*t.u+sq(x[i])*t.v;
        balance=balance-(sq(x[i])*t.K+lam)*al*ip+lam*beta;
    }
 }
 return balance;
}
F expression(const Box& x){
 F a(x[0],0),b(x[1],1),r(x[2],2),R(x[3],3);
 if(kind==0)return energy({a,b,r},0)-F(t.b);
 if(kind==1||kind==2)return energy({a,b,r},1);
 I m=kind==3?t.w:(kind==4?t.c:t.g);
 return energy({a,b,r},2)-energy({a,b,R},2)+F(m);
}
bool outside(const Box& x){
 auto [a,b,r,R]=x;
 if(kind==0)return a.a>b.b||b.a>r.b;
 if(kind==1||kind==2)return b.a>r.b||(sq(b)+sq(r)).a>307*S;
 if(r.a>R.b||a.a>b.b)return true;
 I c=kind==3||kind==5?I(1):I(0);
 I test=(a+b+c+2*root(a*b+a*c+b*c))*R;
 return test.a>64*S||(kind==4&&test.b<64*S);
}
Z cuts,dead,rangeok,mvok,depth;
bool certify(const F& f,Box y){
 if(f.r.a>=0){rangeok++;return true;}
 I z(0);
 for(int j=0;j<4;j++){
    I a=y[j],d=f.d[j];
    Z m=d.a>=0?a.a:(d.b<=0?a.b:(a.a+a.b)/2);
    y[j]=I(m,m);z=z+d*(a-y[j]);
 }
 if((expression(y).r+z).a>=0){mvok++;return true;}
 return false;
}
void show(Box x){
 for(I a:x)cout<<" ["<<a.a/double(S)<<","<<a.b/double(S)<<"]";
}
bool run(Box x,int lv=0){
 depth=max(depth,Z(lv));
 if(outside(x)){dead++;return true;}
 int w=-1;
 for(int i=0;i<4;i++)if(x[i].b>2*x[i].a+1){w=i;break;}
 if(w==-1){
    F f=expression(x);
    if(certify(f,x))return true;
    double best=0;
    for(int i=0;i<4;i++){
      Z j=x[i].b-x[i].a;
      I d=f.d[i];
      double cost=double(j)*(0.0005*S+double(d.b-d.a)+.01*max(abs(d.a),abs(d.b)));
      if(j>1&&cost>best){w=i;best=cost;}
    }
    if(lv>100||w<0||f.r.b<0){
       show(x);cout<<" fail "<<f.r.mid()<<" lv "<<lv<<endl;
       return false;
    }
 }
 Z a=x[w].a,b=x[w].b,m=(a+b)/2;
 if(m==a)throw runtime_error("split");
 cuts++;
 x[w]=I(a,m);if(!run(x,lv+1))return false;
 x[w]=I(m,b);return run(x,lv+1);
}
int main(int argc,char**argv){
 bool all=true;
 if(table[0].U.a!=16*S||table[6].L.b!=S)throw runtime_error("endpoint");
 for(it=0;it<7;it++){
    t=table[it];
    if(it&&table[it-1].L.a!=t.U.a)throw runtime_error("join");
    if((9*t.b-2*t.w-t.c).a<0||(9*t.b-3*t.g).a<0||(it<6&&((1+root(t.H))*(1+root(t.H))*t.L).a<64*S))throw runtime_error("data");
    if(argc>=2&&it!=atoi(argv[1]))continue;
    I q(1*S,t.H.b),r(S,t.U.b),R(t.L.a,t.U.b);
    for(kind=0;kind<6;kind++){
      if(argc>=3&&kind!=atoi(argv[2]))continue;
      auto t0=chrono::steady_clock::now();
      cuts=dead=rangeok=mvok=depth=0;
      Box x{kind==0?r:((kind==1||kind==3)?I(0):q),kind<=2?r:q,r,kind<=2?I(0):R};
      bool ok=run(x);
      if(ok&&cuts+1!=dead+rangeok+mvok)throw runtime_error("count");
      all&=ok;
      cout<<(ok?"OK":"NO")<<" "<<it<<" "<<kind<<" "<<cuts<<" "<<dead<<" "<<rangeok<<" "<<mvok<<" "<<depth<<" "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
    }
 }
 return all?0:1;
}
