// T and W local bounds. Dyadic interval proof with exact integer signs.
#include "../20261213T062805Z/edge/dyadic.hpp"
#include <iostream>
#include <chrono>
using namespace std;
using F=J<3>;
using Box=array<I,3>;
const I ip=inv(pi),quarter=rat(1,4),half=rat(1,2),eighth=rat(1,8);
const F unit(1);
I z(int n){return rat(n,1000000);}
struct Row{I L,U,K,P,C,u,v,b,j,T,W,Y;};
Row table[]={
{rat(128,16),rat(132,16),z(59795),z(479858),z(571834),z(913968),z(26508),z(284894),z(140620),z(0),z(393717),z(208046)},
{rat(132,16),rat(136,16),z(61959),z(471814),z(555297),z(662256),z(31490),z(275047),z(141469),z(0),z(390338),z(175365)},
{rat(136,16),rat(140,16),z(63748),z(465471),z(546096),z(489570),z(33795),z(267428),z(145919),z(0),z(380895),z(137425)},
{rat(140,16),rat(144,16),z(65150),z(460695),z(527380),z(223395),z(39995),z(252722),z(145866),z(0),z(364846),z(98071)},
{rat(128,16),rat(129,16),z(58111),z(485766),z(0),z(1135859),z(21638),z(307802),z(113062),z(220681),z(0),z(0)},
{rat(129,16),rat(130,16),z(58705),z(483584),z(0),z(1076278),z(22729),z(305520),z(114598),z(205608),z(0),z(0)},
{rat(130,16),rat(131,16),z(59299),z(481377),z(0),z(1017806),z(23782),z(303243),z(115951),z(191538),z(0),z(0)},
{rat(131,16),rat(132,16),z(59860),z(479317),z(0),z(960494),z(24788),z(300966),z(117412),z(177055),z(0),z(0)},
{rat(132,16),rat(133,16),z(60403),z(477324),z(0),z(892259),z(26168),z(298387),z(118551),z(162338),z(0),z(0)},
{rat(133,16),rat(134,16),z(60943),z(475330),z(0),z(848120),z(26772),z(296315),z(120229),z(147889),z(0),z(0)},
{rat(134,16),rat(135,16),z(61480),z(473298),z(0),z(806730),z(27291),z(294153),z(121856),z(133455),z(0),z(0)},
{rat(135,16),rat(136,16),z(62016),z(471099),z(0),z(758679),z(28032),z(291736),z(123147),z(119305),z(0),z(0)},
};
Row t;
int it,kind;
F positive(F x){
 if(x.r.b<=0)return F(0);
 if(x.r.a<0){
    x.r=I(0,x.r.b);
    for(I& y:x.d)y=I(min(0LL,y.a),max(0LL,y.b));
 }
 return x;
}
F energy(const array<F,3>&x,int nex,bool wall,F bet){
 const F&a=x[0];const F&b=x[1];const F&c=x[2];
 F h=wall?root(b*c):root(a*b*c/(a+b+c));
 F S0=h*(a+b+c);
 F e=S0*((1-t.K)*ip)+F(half);
 if(wall)e=e-h*t.P-positive(sq(b*c/(b+c+h*2))-unit);
 else e=e-positive(sq(unit/(unit/a+unit/b+unit/c+unit*2/h))-unit);
 for(int i=wall?1:0;i<3;i++){
    F al=angle(h/x[i]);
    F beta=nex==2?bet:((nex==0&&i==2)?F(0):F(quarter));
    F y=sq(x[i]);
    if(i<nex)e=e-y*al*((1-t.K)*ip)-x[i]*al*t.C;
    else e=e-y*al*ip+(root(x[i])*t.u+y*t.v)*(beta-al*ip);
 }
 return e;
}
I lognear(I x){ // 1<=x<=2
 I w=(x-1)/(x+1),f=w,s=f;
 for(int j=3;j<=25;j+=2){
    f=f*sq(w);s=s+f*rat(1,j);
 }
 return 2*s+I(-1,1);
}
const I ln2=lognear(2);
I lnpt(Z x){
 if(x<=0)throw runtime_error("nonpositive log");
 I r(0);Z m=S;
 while(x>2*m){m*=2;r=r+ln2;}
 while(x<m){m/=2;r=r-ln2;}
 return r+lognear(rat(x,m));
}
F logx(const F& x){
 F y(I(lnpt(x.r.a).a,lnpt(x.r.b).b));
 for(int j=0;j<3;j++)y.d[j]=x.d[j]/x.r;
 return y;
}
F asratio(F h){ // asinh(h)/h, 0<=h<=.1
 F w(1),h2=sq(h);
 I c(1);
 for(int n=1;n<=8;n++){
    c=c*rat(-(2*n-1),2*n);
    F term(c*rat(1,2*n+1));
    for(int j=0;j<n;j++)term=term*h2;
    w=w+term;
 }
 w.r=w.r+I(-1,1);
 w.d[0]=w.d[0]+I(-1,1); // h is x0, derivative tail <2e-16
 return w;
}
F optimum(F v,F y){
 if(v.r.b<=y.r.a)return F(0);
 F f=v-y-y*logx(v/y);
 if(v.r.a<y.r.b){
    f.r=I(0,max(0LL,f.r.b));
    for(I& i:f.d)i=I(min(0LL,i.a),max(0LL,i.b));
 }
 return f;
}
F small(F h,F a,F R,bool wedge){
 F q=root(unit+sq(h))-h;
 F r=wedge?R*sq(q):R;
 F as=asratio(h),eta=unit*quarter/as;
 F gamma=sq(q)*q*half/(unit+sq(q)),delta=gamma/sq(sq(unit+q));
 F factor=F((1-t.K)*ip)-h*(F(half)-angle(h)*ip);
 auto value=[&](F y){
    return sq(y)*factor-y*t.P-optimum(sq(y)*gamma,eta)-optimum(sq(y)*delta,eta)*2;
 };
 I bound=wedge?t.W:t.T;
 F g=value(a)-value(r)+h*(F(bound)-h*as*rat(3,2));
 return g;
}
F regular(F y,F a,F R,bool wedge){
 F q=sq(y),r=wedge?R*q:R,ih=y*2/(unit-q);
 F b=q/sq(unit+y);
 F result=(sq(a)-sq(r))*(ih*((1-t.K)*ip)-angle(y)*(ip*2))+(r-a)*t.P*ih+F(wedge?t.W:t.T);
 for(int j=0;j<2;j++){
    F w=j?b:q;
    int n=0;
    while((w.r*t.U).b>S){
        if(++n>32)throw runtime_error("angular chain");
        result=result+(positive(sq(w*r)-unit)-positive(sq(w*a)-unit))*(j?2:1);
        w=w*q;
    }
 }
 return result;
}
F expression(const Box& x){
 F a(x[0],0),b(x[1],1),r(x[2],2);
 if(kind==0)return energy({a,b,r},0,false,0)-F(t.b);
 if(kind==1)return energy({F(0),b,r},1,true,0)+F(t.j);
 if(kind==2)return energy({a,b,r},1,false,0)+F(t.j);
 if(kind==3){
    F beta=F(half)-angle(a)*ip;
    return energy({F(0),r,b},2,true,beta)-energy({F(0),r,r*sq(a)},2,true,beta)+F(t.Y);
 }
 if(kind<=5)return small(a,b,r,kind==5);
 if(kind==8){
    // The obtuse anchor. Pay for all its angular correction and cost together.
    F lamdiff=(root(r)-root(b))*t.u+(sq(r)-sq(b))*t.v;
    I extra=((root(t.U)-1)*t.u+(sq(t.U)-1)*t.v)*quarter;
    return regular(a,b,r,false)-F(t.T)+F(extra)-(F(quarter)-angle(a)*(2*ip))*lamdiff;
 }
 return regular(a,b,r,kind==7);
}
bool outside(const Box& x){
 auto [a,b,r]=x;
 if(kind==0)return a.a>b.b||b.a>r.b;
 if(kind==1)return b.a>r.b;
 if(kind==2)return b.a>r.b||r.a>a.b;
 if(kind==4||kind==6||kind==8)return b.a>r.b;
 I q=kind==5?sq(root(1+sq(a))-a):sq(a);
 return b.a>(r*q).b;
}
Z cuts,dead,rangeok,mvok,depth;
bool certify(const F& f,Box y){
 if(f.r.a>=0){rangeok++;return true;}
 I z(0);
 for(int j=0;j<3;j++){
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
 if(kind>=6&&x[0].b-x[0].a>S/32)w=0;
 if(w==-1){
    F f=expression(x);
    if(certify(f,x))return true;
    if((kind==4||kind==5)&&f.d[1].b<=0){
       // a<=r<=R. The derivative sign must hold up to r, not only up to this a box.
       Box ex=x;ex[1].b=max(x[1].b,x[2].b);
       if(expression(ex).d[1].b<=0&&((kind==4?t.T:t.W)-x[0]*rat(3,2)).a>=0){
           rangeok++;return true;
       }
    }
    double best=0;
    for(int i=0;i<3;i++){
      Z j=x[i].b-x[i].a;
      I d=f.d[i];
      double cost=double(j)*(0.001*S+double(d.b-d.a)+.01*max(abs(d.a),abs(d.b)));
      if(j>1&&cost>best){w=i;best=cost;}
    }
    if(lv>104||w<0||f.r.b<0){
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
 for(it=0;it<12;it++){
    t=table[it];
    I cost=8*t.b-10*t.j,extra=((root(t.U)-1)*t.u+(sq(t.U)-1)*t.v)*quarter;
    if((it>=4&&((cost-2*t.T-extra).a<0||(cost-3*t.T).a<0))||(it<4&&(cost-t.W-2*t.Y).a<0)||(t.b-t.j).a<0)throw runtime_error("row bounds");
    if(argc>=2&&it!=atoi(argv[1]))continue;
    I r(S,t.U.b),R(t.L.a,t.U.b);
    for(kind=0;kind<9;kind++){
      if(it<4 && (kind==4||kind==6||kind==8))continue;
      if(it>=4 && (kind==2||kind==3||kind==5||kind==7))continue;
      if(argc>=3&&kind!=atoi(argv[2]))continue;
      auto t0=chrono::steady_clock::now();
      cuts=dead=rangeok=mvok=depth=0;
      I y(0,rat(96,100).b),a(0,rat(44,1000).b);
      if(kind==7)y.a=rat(48,100).a;
      if(kind==8)y=I(rat(23,100).a,rat(415,1000).b);
      Box x{kind==0?r:(kind==1?I(0):(kind==2?R:(kind==3?I(rat(48,100).a,S):(kind<=5?a:y)))),r,kind<=2?r:R};
      bool ok=run(x);
      if(ok&&cuts+1!=dead+rangeok+mvok)throw runtime_error("count");
      all&=ok;
      cout<<(ok?"OK":"NO")<<" "<<it<<" "<<kind<<" "<<cuts<<" "<<dead<<" "<<rangeok<<" "<<mvok<<" "<<depth<<" "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
    }
 }
 return all?0:1;
}
