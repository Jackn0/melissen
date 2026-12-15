// Finite part of the mixed derivative comparison. All interval endpoints dyadic.
#include "ab.hpp"
#include <vector>
#include <fstream>
#include <iostream>
#include <string>
using namespace std;
static void demand(bool ok,const char *s){if(!ok)throw runtime_error(s);}
I ext(I a,I b){return I(min(a.a,b.a),max(a.b,b.b));}
I cap(I a,I b){return I(max(a.a,b.a),min(a.b,b.b));}
I pos(I a){return I(max(Z(0),a.a),max(Z(0),a.b));}
I amp(I a){return I(0,max(abs(a.a),abs(a.b)));}
I up(I a){return I(a.b,a.b);}
I divi(I x,int j){demand(j>0,"divi");return I(x.a/j-(x.a%j<0),x.b/j+(x.b%j>0));}
I D,h,o,alpha;
I expt(Z a){
 if(a< -30*S)return I(0,1);
 demand(a<6*S,"exp overflow");
 I y=divi(I(a,a),64),t=1;
 for(int i=14;i>=1;i--)t=1+divi(y*t,i);
 t=t+I(-1,1);
 for(int i=0;i<6;i++)t=sq(t);
 return pos(t);
}
I ex(I x){return I(expt(x.a).a,expt(x.b).b);}
I lg1(I x){
 I y=(x-1)/(x+1);demand(amp(y).b<=rat(34,100).b,"log small");
 I z=sq(y),u=0;
 for(int j=15;j>=0;j--)u=rat(1,2*j+1)+z*u;
 return 2*y*u+I(-1,1);
}
const I ln2=lg1(2);
I lg(I x){
 int n=0;
 demand(x.a>0,"log");
 while(x.a<S){x=x*2;--n;}
 while(x.a>=2*S){x=divi(x,2);++n;}
 return lg1(x)+n*ln2;
}
I C0;
I localgamma(I h){
 // h Gamma(h), by unimodality of t^h exp(-t).
 I v=0,prev=0;
 int n=65536;
 for(int i=1;i<=n;i++){
    I t=rat(i,2048);
    I f=ex(h*lg(t)-t);
    I bound=ext(f,prev);
    if((t-h).b>=0&&(t-rat(1,2048)-h).a<=0)bound=ext(bound,1);
    v=v+bound;prev=f;
 }
 v=divi(v,2048)+I(0,128);
 I c=4*root(divi(pi,2))*h*ex(-h*ln2)/v;
 return c;
}
void checkgamma(){
 constexpr int n=6;
 for(int i=0;i<n;i++){
    I c=localgamma(I(h.a+(h.b-h.a)*i/n,h.a+(h.b-h.a)*(i+1)/n));
    C0=i?ext(C0,c):c;
 }
 cout<<"constant x1e9 ["<<low(W(C0.a)*1000000000)<<","<<high(W(C0.b)*1000000000)<<"]"<<endl;
}
I bess(I nu,I iw){
 I s=1,term=1;
 for(int j=1;j<=5;j++){
   term=divi(term*(4*sq(nu)-(2*j-1)*(2*j-1))*iw,8*j);
   if(j==5)return ext(s,s+term);
   s=s+term;
 }
 throw logic_error("Bessel");
}
struct Krow {I k; I w[3],m[3];};
#ifndef GRAN
#define GRAN 1024
#endif
vector<Krow> kb;
void tables(){
 for(int j=2*GRAN;j<=66*GRAN;j++){
   I q=rat(j,GRAN);
   Krow a; a.k=ex(-h*(lg(q)-2*ln2));
   for(int m=1;m<=3;m++){
     I w=m*pi*root(q);
     I c=a.k*C0*ex(o*lg(w)-w);
     a.w[m-1]=c*bess(h,inv(w));
     a.m[m-1]=c*bess(h.a>=S?h-1:(h.b<=S?1-h:amp(h-1)),inv(w));
   }
   kb.push_back(a);
 }
}
#include "param.hpp"
struct Coefs{
  I main,a[2],b[2],g[2],k[2],ta,tb,tk;
};
Coefs coeff(I p,I L,const vector<Row>& use){ // p=-x, L=(1+x)^2+z^2
 Coefs out;
 I r2=L+2*p-1;
 for(auto &row:use){
    I x=row.xi;
    I q=cap(L+2*p*(1+x)+sq(x)-1,I(2*S,65*S));
    int ia=int(q.a*GRAN/S)-2*GRAN, ib=int((q.b*GRAN+S-1)/S)-2*GRAN;
    auto &l=kb.at(ia),&r=kb.at(ib);
    I k=ext(l.k,r.k),iq=inv(q);
    I j=(-p-x)*iq;
    I ra=(1-x)*j,rb=-(1+x)*j,rx=-2*x*j,ry=-(1-sq(x))*sq(j);
    I gt=(1-sq(x))*iq, rt=1-rx+ry;
    I A=o*(o-1)-2*h*o*rx+2*h*gt+4*h*(h+1)*ry;
    out.main=out.main+k*row.mass*A;
    // A + (w/2 W_-) term + w^2 W term
    I J=-4-2*o*rx+2*gt+4*(h+1)*ry;
    I va=L+4*p,vb=L;
    I ss=ra*vb+rb*va;
    I b0=o*(va+vb)-2*h*ss-4*r2;
    I b1=2-2*o+2*h*rx;
    I g0=va+vb-ss,g1=rx-2;
    I u=pi*root(q);
    for(int m=1;m<=2;m++){
       I w=m*u;
       I wt=ext(l.w[m-1],r.w[m-1]);
       I mt=ext(l.m[m-1],r.m[m-1])*w;
       int i=m-1;
       out.a[i]=out.a[i]+row.weight(i,wt*(A+rt*sq(w))+divi(mt*J,2));
       out.b[i]=out.b[i]+row.weight(i,wt*b0+mt*g0);
       out.g[i]=out.g[i]+row.weight(i,wt*b1+mt*g1);
       out.k[i]=out.k[i]+row.weight(i,wt);
    }
    I w=3*u;
    I wt=up(l.w[2])*row.mass,mt=up(l.m[2])*row.mass*w;
    I v(0,S);
    out.ta=out.ta+wt*(amp(A)+amp(rt)*sq(w))+divi(mt*amp(J),2);
    out.tb=out.tb+wt*amp(b0+b1*v)+mt*amp(g0+g1*v);
    out.tk=out.tk+wt;
 }
 I integral=0;
 constexpr int parts=256;
 for(int k=0;k<parts;k++){
    I x=I(-S+k*(2*S/parts),-S+(k+1)*(2*S/parts));
    I q=cap(L+2*p*(1+x)+sq(x)-1,I(2*S,65*S));
    int ia=int(q.a*GRAN/S)-2*GRAN, ib=int((q.b*GRAN+S-1)/S)-2*GRAN;
    integral=integral+ext(kb.at(ia).k,kb.at(ib).k);
 }
 I vals=0;
 for(I q:{L,L+4*p}){
    q=cap(q,I(2*S,65*S));
    int ia=int(q.a*GRAN/S)-2*GRAN, ib=int((q.b*GRAN+S-1)/S)-2*GRAN;
    vals=vals+ext(kb.at(ia).k,kb.at(ib).k);
 }
 out.main=out.main+2*alpha*((3-D)*divi(integral,parts/2)-2*vals);
 return out;
}


