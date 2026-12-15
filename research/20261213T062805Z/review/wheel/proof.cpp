// Integer interval certificate for the six-disk exchange. See WHEEL.md.
#include "../../edge/dyadic.hpp"
#include <cstdlib>
#include <utility>
#include <csignal>
#include <unistd.h>
I half=rat(1,2),base=rat(5,4),du,dv;
I mid(I x){auto c=(x.a+x.b)/2;return I(c,c);}
I diff(I x){return x-mid(x);}
I meet(I x,I y){return I(std::max(x.a,y.a),std::min(x.b,y.b));}
I imin(I x,I y){return I(std::min(x.a,y.a),std::min(x.b,y.b));}
I hull(I x,I y){return I(std::min(x.a,y.a),std::max(x.b,y.b));}
struct D {
    I m,r,x,y;
    D(){}
    D(int i):m(i),r(i){}
    D(I i):m(i),r(i){}
    D(I M,I R,I X,I Y):m(M),r(meet(R,M+du*X+dv*Y)),x(X),y(Y){}
};
D operator+(D a,D b){return {a.m+b.m,a.r+b.r,a.x+b.x,a.y+b.y};}
D operator-(D a,D b){return {a.m-b.m,a.r-b.r,a.x-b.x,a.y-b.y};}
D operator-(D a){return {-a.m,-a.r,-a.x,-a.y};}
D operator*(D a,D b){return {a.m*b.m,a.r*b.r,a.x*b.r+b.x*a.r,a.y*b.r+b.y*a.r};}
D operator/(D a,D b){
    I h=inv(b.r),z=a.r*h;
    return {a.m/b.m,z,(a.x-z*b.x)*h,(a.y-z*b.y)*h};
}
D sq(D a){return {sq(a.m),sq(a.r),2*a.r*a.x,2*a.r*a.y};}
D root(D a){
    I h=root(a.r),z=inv(2*h);
    return {root(a.m),h,z*a.x,z*a.y};
}
D minimum(D a,D b){
    if(a.r.b<b.r.a)return a;
    if(b.r.b<a.r.a)return b;
    return {imin(a.m,b.m),imin(a.r,b.r),hull(a.x,b.x),hull(a.y,b.y)};
}
struct Circle {D k,x,y,s;};
Circle operator+(Circle a,Circle b){return {a.k+b.k,a.x+b.x,a.y+b.y,a.s+b.s};}
Circle operator-(Circle a,Circle b){return {a.k-b.k,a.x-b.x,a.y-b.y,a.s-b.s};}
Circle operator*(D a,Circle b){return {a*b.k,a*b.x,a*b.y,a*b.s};}
Circle finite(D k,D x,D y){return {k,x,y,(sq(x)+sq(y)-1)/k};}
Circle bottom(D b,D p){
   D k=sq(b);
   return {k,k*p,1-base*k,k*(sq(p)+sq(base))-2*base};
}
Circle side(D a,D b,D p,D t){
   D k=(sq(a)+sq(b))*sq(t)-2*a*b*t;
   return finite(k,p*k+2*t*(t*b/a-1),2*sq(t)-1-base*k);
}
Circle wall(D t,D L,int sign){
   D k=sq(t);
   return finite(k,sign*(2*t-L*k),2*k-1-base*k);
}
using U=unsigned long long;
U anglecount=0,discard=0,inner=0,outer=0,tried=0,fails=0;
int maxD=0,maxP=0;
struct Shape{
   Circle O={0,0,-1,2*base},A[5],E[5],C,B[5];
   // p=L+j, q=5/4+h
   I val(const Circle&a,I j,I h,I s){return a.k.r*s - 2*(a.x.r*j+a.y.r*h)+a.s.r;}
   bool pole(I j,I h,int depth){
      ++tried;
      I s=sq(j)+sq(h),Oq=2*(h+base);
      I f[12];
      for(int i=0;i<5;i++){
         auto admissible=[&](I v){return v.b>=0&&v.a<=Oq.b;};
         if(!admissible(val(E[i],j,h,s))||!admissible(f[i]=val(A[i],j,h,s))){
             ++discard;
             return true;
         }
      }
      f[5]=Oq;
      f[6]=val(C,j,h,s);
      for(int i=0;i<5;i++)f[i+7]=val(B[i],j,h,s);
      bool good=true;
      for(auto v:f)if(v.a<S/8)good=false;
      I jm=mid(j),hm=mid(h),sm=sq(jm)+sq(hm);
      I lo(0),lx(0),ly(0),lj(0),lh(0);
      if(good){
         for(int i=0;i<12;i++){
            const Circle&a=i<5?A[i]:(i==5?O:(i==6?C:B[i-7]));
            I m=a.k.m*sm - 2*(a.x.m*jm+a.y.m*hm)+a.s.m;
            I v=val(a,jm,hm,sm);
            if(m.a<S/8||v.a<S/8){good=false;break;}
            int sig=i<6?-1:1;
            lo=lo+sig*inv(sq(m));
            I weight=(-2*sig)*inv(sq(v)*v);
            lx=lx+weight*(a.k.x*sm-2*(a.x.x*jm+a.y.x*hm)+a.s.x);
            ly=ly+weight*(a.k.y*sm-2*(a.x.y*jm+a.y.y*hm)+a.s.y);
            weight=(-4*sig)*inv(sq(f[i])*f[i]);
            lj=lj+weight*(a.k.r*j-a.x.r);
            lh=lh+weight*(a.k.r*h-a.y.r);
         }
      }
      if(good){
         I low=lo+lx*du+ly*dv;
         if((low+lj*diff(j)+lh*diff(h)).a>0){
             ++inner;
             maxP=std::max(maxP,depth);
             return true;
         }
         if(low.a<=0&&depth>=16)return false;
      }
      if(depth>=27)return false;
      if((j.b-j.a)>(h.b-h.a))return pole({j.a,jm.b},h,depth+1)&&pole({jm.a,j.b},h,depth+1);
      return pole(j,{h.a,hm.b},depth+1)&&pole(j,{hm.a,h.b},depth+1);
   }
   bool check(D u,D v){
      auto L=(u+v+1)/(u*v);
      D t[5]={v/(1+u-v),1/(v-1),1/(L-1),1/(u-1),u/(1+v-u)};
      D w[5];int pairs=0;
      for(int i=0;i<5;++i){
          w[i]=(1+t[(i+4)%5])*(1+t[(i+1)%5])/sq(t[i])-1;
          if(w[i].r.b<=0||(w[i].r.b<S && ++pairs>=2)||t[i].r.b<S){++outer;return true;}
      }
      for(int i=0;i<5;i++){
          if(i!=2 && w[i].r.a<S/2)return false;
          if(t[i].r.a<S)return false;
      }
      if(w[1].r.a<S || w[3].r.a<S)return false;
      auto R=sq(t[2]*v-u)+(sq(t[2])-1)*(sq(u)-1);
      auto D0=sq(w[1])+sq(w[3])-1;
      auto disc=D0*R+(sq(w[1])-1)*(sq(w[3])-1);
      if(D0.r.a<=0||disc.r.a<=0)return false;
      auto z=(root(disc)-w[1]*w[3])/D0;
      auto l=(1+t[1])/t[0],k=(1+t[3])/t[4];
      z=minimum(z,minimum((l-1)/w[0],(k-1)/w[4]));
      if(z.r.a<=0||z.r.b>=S)return false;
      if(((1+t[4])/t[0]*z).r.b>=S||((1+t[0])/t[4]*z).r.b>=S)return false;
      auto r=l-w[0]*z,b=k-w[4]*z;
      if(r.r.a<=0||b.r.a<=0||sq(r.r).b>2*S||sq(b.r).b>2*S)return false;
      D Q[5]={z-1,-(1+t[4])/t[0]*z/r,((1+t[0])/t[1]-(1+w[1])/r)/w[1],
                   ((1+t[4])/t[3]-(1+w[3])/b)/w[3],-(1+t[0])/t[4]*z/b};
      for(auto q:Q)if(q.r.b>0)return false;
      A[0]={0,0,1,4-2*base};
      A[1]=bottom(1,-L); A[2]=bottom(u,2/u-L); A[3]=bottom(v,L-2/v); A[4]=bottom(1,L);
      E[0]=wall(t[0],L,1);
      E[1]=side(1,u,-L,t[1]); E[2]=side(u,v,2/u-L,t[2]); E[3]=side(v,1,L-2/v,t[3]);
      E[4]=wall(t[4],L,-1);
      for(int i=0;i<5;++i){
         int m=(i+4)%5;
         auto V=(1/(t[i]*t[m]))*(O-(sq(t[i])+sq(t[m])-1)*A[i]-sq(t[i])*E[m]-sq(t[m])*E[i]);
         auto H=E[m]+E[i];
         B[i]=A[i]+Q[i]*V+sq(Q[i])*H;
         if(i==0)C=A[0]+z*V+sq(z)*H;
      }
      return pole({-5*S/8,5*S/8},{-S/4,S*3/8},0);
   }
};
bool run(I u,I v,int depth) {
    ++anglecount;
    if(u.a>v.b||v.a>(sq(u)-1).b){++outer;return true;}
    if(depth>=6){
       Shape data;
       du=diff(u);dv=diff(v);
       if(data.check({mid(u),u,1,0},{mid(v),v,0,1})){
           maxD=std::max(maxD,depth);
           return true;
       }
       ++fails;
    }
    if(depth>=36){
       std::fprintf(stderr,"FAIL %d [%.12f, %.12f] [%.12f, %.12f]\n",depth,double(u.a)/S,double(u.b)/S,double(v.a)/S,double(v.b)/S);
       return false;
    }
    if((u.b-u.a)>(v.b-v.a))return run({u.a,mid(u).a},v,depth+1)&&run({mid(u).a,u.b},v,depth+1);
    return run(u,{v.a,mid(v).a},depth+1)&&run(u,{mid(v).a,v.b},depth+1);
}
int main(int argc,char**argv){
    alarm(900);
    int n=argc>1?std::atoi(argv[1]):0;
    int m=argc>2?std::atoi(argv[2]):182;
    if(n<0||n>=m||m>182)return 2;
    for(int i=n;i<m;i++){
         I u=rat(1618+i,1000),v=rat(1619+i,1000);
         if(!run({u.a,v.b},{rat(1618,1000).a,rat(19,10).b},0))return 1;
         printf("PASS %d angle %llu exclude %llu fail %llu tried %llu pole %llu area %llu depth %d %d\n",i,anglecount,outer,fails,tried,discard,inner,maxD,maxP);
         fflush(stdout);
    }
}
