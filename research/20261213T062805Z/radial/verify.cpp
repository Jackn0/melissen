// Two corner inequalities. Run from this directory, use search's DG table.
#include "../edge/dyadic.hpp"
#include <fstream>
#include <iostream>
using namespace std;
const int n=48;
I p[n+1],d[n+1],w[n+1],o[n+1],g[n+1];
I hi(I a){return I(a.b,a.b);}
I lo(I a){return I(a.a,a.a);}
I pos(I a){return I(max<Z>(a.a,0),max<Z>(a.b,0));}
I mn(I a,I b){return I(min(a.a,b.a),min(a.b,b.b));}
I mx(I a,I b){return I(max(a.a,b.a),max(a.b,b.b));}
I expt(Z t){
   if(t<0)throw logic_error("exp");
   if(t>=26*S)return I(0,1);
   I x=I(t,t)*rat(1,64),v=1;
   for(int i=12;i>=1;i--)v=1-v*x*rat(1,i);
   v=v+I(-1,0);
   for(int i=0;i<6;i++)v=sq(v);
   return v;
}
I phi(I q){
   I x=q*pi;
   return (2*x-1)*I(expt(x.b).a,expt(x.a).b);
}
I h1=rat(229,1000),kl=rat(245,1000),m0=rat(85,100);
Z boxes[2]={},skip[2]={},leaves[2]={};int depth[2]={};
void run(int k,int j,I z,I u,int dep){
 boxes[k]++;depth[k]=max(depth[k],dep);
 if(k==1&&z.a>u.b){skip[k]++;return;}
 I v=z*n-j;
 v=I(max<Z>(v.a,0),min<Z>(v.b,S));
 I O=o[j]+v*(o[j+1]-o[j]);
 I G=g[j]+v*(g[j+1]-g[j]);
 I a=2*angle(u),H=1-sq(u),c=2*u/(1+sq(u));
 c=mn(c,1);
 I psi=c+2*u-6*a/pi;
 I T=2*u*kl+m0*(a-pi*rat(1,3))*H;
 I q;
 if(k==0){
    I A=3*(p[j+1]-p[j])-2*d[j]-d[j+1];
    I B=2*(p[j]-p[j+1])+d[j]+d[j+1];
    I P=p[j]+v*(d[j]+v*(A+v*B));
    I W=w[j]+v*(w[j+1]-w[j]);
    I L=P+6*z*W;
    I E=a/(2*pi);
    if(u.a>S/8){
      E=pos(mn(E,E+h1-2*phi(inv(lo(c)))-phi(2/lo(u))));
    }
    // tau-alpha >= 2u^3 / (1-u^2); keep tighter bound as well.
    I gap=mx(2*u*sq(u),2*u-a*H);
    q=lo(gap)/sq(hi(z))-H*(L*a-2*pi*z*W+pi*sq(z)*(O*psi+G*E))-pi*T;
 }else{
    I C=h1;
    if(c.a>S/8)C=mn(h1,rat(92,100)*(inv(c)-1));
    C=mx(C,rat(1,4)-a/(2*pi));
    I t=hi(z)*(1+sq(hi(u)))*rat(1,2); // z^2 / c <= z*(1+u^2)/2
    if(c.a>S/8)t=mn(t,sq(hi(z))/lo(c));
    I loss=t*(4-2*c)*(1-c)+sq(z)*pos(-psi);
    q=2*u*p[0]/pi-O*loss-G*sq(z)*C-H*o[0]-T;
 }
 if(q.a>=0){leaves[k]++;return;}
 if(dep>58){
   cerr<<"fail "<<k<<" "<<dep<<" "<<z.mid()<<" "<<u.mid()<<" "<<q.mid()<<endl;
   throw logic_error("unproved");
 }
 if(z.b-z.a>u.b-u.a){
   Z mid=(z.a+z.b)/2;
   run(k,j,I(z.a,mid),u,dep+1);run(k,j,I(mid,z.b),u,dep+1);
 }else{
   Z mid=(u.a+u.b)/2;
   run(k,j,z,I(u.a,mid),dep+1);run(k,j,z,I(mid,u.b),dep+1);
 }
}
int main(int argc,char**argv){
 ifstream f(argc>1?argv[1]:"../search/dg_5337_48_4.dat");
 for(auto a:{p,d,w,o,g})for(int j=0;j<=n;j++){
  Z v;if(!(f>>v))throw logic_error("input");
  a[j]=rat(v,1000000000);
 }
 Z rest;if(f>>rest)throw logic_error("extra");
 I h=phi(1)+phi(4)*rat(1001,1000);
 I slope=pi*((2*pi-3)*I(expt(pi.b).a,expt(pi.a).b)+4*(8*pi-3)*I(expt(pi.b*4).a,expt(pi.a*4).b)*rat(1001,1000));
 if(h.b>=h1.a||slope.b>=rat(46,100).a)throw logic_error("constants");
 for(int k:{0,1}){
   for(int j=0;j<n;j++){
     I z(rat(j,n).a,rat(j+1,n).b);
     run(k,j,z,I(0,S),0);
   }
   cout<<"proof "<<k<<" boxes "<<boxes[k]<<" skipped "<<skip[k]<<" proved "<<leaves[k]<<" depth "<<depth[k]<<endl;
 }
}
