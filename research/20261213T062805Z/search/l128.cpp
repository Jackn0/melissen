// Dyadic verification for the 1/128 bound on L spaces.
// Adapted from ../balance/prove.cpp. Compile with -std=c++17 -O3 -ftrapv.
#include "../edge/dyadic.hpp"
#include <iostream>
#include <chrono>
using namespace std;
using F=J<4>;
using Box=array<I,4>;
const I ip=inv(pi),quarter=rat(1,4),third=rat(1,3),one128=rat(1,128);
const F unit(1);
struct Row{I L,U,H,K,P,A,B,m3,u,v,w2,b,w,c,g,Q,mu,T;};
constexpr int num=14, bins=8;
const int keys[num]={2,3,4,5,6,7,8,9,10,12,14,16,20,25};
struct Atom{I p,c;};Atom atom[num];
int M=0;
const Z arr[bins][29]={
 {28,32,12954,2258018,41624862,43056009,-365053157,426631335,54146378,24564635,0,0,0,0,1181696,0,687827,525309,0,619823,575860,1198015,0,0,403971,4447379,16314079,4932168,0},
 {24,28,17147,2241994,42624304,43047107,-253507403,411525901,985752,34910473,0,0,0,0,0,0,447391,949595,40544,713755,947154,369753,341062,494954,198883,7985256,14628232,40496243,0},
 {20,24,23405,2313051,42641711,42768571,-134031903,309604604,197401965,2270173,0,0,0,0,0,214158,396415,466464,577281,1305560,609105,0,0,966087,0,12407033,27556754,54748458,0},
 {16,20,33433,3097166,42472217,42465331,-39915424,294506289,192312061,0,0,0,0,0,0,657397,386896,338130,1648468,12155,0,0,837316,0,0,14084285,46313881,31955059,39291991},
 {12,16,51348,3283094,42464464,42461178,-29038198,273290618,196351575,0,0,0,0,0,233792,436105,408435,1281986,0,0,206964,1185093,0,0,0,15906003,58054095,25209730,47105973},
 {8,12,90001,5362915,42158192,42155551,6628506,341602699,23859834,44010708,0,0,0,0,133586,318881,267172,312802,295052,338799,0,0,0,0,0,12098224,39922663,25739725,26827500},
 {4,8,216864,5376905,40726053,40717060,48919458,124152186,151364961,0,0,0,0,0,1482817,0,842373,0,0,0,0,0,0,0,0,26198144,99725139,31006611,65180933},
 {1,4,1063727,955079,47262787,47260612,43973509,0,46836348,9977881,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,49055413,188861226,49335304,134235168},
};
I z(Z n){return rat(n,100000000);}
Row t;
int it,kind;
void load(){
 auto d=arr[it];
 t.L=I(d[0]);t.U=I(d[1]);t.H=rat(d[2],10000);
 t.K=z(d[3]);t.P=z(d[4]);t.A=z(d[5]);t.B=z(d[6]);t.m3=z(d[7]);t.u=z(d[8]);t.v=z(d[9]);t.w2=z(d[10]);
 t.b=z(d[25]);t.w=z(d[26]);t.c=z(d[27]);t.g=z(d[28]);
 t.Q=sq(t.U)*(1+inv(sq(sq(1+root(t.U*one128)))));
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
 // First nex entries are exterior curvatures times 128 (walls 0), remaining entries radii.
 array<F,3> k;
 for(int i=0;i<3;i++)k[i]=(i<nex?x[i]*one128:unit/x[i]);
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
 return test.a>128*S||(kind==4&&test.b<128*S);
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
 if(arr[0][1]!=32||arr[bins-1][0]!=1)throw runtime_error("endpoint");
 for(it=0;it<bins;it++){
    load();
    if((it&&arr[it-1][0]!=arr[it][1])||arr[it][0]>=arr[it][1])throw runtime_error("join");
    if((9*t.b-2*t.w-t.c).a<0||(9*t.b-3*t.g).a<0||(((1+root(t.H))*(1+root(t.H))*t.L).a<128*S))throw runtime_error("data");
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
