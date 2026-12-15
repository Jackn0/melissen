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
I d,a1,a2,k2;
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
#include "hs_read.hpp"
struct C {
 I o1[2],o2[2],p1,p2,p3,a1[2],a2[2],a3[2];
};
C integrate(I u,I w){
 I us=sq(u),uw=u*w;
 C z{};
 for(int i:{0,1}){
   auto mid=[](I x){Z a=(x.a+x.b)/2;return I(a,a);};
   I v=i?I(1):1+2*uw;
   z.o1[i]=mid((d+1)*us-v*(pi*u+d*us));
   z.o2[i]=mid((d+1)*us-v*(2*pi*u+d*us));
 }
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
    I T=K*31*sq(E)*row.total;
    I X=A*row.a-A*row.b;
    I Y=B*row.c-B*row.d;
    z.p1=z.p1+X;z.p2=z.p2+Y;z.p3=z.p3+T;
    I pv=(d+1)*us;I ur=pi*W*1;
    auto em=[](I x){
       I num=a1*x;
       I low=hmax(0,num-2*a2*sq(x))/(1+num);
       I high=num/hmax(1,1+num-a2*sq(x));
       return I(low.a,high.b);
    };
    I one=ur+sq(W)*(d+em(t));
    I two=2*ur+sq(W)*(d+em(t*rat(1,2)));
    I three=3*ur+sq(W)*(d+I(0,(a1*t*rat(1,3)).b));
    I V[2]={1+uw*(h+2)+2*us*h,1+uw*h};
    for(int i:{0,1}){
       I v=hmax(V[i],1-2*us);
       I xm=A*(pv-v*one-z.o1[i]);z.a1[i]=z.a1[i]+row.a*xm-row.b*xm;
       I ym=B*(pv-v*two-z.o2[i]);z.a2[i]=z.a2[i]+row.c*ym-row.d*ym;
       z.a3[i]=z.a3[i]+T*hmax(pv,v*three);
    }
 }
 return z;
}
int boxes=0,skip=0,yes=0,dep=0,trig=0;
bool angles(I u,I w,I y,const C& z,int j){
 ++trig;
 if((sq(u)*(4-sq(y))).a>S)return true;
 auto l=tr(y.a),r=tr(y.b);
 I s1(r[0].a,l[0].b),t1(r[1].a,l[1].b),c1(r[2].a,l[2].b);
 s1=hmax(s1,0);s1=hmin(s1,1);
 I s2=s1*c1,t2=t1*c1+sq(s1)*sq(pi)*rat(1,2);
 I D=15;if(y.a>=S/8)D=hmin(D,(1+s1)/(2*sq(y)));
 I us=sq(u),uw=u*w,uy=sq(u*y),at[2]={hmax(1+4*uw+4*us,1)-uy,1-uy};
 I H=z.p1+z.p2*c1-z.p3;
 bool good=H.a>0;
 for(int i:{0,1}){
    I R=s1*z.a1[i]+s2*z.a2[i]+(at[i]*t1+s1*z.o1[i])*z.p1+(at[i]*t2+s2*z.o2[i])*z.p2-s1*z.a3[i]-D*at[i]*z.p3;
    good=good&&R.a>0;
 }
 if(good)return true;
 if(j>9)return false;
 Z m=(y.a+y.b)/2;
 return angles(u,w,I(y.a,m),z,j+1)&&angles(u,w,I(m,y.b),z,j+1);
}
void check(I u,I w,int j){
 ++boxes;dep=max(dep,j);
 if(w.b< -u.b){++skip;return;}
 w=hmax(w,-highp(u));
 u=hmin(u,inv(root(I(3))));
 C z=integrate(u,w);
 if(angles(u,w,I(0,S),z,0)){++yes;return;}
 if(j>24){
   cerr<<"failed at "<<u.mid()<<" "<<w.mid()<<endl;
   throw logic_error("failed");
 }
 if(3*(u.b-u.a)>=w.b-w.a){
    Z m=(u.a+u.b)/2;check(I(u.a,m),w,j+1);check(I(m,u.b),w,j+1);
 }else{
    Z m=(w.a+w.b)/2;check(u,I(w.a,m),j+1);check(u,I(m,w.b),j+1);
 }
}
int main(int argc,char**argv){
 if(argc<4)return 1;
 d=I(pr(atoll(argv[2])).a,pr(atoll(argv[3])).b);
 if(d.a<pr(1300000000000LL).a||d.b>2*S)throw logic_error("exponent");
 a1=d*(d-1)*rat(1,2);a2=d*(d+1)*(d-1)*(2-d)*rat(1,8);
 k2=e((d+1)*elog(I(2)));
 convert(argv[1],argc>4?atoi(argv[4]):128);
 check(I(0,rat(578,1000).b),I(-rat(578,1000).b,S),0);
 cout<<"boxes "<<boxes<<" skipped "<<skip<<" proved "<<yes<<" trig "<<trig<<" depth "<<dep<<endl;
}
