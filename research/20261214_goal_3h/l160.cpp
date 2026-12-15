// Dyadic verification for the 1/160 bound on L spaces.
// Adapted from ../balance/prove.cpp. Compile with -std=c++17 -O3 -ftrapv.
#include "../20261213T062805Z/edge/dyadic.hpp"
#include <iostream>
#include <chrono>
using namespace std;
using F=J<4>;
using Box=array<I,4>;
const I ip=inv(pi),quarter=rat(1,4),third=rat(1,3),scale=rat(1,160);
const F unit(1);
struct Row{I L,U,H,K,P,A,B,m3,u,v,w2,b,w,c,g,Q,mu,T;};
constexpr int num=17, bins=10;
const int keys[num]={2,3,4,5,6,7,8,9,10,12,14,16,20,25,30,35,40};
struct Atom{I p,c;};Atom atom[num];
int M=0;
const Z arr[bins][32]={
 {36,40,12282,1929616,42698897,42985556,-312574328,387282772,45991967,25837409,0,0,0,0,0,1297457,0,0,662490,1007222,0,583832,682730,624896,0,0,206964,0,1738700,6294007,2421409,0},
 {32,36,15280,1925891,42420279,42491640,-320382867,449635396,43859758,25747119,0,0,0,0,0,1119889,78997,257727,634682,863951,0,672846,668080,415700,0,246924,152256,0,3215925,11453017,4024860,0},
 {28,32,19335,1841292,41598448,41739053,-278398600,401051995,155181201,12696833,0,0,0,0,1024909,0,495354,476781,1047799,0,405902,674831,698722,0,313660,436265,0,0,3840996,13407669,5169085,0},
 {24,28,25028,2191332,42990562,43124843,-234872164,402289859,43169816,30244792,0,0,0,0,0,0,91706,1594455,0,367431,1000145,612619,0,592684,246387,0,0,0,7744858,12514297,43061165,22696586},
 {20,24,33433,2322655,43058827,43259237,-124592336,297287765,207863219,0,0,0,0,0,0,0,472476,552075,462614,1084549,494652,600344,0,730183,0,0,0,0,13850205,35276393,53649278,19626039},
 {16,20,46756,3084134,42763184,42786291,-39207662,290069850,190135875,0,0,0,0,0,0,688311,408323,562754,0,1281103,293119,0,614492,0,0,0,0,0,14988225,48747175,36385516,44626622},
 {12,16,70305,3627861,42461883,42476452,-8519234,268564120,184951054,0,0,0,0,0,611912,232732,654228,849592,0,0,863756,306638,0,0,0,0,0,0,17004943,63829223,25278905,50652450},
 {8,12,120559,5372185,42746736,42743091,25434295,336570138,68573710,37318320,0,0,0,0,0,208581,264005,399957,286276,328573,0,0,0,0,0,0,0,0,11919152,41979713,21603294,23118912},
 {4,8,283510,5287657,41096502,41091578,44149261,160793515,143703624,0,0,0,0,0,1489433,0,854760,0,0,0,0,0,0,0,0,0,0,0,25989310,100809850,28207851,65383298},
 {1,4,1357019,1018453,47776829,47772449,49766670,0,70908734,0,520444,0,20637,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,49478750,194499380,44100021,129808695},
};
I z(Z n){return rat(n,100000000);}
Row t;
int it,kind;
void load(){
 auto d=arr[it];
 t.L=I(d[0]);t.U=I(d[1]);t.H=rat(d[2],10000);
 t.K=z(d[3]);t.P=z(d[4]);t.A=z(d[5]);t.B=z(d[6]);t.m3=z(d[7]);t.u=z(d[8]);t.v=z(d[9]);t.w2=z(d[10]);
 t.b=z(d[28]);t.w=z(d[29]);t.c=z(d[30]);t.g=z(d[31]);
 t.Q=sq(t.U)*(1+inv(sq(sq(1+root(t.U*scale)))));
 t.mu=I(1);t.T=I(1);
 M=0;
 for(int j=0;j<num;j++){
    I p=z(d[11+j]),c=I(keys[j]*keys[j]);
    if(p.a<0)throw runtime_error("weight");
    if(!p.b)continue;
    t.mu=t.mu-p;t.T=t.T-p*c;
    atom[M++]={p,c};
 }
 t.T=t.T*rat(1,2);
 if(t.mu.a<=0||min({t.m3.a,t.u.a,t.v.a,t.w2.a,t.b.a,t.w.a,t.c.a,t.g.a})<0)throw runtime_error("sign");
}
F pos(F g){
 if(g.r.b<=0)return F(0);
 if(g.r.a<0){
    g.r=I(0,g.r.b);
    for(I& x:g.d)x=I(min(0LL,x.a),max(0LL,x.b));
 }
 return g;
}
F gain(const F&a,const F&b,const F&c,const F&s){
 F d=a+b+c+s*2;
 if(d.r.a>=S)return F(0);
 F r2=unit/sq(d);
 F G=pos(r2-unit);
 for(int j=0;j<M && atom[j].c.a<r2.r.b;j++)G=G-pos(r2-F(atom[j].c))*atom[j].p;
 for(auto pr:{make_pair(&a,&b),make_pair(&a,&c),make_pair(&b,&c)}){
    F w=s+*pr.first+*pr.second;
    if(d.r.a+2*w.r.a<S)G=G+gain(*pr.first,*pr.second,d,w);
 }
 return G;
}
F energy(const array<F,3>&x,int nex){
 // First nex entries are exterior curvatures times 160 (walls 0), remaining entries radii.
 array<F,3> k;
 for(int i=0;i<3;i++)k[i]=(i<nex?x[i]*scale:unit/x[i]);
 const F&a=k[0];const F&b=k[1];const F&c=k[2];
 F s=root(a*b+a*c+b*c),h=unit/s;
 F balance=F(t.T)-gain(a,b,c,s);
 for(int i=0;i<3;i++){
    if(k[i].r.b==0){balance=balance-h*t.P;continue;}
    F w=h*k[i],al=angle(w);
    // dA/dk_i is -2 A_i/k_i, A_i=(k_i h - atan(k_i h))/(pi k_i^2).
    I Ai=I(w.r.a-at_pt(w.r.a).b,w.r.b-at_pt(w.r.b).a)*ip/sq(k[i].r);
    F area(Ai);
    for(int j=0;j<4;j++)area.d[j]=(-2*Ai/k[i].r)*k[i].d[j];
    balance=balance+area*(t.mu-t.K);
    if(i<nex){
        balance=balance-al*(F(t.A)/k[i]+F(t.B));
    }else{
        I beta=nex==2?third:(nex==0&&i==2?I(0):quarter);
        F r2=sq(x[i]);
        F lam=root(x[i])*t.u+x[i]*t.v+r2*t.w2-(sq(k[i])*k[i])*t.m3;
        F C=r2*t.K+lam;
        for(int j=M-1;j>=0 && r2.r.a<atom[j].c.b;j--)C=C-pos(F(atom[j].c)-r2)*atom[j].p;
        balance=balance-C*al*ip+lam*beta;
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
 if(kind==0)return a.a>b.b||b.a>r.b||(sq(b)+sq(r)).a>t.Q.b;
 if(kind==1||kind==2)return b.a>r.b||(sq(b)+sq(r)).a>t.Q.b;
 if(r.a>R.b||a.a>b.b)return true;
 I c=kind==3||kind==5?I(1):I(0);
 I test=(a+b+c+2*root(a*b+a*c+b*c))*R;
 return test.a>160*S||(kind==4&&test.b<160*S);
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
 if(arr[0][1]!=40||arr[bins-1][0]!=1)throw runtime_error("endpoint");
 for(it=0;it<bins;it++){
    load();
    if((it&&arr[it-1][0]!=arr[it][1])||arr[it][0]>=arr[it][1])throw runtime_error("join");
    if((9*t.b-2*t.w-t.c).a<0||(9*t.b-3*t.g).a<0||(((1+root(t.H))*(1+root(t.H))*t.L).a<160*S))throw runtime_error("data");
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
