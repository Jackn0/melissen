// Local inequality on closed (z,r,s) cube. Coefficients in 10^-9.
#include "../edge/dyadic.hpp"
#include <cstdio>
#include <iostream>
#include <fstream>
using namespace std;
using F=J<3>;
using Box=array<I,3>;
const F one(1),two(2),zero(0);
I h[201],d[201],t[201],o[201],g[201];
int n;
I hull(I a,I b){return I(min(a.a,b.a),max(a.b,b.b));}
#include "dc_table.hpp"
void readTable(const char* file){
 ifstream f(file);
 for(auto a:{h,d,t,o,g}){
   for(int i=0;i<=n;i++){
     Z v;if(!(f>>v))throw logic_error("missing coeff");
     a[i]=rat(v,1000000000);
   }
 }
 Z r;if(f>>r)throw logic_error("extra");
}
array<F,4> coeff(F x){
 F H,V,O,Rg;
 I R=x.r*n;
 int low=min(n-1,int(R.a/S)),high=min(n-1,int(R.b/S));
 if(R.a<0||R.b>n*S)throw logic_error("coefficient arg exceeds domain");
 for(int i=low;i<=high;i++){
   F f=x*n-F(i);
   f.r=I(max(Z(0),f.r.a),min(S,f.r.b));
   I A=3*(h[i+1]-h[i])-2*d[i]-d[i+1];
   I B=2*(h[i]-h[i+1])+d[i]+d[i+1];
   F p=F(h[i])+f*(F(d[i])+f*(F(A)+f*B)),v=F(t[i])+f*(t[i+1]-t[i]);
   F y=F(o[i])+f*(o[i+1]-o[i]);
   F ga=F(g[i])+f*(g[i+1]-g[i]);
   if(i==low){H=p;V=v;O=y;Rg=ga;}
   else{
      Rg.r=hull(Rg.r,ga.r);O.r=hull(O.r,y.r);
      H.r=hull(H.r,p.r);V.r=hull(V.r,v.r);
      for(int j=0;j<3;j++){
       Rg.d[j]=hull(Rg.d[j],ga.d[j]);O.d[j]=hull(O.d[j],y.d[j]);
       H.d[j]=hull(H.d[j],p.d[j]);V.d[j]=hull(V.d[j],v.d[j]);
      }
   }
 }
 return {H+x*V*6,V,O,Rg};
}
// B(t)=int_0^1 x^2/(1+t^2 x^2) dx, C(t)=int_0^1 x^4/(1+t^2 x^2)^2 dx
pair<I,I> pointBC(Z a){
 if(a<0||a>S+20)throw logic_error("bad B arg");
 I x(a,a),q=sq(x);
 if(a>S/4){
  I B=(x-angle(x))/(q*x);
  I C=(3*B-inv(1+q))/(2*q);
  return {B,C};
 }
 I B(0),C(0);
 for(int j=12;j>=0;j--){
   B=rat(1,2*j+3)-B*q;
   C=rat(j+1,2*j+5)-C*q;
 }
 // alternating, next term <2^-52 for both.
 return {B+I(-1,0),C+I(-1,0)};
}
F coeffB(F x){
 auto [b0,c0]=pointBC(x.r.a);
 auto [b1,c1]=pointBC(x.r.b);
 F ans(I(b1.a,b0.b));I k=-2*x.r*I(c1.a,c0.b);
 for(int i=0;i<3;i++)ans.d[i]=x.d[i]*k;
 return ans;
}
F bump(F x){
 if(x.r.a>=S)return x*rat(1,2);
 if(x.r.b<=S)return x*rat(1,5)+F(rat(3,10));
 F y;
 y.r=I((I(x.r.a,x.r.a)*rat(1,5)+rat(3,10)).a,(I(x.r.b,x.r.b)*rat(1,2)).b);
 I slope(rat(1,5).a,rat(1,2).b);
 for(int i=0;i<3;i++)y.d[i]=x.d[i]*slope;
 return y;
}
F formula(Box b){
 F z(b[0],0),r(b[1],1),s(b[2],2);
 F U=root(one+sq(s)*(one+sq(r)));
 F p=r*U,q=r/U,v=q*sq(s);
 auto [A,V,X,D1]=coeff(z);
 auto [B,W,Y,D2]=coeff(z*r);
 auto [C,T,Z,D3]=coeff(z*r*s);
 F phi=F(pi*rat(1,2))-angle(p);
 F P=p*phi;
 F G=coeffB(q),L=coeffB(v);
 F gap=one-P+(G+sq(s)*L)/sq(U);
 F S=A*P+B*(one-sq(q)*G)+C*(one-sq(v)*L);
 F ab=sq(r)*U/(one+sq(r)),ac=sq(r)*U/(one+sq(r)*sq(s)),bc=U/(one+sq(s));
 F norm=r*(inv(pi)*6);
 F R=(r*3-norm*phi-ab-ac)*X+(r*3-norm*angle(q)-ab-bc)*Y+(r*3-norm*angle(v)-ac-bc)*Z;
 F rs=r*s;
 F G1=bump(hf.eval(r)+hf.eval(rs));
 F G2=hf.eval(s)*rat(1,2);
 F Rg=(phi*(inv(pi)*2)-G1)*D1+(angle(q)*(inv(pi)*2)-G2)*D2+angle(v)*(inv(pi)*2)*D3;
 return gap-sq(z)*S-sq(sq(z))*r*U*Rg*pi+sq(z)*z*U*(r*V*2+W-z*R)*pi;
}
Z cells=0,leaves=0,best=S;
int depth=0;
void verify(Box b,int level){
 cells++;depth=max(level,depth);
 F f=formula(b);
 I v(0);Box a=b;
 double top=-1;int k=0;
 for(int j=0;j<3;j++){
  I y=b[j],dy=f.d[j];
  Z t=dy.a>=0?y.a:dy.b<=0?y.b:(y.a+y.b)/2;
  a[j]=I(t,t);
  v=v+dy*(y-a[j]);
  double w=(y.b-y.a)*(.002+double(dy.b-dy.a)/S);
  if(w>top){top=w;k=j;}
 }
 if(f.r.a>=0|| (v+formula(a).r).a>=0){
  leaves++;return;
 }
 I t=b[k];
 if(level>78||t.b-t.a<2||f.r.b<0){
    cerr<<"failed "<<cells<<" level "<<level<<" "<<f.r.mid()<<" ";
    for(auto r:b)cerr<<r.mid()<<" ";
    cerr<<endl;
    throw logic_error("unproved");
 }
 Z m=(t.a+t.b)/2;
 b[k].b=m;verify(b,level+1);
 b[k]=I(m,t.b);verify(b,level+1);
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 n=atoi(argv[1]);
 if(n<=0||n>200)return 2;
 readTable(argv[2]);hf.init();
 I unit(0,S);
 verify({unit,unit,unit},0);
 cout<<"ok "<<n<<" "<<cells<<" "<<leaves<<" "<<depth<<endl;
}

