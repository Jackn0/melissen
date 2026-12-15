// Dyadic verification for the 1/144 bound on L spaces.
// Adapted from ../balance/prove.cpp. Compile with -std=c++17 -O3 -ftrapv.
#include "../20261213T062805Z/edge/dyadic.hpp"
#include <iostream>
#include <chrono>
using namespace std;
using F=J<4>;
using Box=array<I,4>;
const I ip=inv(pi),quarter=rat(1,4),third=rat(1,3),scale=rat(1,144);
const F unit(1);
struct Row{I L,U,H,K,P,A,B,m3,u,v,w2,b,w,c,g,Q,mu,T;};
constexpr int num=14, bins=9;
const int keys[num]={2,3,4,5,6,7,8,9,10,12,14,16,20,25};
struct Atom{I p,c;};Atom atom[num];
int M=0;
const Z arr[bins][29]={
 {32,36,12575,2132147,42063988,42197474,-229497052,440843914,53970172,25059895,0,0,0,0,565669,229953,460808,523513,1135599,0,0,931674,517281,248625,412607,1709008,4394591,4394591,0},
 {28,32,16074,2152234,41356589,41554576,-148493699,364975908,211246156,2094678,0,0,0,0,1316260,0,489259,488179,538355,365336,501202,1236191,16682,0,467493,5774364,22409521,4766824,0},
 {24,28,21012,2214730,42833246,43087035,-247258352,407215395,12294063,33770932,0,0,0,0,0,0,320558,1203684,0,548931,1059103,576951,0,579785,219910,8142814,14091772,43250920,0},
 {20,24,28336,2333108,42795821,42930098,-124376348,314301100,200082500,3413409,0,0,0,0,0,191871,379865,648966,115360,1551661,527941,208040,0,861523,0,11929069,25062753,56069740,35398415},
 {16,20,40001,3204792,42509250,42505107,-30196905,297582898,191009688,0,0,0,0,0,0,1111104,127532,0,1270089,662694,0,0,643792,0,0,13957926,46006417,31887715,41300183},
 {12,16,60719,3589862,42521346,42538243,-12022483,269019788,185617073,0,0,0,0,0,314492,436201,459442,1049091,0,0,809689,395139,0,0,0,16912842,62674392,25422003,50256929},
 {8,12,105149,5586166,42499689,42495156,8682681,369370842,5651723,52245892,0,0,0,0,0,210106,251374,275805,291210,287611,0,0,0,0,0,9729975,30256838,24494553,24767637},
 {4,8,250001,5370184,40904707,40898807,52597081,97971880,157231575,0,0,0,0,0,1443093,0,848317,0,0,0,0,0,0,0,0,26975919,104139752,29738478,71257441},
 {1,4,1210001,949838,47687261,47684459,44854546,0,47738225,9956061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,49466719,193205409,45870290,129155471},
};
I z(Z n){return rat(n,100000000);}
Row t;
int it,kind;
void load(){
 auto d=arr[it];
 t.L=I(d[0]);t.U=I(d[1]);t.H=rat(d[2],10000);
 t.K=z(d[3]);t.P=z(d[4]);t.A=z(d[5]);t.B=z(d[6]);t.m3=z(d[7]);t.u=z(d[8]);t.v=z(d[9]);t.w2=z(d[10]);
 t.b=z(d[25]);t.w=z(d[26]);t.c=z(d[27]);t.g=z(d[28]);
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
 // First nex entries are exterior curvatures times 144 (walls 0), remaining entries radii.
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
 return test.a>144*S||(kind==4&&test.b<144*S);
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
 if(arr[0][1]!=36||arr[bins-1][0]!=1)throw runtime_error("endpoint");
 for(it=0;it<bins;it++){
    load();
    if((it&&arr[it-1][0]!=arr[it][1])||arr[it][0]>=arr[it][1])throw runtime_error("join");
    if((9*t.b-2*t.w-t.c).a<0||(9*t.b-3*t.g).a<0||(((1+root(t.H))*(1+root(t.H))*t.L).a<144*S))throw runtime_error("data");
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
