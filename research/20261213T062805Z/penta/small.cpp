#include "common.hpp"
namespace cert::pent {
using Nine=array<Q4,9>;
struct Low:Base{
 int pick[6][3],mode=0;
 I err=0,w[3],Bnd[3];
 Nine entries(Form& f){
    Nine n;
    for(int i=0;i<6;i++){
       D a=pick[i][0]==4?0:f.k[pick[i][0]],b=f.k[pick[i][1]],c=f.k[pick[i][2]];
       auto g=a*b+a*c+b*c;
       if(g.v.l<=0)throw Retry{};
       n[i]={a,b,c,radical(g)};
    }
    for(int i=0;i<3;i++){
       if(!Bnd[i]&&f.t[i].v.l<=0)throw Retry{};
       D h=Bnd[i]?D(1):D(1)/f.t[i];
       n[i+6]={0,1,sqr(h),h};
    }
    return n;
 }
 bool test(Region f,Values& s,Rect& r,int d=6){
    err=0;
    int scale=4;
    for(int i=0;i<3;i++){
       I h=s.t[i];Bnd[i]=h<U/11;
       if(Bnd[i]){
           V a=fix(h)/fix(U-(3*h+1)/2);
           w[i]=mu(s.w[i],(V(13)/5*a*root(a)).b);
       }else w[i]=2*s.w[i];
    }
    for(int i=0;i<6;i++){
       copy(shapes[i],shapes[i]+3,pick[i]);
       auto lo=[&](int j){return j==4?I(0):s.m.k[j].v.l;};
       sort(pick[i],pick[i]+3,[&](int a,int b){return lo(a)<lo(b);});
    }
    auto t=entries(s.x),u=entries(s.y);
    for(int i=0;i<9;i++)for(int j=0;j<4;j++){
       auto x=t[i][j],y=u[i][j];
       if(x.v.r==0)continue;
       if(x.v.l<=0)return false;
       I a=(mu(ux(f.h-f.l),x.u.norm())+7)/8;
       I b=(mu(ux(f.b-f.a),y.u.norm())+7)/8;
       err=max(err,du(a+b,x.v.l));
    }
    if(err>U/100)return false;
    r.err=err;
    for(auto& x:r.denom)x=V(scale);
    array<Set,9> roots;
    const I xx[5]={f.c(),f.l,f.l,f.h,f.h},yy[5]={f.d(),f.a,f.b,f.a,f.b};
    for(int j=0;j<5;j++){
        Form z(D(fix(xx[j])),D(fix(yy[j])));
        auto tab=entries(z);
        for(int i=0;i<9;i++){
           roots[i][j]=Box::totri(tab[i]);
           auto T0=roots[i][j];
           if(T0.c.b>KMAX*scale*U||T0.s.a<md((T0.a+T0.b).b,4*U/5)+1||(T0.a+T0.b).a<9*U/10)return false;
        }
    }
    if(mode==0){r.lo=10;r.hi=36;}
    if(mode==1){r.lo=4;r.hi=14;}
    if(mode==2){r.lo=18;r.hi=43;}
    if(mode==3){r.lo=7;r.hi=22;}
    for(int j=0;j<9;j++){
       bool good=j<6;I wt=good?ONE:wu(w[j-6]);
       while(wt>0){I n=min(wt,ONE);r.expand(roots[j],good,n,n);wt-=n;}
    }
    lev=1;
    if(r.cnt<0||r.parmax*scale>192*U)return false;
    for(int i=0;i<M;i++){
       W p=0,r0=0,q=0;
       for(auto &f:r.faces){
          auto a=f.atom[i];
          I z=du(f.qhi,f.qlo)-U;
          I e=du(mu(ux(z),su(U+z))*3,32*U);
          I aa=dd(U,mu(su(mu(a.q.b,U+err)),U+e));
          I bb=du(U,sd(md(a.q.a,U-err)));
          p+=W(f.wt)*(f.good?aa:-bb);
          I ee=mu(z,f.uhi-f.ulo)/4+1+du(mu(f.uhi,2*err),U-err);
          r0+=W(f.wt)*((f.good?a.u.b:-a.u.a)+ee);
          q+=W(f.wt)*su(mu(f.qhi,U+err));
          if(mu(f.qhi,U+err)>2*KMAX*U)return false;
       }
       if(p<=0)return false;
       I s=sd(T*U);
       W margin=4*s*p/(3*U)-r0-W(r.cnt)*U/2-q*U/s-1;
       if(i==0 || r.asym>margin)r.asym=margin;
       if(margin<=0)return false;
    }
    lev=2;
    if(!r.calc(0,0,U/2,U/2,U/2,U/2,0))return false;
    lev=3;
    for(auto it:array<array<int,4>,6>{{{1,1,1,2},{4,4,1,4},{4,1,4,4},{9,1,9,6},{1,4,4,4},{1,9,9,6}}}){
       auto [a,b,c,k]=it;I base=2*(a+b+k);
       I w=(2*a+k)*U/base,z=(a+b-c)*U/base,e=U/base;
       if(!r.calc(w,w+1,z,z+1,e,e+1,0))return false;
    }
    lev=4;
    return r.grid(U/2,U,0,U/2,1,d)&&r.grid(0,U/2,0,U/2,1,d);
 }
 bool operator()(Region f,Values& s){
    Rect r{};
    bool ok=test(f,s,r);
    fin+=r.atoms;
    return ok;
 }
 void probe(I du,I dj){
    for(int j: {1,2,3,5,10,20,30,40,60,80,120,180,250,300,400,500,600,700,800,950}){
       Region f{j*U/1000,j*U/1000+du,9*U/10,9*U/10+dj};
       try{
          Values s(f);
          if(s.out||f.outside())continue;
          Rect r{};lev=0;bool ok=test(f,s,r);
          printf("u %d ok%d level %d err %.8f cnt %.4g asym %.6g atoms %ld time %.3f\n",j,ok,lev,toD(err),double(r.cnt)/ONE,double(r.asym)/U/ONE,r.atoms,double(clock())/CLOCKS_PER_SEC);
          fflush(stdout);
       }catch(Retry&){}
    }
 }
};
}
int main(int argc,char**argv){
   assert(argc==5);
   cert::pent::Low p{};p.mode=atoi(argv[4]);
   int a=atoi(argv[1]),b=atoi(argv[2]),n=atoi(argv[3]);
   if(n==0){p.probe(U>>a,U>>b);return 0;}
   return p.run(a,b,n,p);
}
