// Directed dyadic proof for the critical primitive Gaussian bound.
// No decimal floating point decision. Radical estimates checked exactly.
#include "../../edge/dyadic.hpp"
#include <iostream>
#include <cassert>
#include <string>
#include <cstdlib>
using namespace std;
using Box=array<I,3>;
I lo(I x){return I(x.a,x.a);}
I hi(I x){return I(x.b,x.b);}
I span(I x,I y){return I(x.a,y.b);}
I expt(Z t){
   if(t<0)throw runtime_error("negative exponent");
   if(t>=26*S)return I(0,1);
   I x=I(t,t)*rat(1,64),v=1;
   for(int i=12;i>=1;i--)v=1-v*x*rat(1,i);
   v=v+I(-1,0);
   for(int i=0;i<6;i++)v=sq(v);
   return v;
}
I negexp(I x){return span(expt(x.b),expt(x.a));}
I expover(Z t){
   if(t<0)throw runtime_error("negative exponent divided difference");
   if(t>=S/2)return (1-expt(t))/I(t,t);
   I x=I(t,t),v=1; // (1-exp(-t))/t
   for(int i=13;i>=1;i--)v=1-v*x*rat(1,i+1);
   return v+I(0,1);
}
I E(I x){return span(expover(x.b),expover(x.a));}
I phi(I x){return (2*pi*x-1)*negexp(pi*x);}
I Bup(I d){I l=lo(d);return (1+l*rat(100,69))*negexp(pi*l);}
constexpr int K=8;
const I cut[]={0,rat(40,100),rat(54,100),rat(94,100),rat(14,10),
                  rat(18,10),rat(22,10),rat(25,10),rat(29,10)};
