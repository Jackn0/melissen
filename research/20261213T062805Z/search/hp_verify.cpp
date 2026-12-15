#include "../edge/dyadic.hpp"
#include <iostream>
#include <fstream>
#include <vector>
using namespace std;
I highp(I x){return I(x.b,x.b);}
I lowp(I x){return I(x.a,x.a);}
I absval(I x){return I(0,max(x.b,-x.a));}
I hmin(I x,I y){return I(min(x.a,y.a),min(x.b,y.b));}
I hmax(I x,I y){return I(max(x.a,y.a),max(x.b,y.b));}
const I d=I(rat(1305686,1000000).a,rat(1305687,1000000).b);
const I a1=d*(d-1)*rat(1,2),a2=d*(d+1)*(d-1)*(2-d)*rat(1,8);
const I k2(rat(494,100).a,rat(495,100).b);
I ep(Z b){
 if(b< -26*S)return I(0,1);
 if(b>8*S)throw logic_error("expov");
 I x=I(b,b)*rat(1,64),v=1;
 for(int j=12;j>=1;j--)v=1+v*x*rat(1,j);
 v=v+I(-1,1);
 for(int i=0;i<6;i++)v=sq(v);
 return v;
}
I e(I x){return I(ep(x.a).a,ep(x.b).b);}
I elog(I x){
 I s=1-2/(x+1),q=sq(s);
 if(absval(s).b>=rat(2,5).a)throw logic_error("log radius");
 I t=0;
 for(int i=13;i>=0;i--)t=rat(1,2*i+1)+q*t;
 return 2*s*t+I(-2,2);
}
array<I,3> tr(Z p){
 I q=sq(I(p,p)*pi),s=1,t=0,c=1;
 for(int j=15;j>=1;j--){
    t=(s-q*t)*rat(1,2*j*(2*j+1));
    s=1-q*s*rat(1,2*j*(2*j+1));
    c=1-q*c*rat(1,(2*j-1)*2*j);
 }
 return {s+I(-1,1),t*sq(pi)+I(-1,1),c+I(-1,1)};
}
struct Mass{I h,total,a,b,c,d;};
vector<Mass> data1;
#include "hp_convert.hpp"
struct Res{I aa,bb,cc;};
Res calc(I u,I w,I y){
 auto l=tr(y.a),r=tr(y.b);
 I s1(r[0].a,l[0].b),t1(r[1].a,l[1].b),c1(r[2].a,l[2].b);
 s1=hmax(s1,0);s1=hmin(s1,1);
 I s2=s1*c1,t2=t1*c1+sq(s1)*sq(pi)*rat(1,2);
 I D=15;if(y.a>=S/8)D=hmin(D,(1+s1)/(2*sq(y)));
 I us=sq(u),uw=u*w,uy=sq(u*y),at[2]={hmax(1+4*uw+4*us,1)-uy,1-uy};
 I H[3]={};
 for(const auto &row:data1){
    I h=row.h,p=h*u;
    I q=hmax(1+p*(2*w+p),1-us);
    I rho=root(q);
    I dx=h*(2*w+p)/(1+rho);
    dx=hmax(dx,-u/(1+root(1-us)));dx=hmin(dx,2);
    I K=e(-pi*dx-d*elog(rho));
    I W=hmin(u/rho,rat(708,1000));
    I E=0;
    if(W.b>S/10){
      I X=highp(W);
      Z hi=ep((-pi/X).b).b;
      Z lo=W.a>S/10?ep((-pi/lowp(W)).a).a:0;
      E=I(lo,hi);
    }else E=I(0,1);
    I t=W/pi;
    auto ff=[](I z){I a=1+a1*z;return I((a-a2*sq(z)).a,a.b);};
    I A=K*ff(t);
    I B=K*E*k2*ff(t*rat(1,2));
    I T=K*14*sq(E)*row.total;
    auto add=[&](int i,I v1,I v2,I tail){
      I m1=A*v1,m2=B*v2;
      H[i]=H[i]+row.a*m1-row.b*m1+row.c*m2-row.d*m2-T*absval(tail);
    };
    add(2,1,c1,1);
    I pv=(d+1)*us;I ur=pi*W*1;
    I one=ur+sq(W)*(d+I(0,(a1*t).b));
    I two=2*ur+sq(W)*(d+I(0,(a1*t*rat(1,2)).b));
    I three=3*ur+sq(W)*(d+I(0,(a1*t*rat(1,3)).b));
    I V[2]={1+uw*(h+2)+2*us*h,1+uw*h};
    for(int i:{0,1}){
       I v=hmax(V[i],1-2*us);
       I v1=s1*(pv-v*one)+at[i]*t1;
       I v2=s2*(pv-v*two)+at[i]*t2;
       I tail=s1*hmax(pv,v*three)+D*at[i];
       add(i,v1,v2,tail);
    }
 }
 return {H[0],H[1],H[2]};
}
int boxes=0,skip=0,yes=0,dep=0;
void check(I u,I w,I y,int j){
 ++boxes;dep=max(dep,j);
 if(w.b< -u.b||(sq(u)*(4-sq(y))).a>S){++skip;return;}
 w=hmax(w,-highp(u));
 u=hmin(u,inv(root(4-sq(highp(y)))));
 Res R=calc(u,w,y);
 if(R.aa.a>0&&R.bb.a>0&&R.cc.a>0){yes++;return;}
 if(j>27){
   cerr<<"failed at "<<u.mid()<<" "<<w.mid()<<" "<<y.mid()<<" "<<R.aa.mid()<<" "<<R.bb.mid()<<" "<<R.cc.mid()<<" "<<R.aa.a*1./S<<" "<<R.bb.a*1./S<<" "<<R.cc.a*1./S<<endl;
   throw logic_error("failed");
 }
 auto width=[](I x){return x.b-x.a;};
 Z i=3*width(u),k=width(w),l=width(y);
 if(i>=k&&i>=l){
   Z m=(u.a+u.b)/2;check(I(u.a,m),w,y,j+1);check(I(m,u.b),w,y,j+1);
 }else if(k>=l){
   Z m=(w.a+w.b)/2;check(u,I(w.a,m),y,j+1);check(u,I(m,w.b),y,j+1);
 }else{
   Z m=(y.a+y.b)/2;check(u,w,I(y.a,m),j+1);check(u,w,I(m,y.b),j+1);
 }
}
int main(int argc,char**argv){
 if(argc<2)return 1;
 convert(argv[1],argc>2?atoi(argv[2]):128);
 check(I(0,rat(578,1000).b),I(-rat(578,1000).b,S),I(0,S),0);
 cout<<"boxes "<<boxes<<" skipped "<<skip<<" proved "<<yes<<" depth "<<dep<<endl;
}
