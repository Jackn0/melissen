// Integer certificate for a five-neighbor exchange with one or two double-wall disks.
#include "../../edge/dyadic.hpp"
#include <cstdlib>
#include <ctime>
#include <unistd.h>
#ifndef DUAL
#define DUAL 0
#endif
constexpr int N=DUAL?4:3;
using Box=std::array<I,N>;
Box widths;
I middle(I x){return {(x.a+x.b)/2,(x.a+x.b)/2};}
I cap(I x,I y){return {std::max(x.a,y.a),std::min(x.b,y.b)};}
I hull(I x,I y){return {std::min(x.a,y.a),std::max(x.b,y.b)};}
I imn(I x,I y){return {std::min(x.a,y.a),std::min(x.b,y.b)};}
struct V{
    I m,r; Box d;
    V(int x=0):m(x),r(x){}
    V(I x):m(x),r(x){}
    V(I x,int i):m(middle(x)),r(x){d[i]=1;}
    V(I a,I b,Box y):m(a),d(y){
        I z=a;
        for(int i=0;i<N;i++)z=z+y[i]*widths[i];
        r=cap(b,z);
    }
};
V operator+(V a,V b){
   Box d;for(int i=0;i<N;i++) d[i]=a.d[i]+b.d[i];
   return {a.m+b.m,a.r+b.r,d};
}
V operator-(V a,V b){
   Box d;for(int i=0;i<N;i++) d[i]=a.d[i]-b.d[i];
   return {a.m-b.m,a.r-b.r,d};
}
V operator*(V a,V b){
   Box d;for(int i=0;i<N;i++) d[i]=a.r*b.d[i]+b.r*a.d[i];
   return {a.m*b.m,a.r*b.r,d};
}
V operator/(V a,V b){
   I h=inv(b.r),p=a.r*h;
   Box d;for(int i=0;i<N;i++) d[i]=(a.d[i]-p*b.d[i])*h;
   return {a.m/b.m,p,d};
}
V sq(V a){
   Box d;for(int i=0;i<N;i++)d[i]=2*a.r*a.d[i];
   return {sq(a.m),sq(a.r),d};
}
V root(V a){
   I p=root(a.r),h=inv(2*p);
   Box d;for(int i=0;i<N;i++)d[i]=h*a.d[i];
   return {root(a.m),p,d};
}
V nonnegative_root(V a){
   if(a.r.a>0 && a.r.b<2*a.r.a)return root(a);
   return root(I(0,std::max<Z>(0,a.r.b)));
}
V mn(V a,V b){
   if(a.r.b<b.r.a)return a;
   if(b.r.b<a.r.a)return b;
   Box d;for(int i=0;i<N;i++)d[i]=hull(a.d[i],b.d[i]);
   return {imn(a.m,b.m),imn(a.r,b.r),d};
}
bool out(V x){return x.r.b<=0 || x.r.a>S;}
bool angle_out(V x){return x.r.b<=0||x.r.a>=S;}
bool near(V x){return x.r.a<S/32;}
V pair(V a,V b){return root(sq(a)+sq(b)+sq(a*b));}
V area,trial;
int check(Box Q){
   if(!DUAL&&Q[1].a>Q[2].b)return 1;
   if(Q[0].b+std::min(Q[1].b,Q[2].b)<=S)return 1;
   if(DUAL&&Q[1].b+Q[3].b<=S)return 1;
   for(int i=0;i<N;i++)widths[i]=Q[i]-middle(Q[i]);
   V h(Q[0],0),g(Q[1],1),f(Q[2],2),j(0);
   if constexpr(DUAL)j=V(Q[3],3);
   V x[5]={sq(h),sq(g),sq(j),0,sq(f)};
   V M=pair(h,g),P=pair(h,f),L=(M+P)/(1+x[0]);
   if(L.r.b<=S||L.r.a>2*S)return 1;
   V b0=M-h*g,b4=P-h*f;
   if(out(b0)||out(b4))return 1;
   if(near(b0)||near(b4)||near(L))return -1;
   V m=g-h*b0,n=f-h*b4;
   V F=(1+x[0])*b0*b4;
   if(near(F))return -1;
   V d=h*(m+n)/F,s=(x[0]-m*n)/F;
   if(angle_out(d)||angle_out(s))return 2;
   V b1,u,v,D=1,A=0;
   if constexpr(DUAL){
      V H=pair(g,j);
      b1=H-g*j;
      if(out(b1))return 1;
      if(near(b1))return -1;
      u=(M+H)/(1+x[1]);
      V J=(1+x[1])*b0*b1;
      if(near(J))return -1;
      V m1=h-g*b0,n1=j-g*b1;
      D=g*(m1+n1)/J;A=(x[1]-m1*n1)/J;
      if(angle_out(D)||angle_out(A)||d.r.b<D.r.a||d.r.b<=A.r.a)return 2;
      if((L*u-1).r.b<=S/2)return 2; // v=(u+1)/(Lu-1) <= 2
      if(near(L*u-1))return -1;
      v=(u+1)/(L*u-1);
   }else{
      V a=(1+b0)*(1+b4)/(1+L);
      if(near(a))return -1;
      a=root(a);
      u=((1+b0)/a+1)/L;v=((1+b4)/a+1)/L;
      b1=(1+u)/(1+b0)-1;
   }
   if(u.r.b<=S||v.r.b<=S||u.r.a>2*S||v.r.a>2*S)return 2;
   if(near(u)||near(v))return -1;
   V b3=(1+v)/(1+b4)-1,b2=L*u/(1+b3)-1;
   if(out(b1)||out(b2)||out(b3))return 2;
   if constexpr(DUAL){
      V err=(1+b1)*(1+b2)-L*v;
      if(err.r.a>0||err.r.b<0)return 3;
   }
   if(near(b1)||near(b2)||near(b3))return -1;
   V t[5]={1/b0,1/b1,1/b2,1/b3,1/b4};
   if constexpr(!DUAL)x[2]=sq(u)*(1+x[1])-2*u*M+x[0];
   x[3]=sq(v)*(1+x[4])-2*v*P+x[0];
   if(out(x[2])||out(x[3]))return 4;
   V C1=u*(1+x[1])-M,C2=(1+x[2])*(v+1)/u-C1,C3=v*(1+x[4])-P;
   V y[5];
   auto ext=[&](int i,V C){return 1+sq(t[i])*(x[i]+x[i+1])-2*t[i]*C;};
   if constexpr(!DUAL)y[1]=ext(1,C1);
   y[2]=ext(2,C2);y[3]=ext(3,C3);
   if((!DUAL&&out(y[1]))||out(y[3])||y[2].r.b<0||y[2].r.a>S)return 4;
   if(near(x[2])||near(x[3]))return -1;
   V a=1/x[0],B=1/x[1],H=d/(2*h);
   V l=(D+t[1])/t[0],k=(1+t[3])/t[4];
   V U=2*(sq(t[2]*v-u)+(sq(t[2])-1)*(sq(u)-1))-2;
   V K=2*sq(H)*y[2];
   V k2=(sq(u)+sq(v))*sq(t[2])-2*u*v*t[2];
   V X=2*k2/u+2*t[2]*(t[2]*v/u-1),Y=2*sq(t[2])-1;
   V q=2/(1+x[0]),p=q*M;
   V T=((k2*q-Y+a*y[2])*(m*n+x[0])+(k2*p-X)*h*(n-m))/F+s*(1+a*y[2]);
   V disc=sq(T)-4*K*U;
   if(near(U)||near(disc)||near(T))return -2;
   V z2=2*U/(T+root(disc));
   V Y1=nonnegative_root(y[1]),Y3=nonnegative_root(y[3]);
   auto wall=[&](V l,V w,V& z){
      V t=sq(s)+4*l*s*w+4*sq(w);
      if(near(t))return false;
      V e=s+2*l*w+root(t);
      if(near(e))return false;
      z=2*(sq(l)-1)/e;
      return true;
   };
   V z1,z3;
   if constexpr(DUAL){
      V den=d*a*A+s*a*D;
      if(near(den))return -2;
      z1=(2*A/(h*g)+D*(B-a))/den;
   }else if(!wall(l,H*Y1,z1))return -2;
   if(!wall(k,H*Y3,z3))return -2;
   V z=mn(z1,mn(z2,z3));
   if(near(z)||(z*(1-s)).r.b>2*S)return -2;
   V W=1+s*z,R=a*W;
   if(near(W)||near(R))return -2;
   V w=root(W);
   V r,rad1;
   if constexpr(DUAL){
      V rs=D*(2*A/(h*g)+D*B-d*a*z*A)/R+sq(A);
      if(near(rs))return -2;
      r=root(rs);
      V b=D*h/(2*g);
      V e=A*(1-H*g*z)+b;
      V hh=sq(A)*W+4*b*e;
      if(near(hh))return -2;
      V den=A*w+root(hh);
      if(near(den))return -2;
      rad1=B*sq(2*e/den);
   }else r=(l-H*Y1*z)/w;
   V b=(k-H*Y3*z)/w;
   V cc=(U-T*z+K*sq(z))/(2*W)+1;
   if(near(cc)||near(r)||near(b))return -2;
   V c=root(cc);
   V rad0=R*sq(d/(1+s));
   V P0[5];
   P0[4]=((1-H*f*z)/w-1)/b;
   if constexpr(!DUAL)P0[1]=((1-H*g*z)/w-1)/r;
   V dirx=(m*n+x[0])/F,diry=h*(n-m)/F;
   V K0=a*sq(d)*sq(z)/2;
   auto pairC=[&](V L0,V Mx,V My,V k){
       return (L0-z*(Mx*dirx+My*diry+a*k*s)+K0*k)/W;
   };
   V OC=pairC(1,1+a,0,1);
   auto middle_sat=[&](int i,V lef,V rig,V A,V X){
       V pk=sq(A);
       V AC=pairC(2*pk-1,pk*q-1+a*x[i],pk*p-X,x[i]);
       V ta=sq(t[i]),tb=sq(t[i-1]);
       V LL=sq(lef),RR=sq(rig);
       V m=((ta+tb-1)*AC+ta*(2*LL-1)+tb*(2*RR-1)-OC)/(4*t[i]*t[i-1]);
       V G=LL+RR-1;
       if(near(G))return false;
       P0[i]=(m-lef*rig)/G;
       return true;
   };
   if(!middle_sat(2,r,c,u,2*u)||!middle_sat(3,c,b,v,2*(sq(v)*L-v)))return -2;
   V sum=sq(R)+sq(rad0)+sq(rad1)-1;
   for(V l:x)sum=sum-sq(1/l);
   for(int i=DUAL?2:1;i<5;i++){
       auto p0=P0[i];
       if(p0.r.b>0)return -2;
       V c0=(1-(sq(t[i])+sq(t[i-1])-1)*x[i]-sq(t[i])*y[i-1]-sq(t[i-1])*y[i])/(t[i]*t[i-1]);
       V k0=x[i]+p0*(c0+p0*(y[i]+y[i-1]));
       if(near(k0))return -2;
       sum=sum+sq(1/k0);
   }
   area=sum;trial=z;
   return sum.r.a>0?5:-3;
}
long long count[10],calls=0;
int md=0;
void run(Box Q,int depth=0){
    calls++;md=std::max(md,depth);
    int v=-1;
    try {v=check(Q);}catch(std::overflow_error&){v=-4;}
    if(v>0){++count[v];return;}
    int k=0;Z w=0;
    for(int i=0;i<N;i++)if(Q[i].b-Q[i].a>w){w=Q[i].b-Q[i].a;k=i;}
    if(depth>=N*23||w<=1){
       std::fprintf(stderr,"FAIL mode %d depth %d code %d sum %.9f %.9f z %.9f\n",DUAL,depth,v,double(area.r.a)/S,double(area.r.b)/S,trial.r.mid());
       for(I b:Q)std::fprintf(stderr,"%.12f %.12f\n",double(b.a)/S,double(b.b)/S);
       std::exit(1);
    }
    Box T=Q;
    Q[k].b=T[k].a=middle(Q[k]).a;
    run(Q,depth+1);run(T,depth+1);
}
int main(int argc,char**argv){
   alarm(1200);
   int n=argc>1?atoi(argv[1]):0,m=argc>2?atoi(argv[2]):64;
   if(n<0||n>=m||m>64)return 2;
   for(int i=n;i<m;i++){
      Box Q;for(I&b:Q)b={S/8,S};
      Q[0]={rat(i+32,96).a,rat(i+33,96).b};
      if constexpr(DUAL)Q[1]={rat(1,3).a,S};
      run(Q);
      printf("PASS dual=%d strip=%d calls=%lld cut=%lld,%lld,%lld,%lld ok=%lld depth=%d seconds=%.2f\n",DUAL,i,calls,count[1],count[2],count[3],count[4],count[5],md,clock()*1./CLOCKS_PER_SEC);
      fflush(stdout);
   }
}