const I M=rat(5,8),c0=rat(225,1000),Dmax=rat(19,10);
void check(bool b,const char* what){if(!b)throw runtime_error(what);}
void constants(){
   check((Bup(cut[1])+rat(136,100)*cut[1]).b<S,"near loss");
   I v=2*Bup(rat(216,100));
   for(int i=1;i<=K;i++)v=v+Bup(cut[i]);
   check(v.b<S,"rank sum");
   I q=rat(85,100);
   check((rat(1235,1000)*16*negexp(3*pi*q)*rat(1001,1000)).b<rat(1,100).a,"divided difference factor");
   check((rat(1235,1000)*4*negexp(3*pi)*rat(1001,1000)).b<rat(1,1000).a,"h factor");
   check(negexp(rat(68,10)*pi).b<rat(6,10000000000LL).a,"charge tail");
   // Counting directions from the fourth rank on.
   I e=negexp(I(1));
   I tail=negexp(I(10))*(I(19)/(1-e)+2*e/sq(1-e));
   for(int k:{1701,2000,2300,2610,2920})tail=tail+phi(rat(k,1000));
   auto ranks=[&](I x,I y){
       I h=(phi(lo(x))+2*phi(lo(y))+phi(y.a>rat(1414,1000).a?lo(y):rat(1414,1000))+tail)*rat(1001,1000);
       check(h.b<S/2,"threshold exclusion");
   };
   ranks(I(1),rat(16,10));
   for(int i=100;i<160;i++){
      I x=rat(i,100), y=Dmax/rat(i+1,100);
      ranks(x,y.a>=x.a?y:x);
   }
   cout<<"PASS constants"<<endl;
}
bool ranked(I a,I b,I l,I r,I c=I(0),I x=I(1),I y=I(1)){
    for(int k=2;k<=K;k++){
        I t=cut[k];
        I u=t/(lo(l)+root(sq(lo(l))+lo(a)*t));
        I v=t/(lo(r)+root(sq(lo(r))+lo(b)*t));
        // If the relaxed optimum in the other coordinate lies above 1,
        // use the support of the whole ellipse instead of the axis endpoint.
        if((r+c*u).a<0)u=root((l+r+t)*y)-1;
        if((l+c*v).a<0)v=root((l+r+t)*x)-1;
        I points=1+u+v+(k==2?1:2)*u*v;
        if(points.b>=k*S)return false;
    }
    return true;
}
bool charges(I a,I b,I l,I r){
    // Charge per u=(s-1), for s>=1 and old root height at most .4 above corner.
    I U=cut[1]/(lo(r)+root(sq(lo(r))+lo(b)*cut[1]));
    if(U.b>rat(52,100).a)return false;
    for(int j=0;j<32;j++){
        I u=hi(U)*span(rat(j,32),rat(j+1,32));
        I alpha=(1-u)/(1+u);
        I loss=rat(68,100)*(2*r+b*u);
        I total=rat(1,10000);
        for(int m=1;m<=3;m++){
          for(int n=1;n<=3;n++){
            I A=m-1+n*alpha,V=n-1;
            // d1=Q(m+alpha*n,n)-Q(1,1). q0 terms computed from l and r.
            // Use a A^2 + b V^2 + 2 c A V, c=l-a=r-b.
            I c(max((l-a).a,(r-b).a),min((l-a).b,(r-b).b));
            I d=2*l*A+2*r*V+a*sq(A)+b*sq(V)+2*c*A*V;
            // Q >= (5/8)*max(input)^2. When needed, use a weaker lower bound.
            if(d.a<=0)return false;
            // diff=(Q(m+n,n)-Q(m+alpha*n,n))/u
            I diff=2*n*(a*(2*m+n*(alpha-1))+2*l*n)/(1+u);
            if(diff.a<=0)return false;
            I w=rat(101,100)*Bup(d)*pi*diff*E(pi*u*diff);
            total=total+w;
            if(total.b>=loss.a)return false;
          }
        }
    }
    return true;
}
bool cone(Box B,int phase){
    I x=B[0],y=B[1],t=B[2];
    if(x.a>y.b)return true;
    I p=x*y;
    I D=p-sq(t);
    if(p.a>Dmax.b||D.b<S)return true;
    D=I(max(D.a,S),min(D.b,Dmax.b-sq(t).a));
    I a=x/D,b=y/D,l=(x-t)/D,r=(y-t)/D;
    if(l.a<=0||r.a<=0)return false;
    if(phase==1)return ranked(a,b,l,r,-t/D,x,y);
    // Near root: the minimizing other coordinate is still 1.
    I u=cut[1]/(lo(l)+root(sq(lo(l))+lo(a)*cut[1]));
    I v=cut[1]/(lo(r)+root(sq(lo(r))+lo(b)*cut[1]));
    if((r-(t/D)*u).a<0||(l-(t/D)*v).a<0)return false;
    return charges(a,b,l,r)&&charges(b,a,r,l);
}
I pd(I x){return (2*pi*x-3)*negexp(pi*x);}
bool deriv(Box B){
    I x=B[0],y=B[1],t=B[2];
    if(x.a>y.b)return true;
    I p=x*y,D=p-sq(t);
    if(p.a>Dmax.b||D.b<S)return true;
    D=I(max(D.a,S),min(D.b,Dmax.b-sq(t).a));
    I minus=(x+y-2*t)/D,plus=(x+y+2*t)/D;
    if(minus.a<rat(85,100).b)return false;
    I val=negexp(pi*minus)*(4*pi/D)*((2*pi*minus-3)*E(4*pi*t/D)-2*negexp(4*pi*t/D));
    val=val-minus*pd(minus)-plus*pd(plus);
    if(val.a<=0)return false;
    for(int m=1;m<=3;m++)for(int n=1;n<=3;n++)if(m*n!=1){
        I q=(x*(m*m)+y*(n*n)-2*m*n*t)/D;
        I Q=(x*(m*m)+y*(n*n)+2*m*n*t)/D;
        q=I(max(q.a,(M*(max(m,n)*max(m,n))).a),q.b);
        // q p(q) decreasing after q>=2.5.
        val=val-lo(q)*pd(lo(q))-lo(Q)*pd(lo(Q));
    }
    return val.a>rat(1,10000).b;
}
struct Count {long long pass=0,split=0;int depth=0;};
void solve(Box B,int dep,int phase,Count& c){
    if(phase==3?deriv(B):cone(B,phase)){
        c.pass++;c.depth=max(c.depth,dep);return;
    }
    int j=0;
    for(int i=1;i<3;i++)if(B[i].b-B[i].a>B[j].b-B[j].a)j=i;
    if(dep>=50||B[j].b-B[j].a<2){
        for(auto x:B)cerr<<x.a<<"-"<<x.b<<" ("<<x.mid()<<") ";
        cerr<<" failed at "<<dep<<endl;
        throw runtime_error("unresolved");
    }
    Box C=B;
    C[j].b=B[j].a=(B[j].a+B[j].b)/2;
    c.split++;
    solve(B,dep+1,phase,c);solve(C,dep+1,phase,c);
}
int main(int argc,char**argv){
    constants();
    check(ranked(M,M,M,M)&&charges(M,M,M,M),"acute");
    for(int phase=1;phase<=3;phase++){
       if(argc>1&&atoi(argv[1])!=phase)continue;
       I v=span(phase==3?I(1):M,rat(16,10));
       Count c;
       solve({v,v,span(I(0),rat(95,100))},0,phase,c);
       cout<<"PASS phase "<<phase<<" leaves "<<c.pass<<" splits "<<c.split<<" depth "<<c.depth<<endl;
    }
    return 0;
}
