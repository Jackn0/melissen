#include "common.hpp"
using namespace cert;
using namespace cert::pent;
R c(I p,I q=1){return R(V(p)/q);}
R dquot(D f, D z, R u,R first){
   // f(0,j)=0. Tight on narrow positive boxes, includes u=0.
   R y=first+u*z.u*c(1,2);
   R v(max(z.d.l,y.l),min(z.d.r,y.r));
   if(u.l>0){
      R y=f.v/u;
      v=R(max(v.l,y.l),min(v.r,y.r));
   }
   return v;
}
struct TestThin{
  long long calls=0,leaves=0,out=0;
  int dep=0;
  bool check(Region r,int mode){
    R u(r.l,r.h),j(r.a,r.b);
    D y(u,1);
    auto v=(1+D(j)*y)/2;
    if((D(j)-sqr(1-v)*(2*v-y)).v.r<0){out++;return true;}
    Form f(y,D(j)),z(D(R(0,r.h),1),D(j));
    auto e1=[](Form& p){return p.w[0]+p.w[2]-1;};
    auto F=[](Form& p){return 1-p.k[3]/sqr(radical(p.k[0])+radical(p.k[2]));};
    auto G=[](Form& p){return 1-p.k[1]/sqr(radical(p.k[2])+radical(p.k[3]));};
    auto pd=[](Form& p){return sqr(p.r[3])-D(c(1,16));};
    R sig=dquot(e1(f),e1(z),u,c(1,3)),f1=dquot(F(f),F(z),u,c(3,2)),g1=dquot(G(f),G(z),u,c(7,3));
    if(sig.l<0||f1.l<0||g1.l<0||f.r[1].v.r>U/4)return false;
    R p=dquot(pd(f),pd(z),u,(1+2*j)*c(1,24));
    if(p.l<0 || p.r>=(sig*c(15,16)).l)return false;
    if(f.r[0].v.l<U/4||f.r[2].v.l<U/4)return false;
    R m1(U,max(f.k[0].v.r,f.k[2].v.r));
    if(f.k[2].v.r<U||f.k[3].v.l>4*U){out++;return true;}
    R C(U,f.k[2].v.r),dm(f.k[3].v.l,4*U);
    if(dm.l<=0)return false;
    R tiny=dquot(f.t[1],z.t[1],u,c(3,4));
    if(tiny.l<0||tiny.r>U)return false;
    R q=tiny/(1-c(3,2)*u*tiny);
    R rhs=2*m1*m1*sig;
    R A=c(83,10)*f1/(m1*m1*m1*m1);
    R B=c(83,10)*g1*(dm*dm*dm*dm)/(c(256)*C*C*C*C);
    if((u*A).r>U || (u*B).r>U)return false;
    R cost=c(13,5)*q*radical(u*q);
    if(mode==0){
       R small= c(180)*q*q*q*u*u;
       return (A*c(55,1000)-rhs-small).l>0 && (A*c(65,1000)-rhs-cost).l>0;
    }
    return (A*c(65,1000)+B*c(26,1000)-rhs-cost).l>0;
  }
  bool run(Region f,int mode,int depth=0){
     calls++;dep=max(dep,depth);
     if(check(f,mode)){leaves++;return true;}
     if(depth>40){
        printf("fail %.10f %.10f %.10f %.10f\n",toD(f.l),toD(f.h),toD(f.a),toD(f.b));return false;
     }
     Region a=f,b=f;
     if(f.h-f.l>max(U/32,f.h)*(f.b-f.a)/U){
        a.h=b.l=f.c();
     }else a.b=b.a=f.d();
     return run(a,mode,depth+1)&&run(b,mode,depth+1);
  }
};
int main(){
  for(int i=0;i<2;i++){
    TestThin t;
    if(!t.run({0,i==0?U/1024:6*U/256,0,U},i))return 1;
    printf("pass mode %d nodes %lld leaves %lld out %lld depth %d\n",i,t.calls,t.leaves,t.out,t.dep);
  }
}
