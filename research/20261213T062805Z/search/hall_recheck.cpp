// Independent dyadic curvature-variable verification of ../hall/SIXTEENTH.md.
#define OMIT_TRI_MAIN
#include "tri_compact.cpp"
namespace recheck {
using cert::R;
using cert::radical;
using Triple=array<R,3>;
struct J{
   R z;Triple d{};
   J(I k=0):z(k){}
   J(R u,int axis=-1):z(u){if(axis>=0)d[axis]=1;}
   friend J operator+(J a,const J&b){
      a.z=a.z+b.z;for(int i=0;i<3;i++)a.d[i]=a.d[i]+b.d[i];return a;
   }
   friend J operator-(J a,const J&b){
      a.z=a.z-b.z;for(int i=0;i<3;i++)a.d[i]=a.d[i]-b.d[i];return a;
   }
   friend J operator*(const J&a,const J&b){
      J x(a.z*b.z);
      for(int i=0;i<3;i++)x.d[i]=a.d[i]*b.z+a.z*b.d[i];
      return x;
   }
   friend J operator/(const J&a,const J&b){
      J x(a.z/b.z);
      for(int i=0;i<3;i++)x.d[i]=(a.d[i]-x.z*b.d[i])/b.z;
      return x;
   }
};
J rt(J a){
   a.z=radical(a.z);for(auto&i:a.d)i=i/(2*a.z);return a;
}
R half_atan(I p){
   V x=fix(p);
   for(int i=0;i<2;i++)x=x/(1+root(1+x*x));
   Z y=alt(x);
   return R(4*y.lo,4*y.hi);
}
J arc(J a){
   assert(a.z.l>=0);
   for(auto&i:a.d)i=i/(1+a.z*a.z);
   a.z=R(half_atan(a.z.l).l,half_atan(a.z.r).r);
   return a;
}
J plus(J a){
   if(a.z.r<=0)return J(0);
   if(a.z.l>=0)return a;
   a.z.l=0;
   for(auto&i:a.d){i.l=min(i.l,I(0));i.r=max(i.r,I(0));}
   return a;
}
const R PI=R(pi),invpi=1/PI;
J ip=J(invpi);
J tau;
J bend(const J&a,const J&b,const J&c){return a+b+c+2*rt(a*b+a*c+b*c);}
J psi(J x){return plus(1/(x*x)-tau);}
J gain(const array<J,3>&f){
   J d=bend(f[0],f[1],f[2]);
   J v=psi(d);
   for(int j=0;j<3;j++)v=v+psi(bend(f[j],f[(j+1)%3],d));
   return v;
}
R area(Triple f){
   R h=1/radical(f[0]*f[1]+f[1]*f[2]+f[2]*f[0]);
   R v;
   for(auto a:f)if(a.l)v=v+(h*a-arc(J(h*a)).z)/(a*a);
   return v*invpi;
}
R loss(Triple f){return area(f)-gain({J(f[0]),J(f[1]),J(f[2])}).z;}
void less(R a,R b){
   assert(a.r<b.l);
   printf("test %lld < %lld / 2^30\n",(long long)a.r,(long long)b.l);
}
void preliminary(){
   tau=J(R(1)/R(256));R B=11*tau.z;
   less(loss({1,1,1}),B);less(loss({0,1,R(8)/5}),B);
   for(int i=0;i<2;i++){
      R x=i?R(6)/5:R(1),y=i?R(8)/5:R(6)/5;
      less(loss({0,1,x}),B+2*area({0,y,16})+area({y,y,16})+20*area({16,16,16}));
   }
}
J base;
J f(Triple q,bool wall){
   array<J,3> k{J(q[0],0),J(q[1],1),J(q[2],2)};
   J h=1/rt(k[0]*k[1]+k[1]*k[2]+k[2]*k[0]);
   J sector,angle,sum;
   for(int i=0;i<(wall?2:3);i++){
      J v=arc(h*k[i])/k[i];
      sector=sector+v/k[i];angle=angle+v;sum=sum+1/k[i];
   }
   J S=h*sum;
   J H=(S-sector)*ip+tau*J(R(1)/2)-gain(k);
   J beta=wall?sum:sum-1/k[0];
   J target=(3*S+4*(wall?h:J(0)))*J(R(1)/10)+(4*ip*angle-beta)*J(R(1)/8);
   return H-base*target;
}
I leaves,skips,splits,depth,least;
bool test(Triple q,bool wall,int n=0){
   depth=max(depth,I(n));assert(n<=100);
   if(q[1].r<q[0].l||(!wall&&q[2].r<q[1].l)){skips++;return true;}
   if(!wall){
      R x=q[0]+q[1]-1;
      // 4/(xyz) <= (x+y-1)^2/(xy)^2.
      if((4*q[0]*q[1]-q[2]*x*x).l>0){skips++;return true;}
   }
   J v=f(q,wall);
   Triple mid=q;
   I best=-1;int cut=-1;
   for(int i=0;i<(wall?2:3);i++){
      auto t=q[i];I m=(t.l+t.r)/2;
      if(t.r>t.l+1){
         I z=du(t.r-t.l,t.l);if(z>best){cut=i;best=z;}
      }
      mid[i]=R(m,m);
   }
   R val=v.z;
   if(val.l<=0){
      val=f(mid,wall).z;
      for(int i=0;i<3;i++)val=val+v.d[i]*(q[i]-mid[i]);
   }
   if(val.l>0){leaves++;least=min(least,val.l);return true;}
   if(cut<0){
      fprintf(stderr,"unresolved %g,%g,%g\n",toD(q[0].l),toD(q[1].l),toD(q[2].l));return false;
   }
   splits++;
   auto p=q;
   p[cut].r=q[cut].l=mid[cut].l;
   return test(p,wall,n+1)&&test(q,wall,n+1);
}
}
int main(){
   using namespace recheck;
   preliminary();
   for(int k:{12,16}){
      R t=R(1)/k;tau=J(t*t);
      R b=1-t/2,bend0=1/(b*b);
      R curv=R(bend0.l,k*U);
      // Period cost computed by its independent closed form.
      R p=1-tau.z+2*(R(1)/16-tau.z)+4*(R(1)/81-tau.z)+2*(R(1)/144-tau.z);
      base=J(2*invpi-p/2);assert(base.z.l>0);
      for(bool wall:{true,false})for(bool unit:{true,false}){
         leaves=skips=splits=depth=0;least=U;
         bool ok=test({unit?R(1):curv,curv,wall?R(0):curv},wall);assert(ok);
         assert(splits+1==skips+leaves);
         printf("pass t=1/%d wall=%d unit=%d leaves=%lld skips=%lld depth=%lld floor=%lld\n",k,int(wall),int(unit),(long long)leaves,(long long)skips,(long long)depth,(long long)least);
         fflush(stdout);
      }
   }
}