Tr trig(I V){
 I Q=sq(pi)*V, C=1, f=1, g=rat(1,3);
 for(int j=15;j>=1;j--){
   C=1-divi(C*Q,(2*j)*(2*j-1));
   f=1-divi(f*Q,(2*j)*(2*j+1));
   g=rat(1,3)-divi(g*Q,(2*j)*(2*j+3));
 }
 I small(-2,2);
 return {C+small,-divi(sq(pi)*(f+small),2),divi(sq(sq(pi))*(g+small),4)};
}
long long vboxes=0;
bool verifyV(const Coefs &a,I p,I L,I V,int maxdepth){
 ++vboxes;
 Tr l=trig(I(V.a,V.a)),r=trig(I(V.b,V.b));
 I c=ext(l.c,r.c),f=ext(l.p,r.p),g=ext(l.s,r.s);
 I t=a.main + c*a.a[0]+(2*sq(c)-1)*a.a[1];
 t=t+f*(a.b[0]+V*a.g[0])+4*c*f*(a.b[1]+V*a.g[1]);
 I j=(L-V)*(L+4*p-V);
 t=t+j*(g*a.k[0]+4*(c*g+sq(f))*a.k[1]);
 I b=45,d2=660;
 if(V.a>S/8){
   I iv=inv(V),s=root(iv);
   b=divi(3*pi*s,2);d2=divi(iv*(9*sq(pi)+3*pi*s),4);
 }
 t=t+rat(11,10)*(a.ta+b*a.tb+j*(d2*a.tk));
 if(t.b<0)return true;
 if(maxdepth<=0||V.b<=V.a+2)return false;
 Z m=(V.a+V.b)/2;
 return verifyV(a,p,L,I(V.a,m),maxdepth-1)&&verifyV(a,p,L,I(m,V.b),maxdepth-1);
}
long long tried=0, skipped=0,okay=0;
int maxdep=0;
vector<Row> small;
void group(){
  for(int i=0;i<2;i++){
    size_t n=(rows.size()+127)/128;
    for(size_t j=i;j<rows.size();j+=2*n){
       Row a=rows[j];
       for(size_t k=j+2;k<min(rows.size(),j+2*n);k+=2){
          auto &b=rows[k];a.xi=ext(a.xi,b.xi);a.mass=a.mass+b.mass;
          for(int g=0;g<2;g++){a.plus[g]=a.plus[g]+b.plus[g];a.minus[g]=a.minus[g]+b.minus[g];}
       }
       small.push_back(a);
    }
  }
}
void check(I p,I L,int dep){
 ++tried;
 auto need=sq(p-1);
 if(need.a>L.b||(L+2*p-1).a>36*S){++skipped;return;}
 L=I(max(need.a,L.a),min(L.b,(37-2*p).b));
 p=cap(p,1+I(-root(L).b,root(L).b));
 Coefs a=coeff(p,L,dep<17?small:rows);
 I top=a.main-a.a[0]+a.a[1]+rat(11,10)*a.ta;
 if(top.b<0&&verifyV(a,p,L,I(max(Z(0),4*S-L.b),S),min(12,dep/2+1))){
   ++okay;maxdep=max(maxdep,dep);return;
 }
 if(dep>=30){
   cerr<<"UNRESOLVED "<<p.mid()<<" "<<L.mid()<<" main "<<a.main.mid()<<" +- "<<(a.main.b-a.main.a)*.5/S<<" top upper "<<top.b*1./S<<endl;
   throw logic_error("depth");
 }
 if(2*(p.b-p.a)>L.b-L.a){
    Z m=(p.a+p.b)/2;check(I(p.a,m),L,dep+1);check(I(m,p.b),L,dep+1);
 }else{
    Z m=(L.a+L.b)/2;check(p,I(L.a,m),dep+1);check(p,I(m,L.b),dep+1);
 }
}
#include "farparam.hpp"
int main(int argc,char**argv)try {
 demand(argc==3,"input");
 load(argv[1],argv[2]);
 group();checkgamma();far(I(0,rat(1,6).b),I(0,S),0);cout<<"FAR passed boxes "<<farbox<<endl;tables();
 check(I(0,6*S),I(3*S,37*S),0);
 cout<<"PASS ab boxes "<<tried<<" skipped "<<skipped<<" proved "<<okay<<" depth "<<maxdep<<" trigonometric nodes "<<vboxes<<endl;
} catch(const exception& e){cerr<<e.what()<<endl;return 2;}
