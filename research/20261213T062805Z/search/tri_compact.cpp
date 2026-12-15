// Direct interval verification of compact triangular octahedral shapes.
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wreturn-type"
#define main unused_finite_main
#include "octa_finite.cpp"
#undef main
#pragma clang diagnostic pop
#include <string>
using namespace std;
namespace cert {
inline I absmax(I a,I b){return max(abs(a),abs(b));}
inline I down(W x){return x>=0?narrow(x>>P):-narrow((-x+U-1)>>P);}
inline I up(W x){return -down(-x);}
struct R {
    I l,r;
    R(I n=0):l(n*U),r(n*U){}
    R(I x,I y):l(x),r(y){assert(x<=y && absmax(x,y)<(I(1)<<61));}
    R(V v):l(v.a),r(v.b){}
    I norm()const{return absmax(l,r);}
    V pos()const{return V(l,r);}
    friend R operator+(R a,R b){return {a.l+b.l,a.r+b.r};}
    friend R operator-(R a,R b){return {a.l-b.r,a.r-b.l};}
    friend R operator-(R a){return {-a.r,-a.l};}
    friend R operator*(R a,R b){
       W p=W(a.l)*b.l,q=W(a.l)*b.r,r=W(a.r)*b.l,s=W(a.r)*b.r;
       return {down(min({p,q,r,s})),up(max({p,q,r,s}))};
    }
    friend R operator/(R a,R b){assert(b.l>0);return a*R(V(1)/b.pos());}
};
R radical(R a){return R(root(a.pos()));}
struct D {
 R v,d,u;
 D(I n=0):v(n){}
 D(R a,R b=0,R c=0):v(a),d(b),u(c){}
 friend D operator+(D a,D b){return {a.v+b.v,a.d+b.d,a.u+b.u};}
 friend D operator-(D a,D b){return {a.v-b.v,a.d-b.d,a.u-b.u};}
 friend D operator*(D a,D b){return {a.v*b.v,a.d*b.v+a.v*b.d,a.u*b.v+2*a.d*b.d+a.v*b.u};}
 friend D operator/(D a,D b){
    R v=a.v/b.v,d=(a.d-v*b.d)/b.v;
    return {v,d,(a.u-v*b.u-2*d*b.d)/b.v};
 }
};
D radical(D a){
 R v=radical(a.v),d=a.d/(2*v);
 return {v,d,(a.u-2*d*d)/(2*v)};
}
using Q4=array<D,4>;
struct Shape{
 D x,y,z,kx,ky,kz,wx,wy,wz;
 array<Q4,7> tri;
 static D sqr(D x){return x*x;}
 static D wm(D x,D y){
    D d=1+x+y-x*y;
    return sqr(1+x)*(2+x+y+y*y-x*y)*((1+x)*d+(1+y)*(1-x*y))/(8*(1+sqr(x))*sqr(d));
 }
 Shape(D h,D v,bool shortgamma){
    x=v*h;y=(1-v)*h/(1+h*x);z=(1-h)/(1+h);
    kx=(1+h)*(1+x)/(1+y);ky=(1+h)*(1+y)/(1+x);kz=4/((1+h)*(1+x)*(1+y));
    wx=wm(x,y);wy=wm(y,x);wz=(1-1/sqr(kz))/(1-sqr(sqr(h)));
    D sx=(1+x)/(1-x),sy=(1+y)/(1-y),sz=shortgamma?D(1):1/h;
    tri={{
      {0,kx,ky,1+h},{0,kx,kz,radical(kx*kz)},{0,ky,kz,radical(ky*kz)},
      {kx,ky,kz,radical(kx*ky+ky*kz+kz*kx)},
      {0,1,sqr(sx),sx},{0,1,sqr(sy),sy},{0,1,sqr(sz),sz}
    }};
 }
};
struct Box{
 I h,H,v,VV;
 bool shortgamma;
 I scale=4;
 // sqrt bound 13/5 * (h/(1-3h/2))^(3/2) dominates the tail for h<=0.1.
 I gamma()const{
   assert(H<=U/10+1);
   V a=fix(H)/fix(U-(3*H+1)/2);
   return (V(13)/5*a*root(a)).b;
 }
 bool outside()const{
   I x=md(h,v),y=dd(md(U-VV,h),U+mu(mu(H,H),VV));
   return x>du(mu(H,U-v),U+md(md(h,h),v))||y>du(U-h,U+h);
 }
 Shape point(I t,I l)const{return Shape(D(fix(t)),D(fix(l)),shortgamma);}
 static Tri totri(Q4 b){return {b[0].v.pos(),b[1].v.pos(),b[2].v.pos(),b[3].v.pos()};}
 using S7=array<Set,7>;
 array<I,7> weights{};
 I eh=0,ev=0;
 I err=0,lev=0;
 I upper(D t,D a,D b){
   return t.v.r+mu((H-h+1)/2,a.d.norm())+mu((VV-v+1)/2,b.d.norm());
 }
 void calc(S7& roots){
    Shape ah(D(R(h,H),1),D(R(v,VV)),shortgamma);
    Shape av(D(R(h,H)),D(R(v,VV),1),shortgamma);
    I xx[5]={(h+H)/2,h,h,H,H},yy[5]={(v+VV)/2,v,VV,v,VV};
    for(int i=0;i<=M;i++){
       Shape s=point(xx[i],yy[i]);
       for(int j=0;j<7;j++)roots[j][i]=totri(s.tri[j]);
       if(i==0){
          I x=upper(s.wx,ah.wx,av.wx);
          I sum=upper(s.wx+s.wy,ah.wx+ah.wy,av.wx+av.wy);
          I g=shortgamma?gamma():2*upper(s.wz,ah.wz,av.wz);
          weights={U,U,U,U,2*x,2*(sum-x),g};
          // Split any large mass equally in two below.
       }
    }
    auto take=[&](D a,D b){
       if(a.v.r==0)return;
       if(a.v.l<=0){err=U;return;}
       I r=(mu(ux(H-h),a.u.norm())+7)/8;
       I t=(mu(ux(VV-v),b.u.norm())+7)/8;
       eh=max(eh,du(r,a.v.l));ev=max(ev,du(t,a.v.l));
       err=max(err,du(r+t,a.v.l));
    };
    for(int i=0;i<7;i++)for(int j=0;j<4;j++)take(ah.tri[i][j],av.tri[i][j]);
 }
 bool precheck(Rect& r){
   if(shortgamma){scale=5;r.lo=4;r.hi=14;}
   S7 f;calc(f);
   if(err>U/100 || *min_element(weights.begin(),weights.end())<=0)return false;
   r.err=err;
   for(auto& u:r.denom)u=V(scale);
   for(int j=0;j<7;j++){
      I wt=wu(weights[j]);
      bool good=j<4;
      if(good)assert(wt==ONE);
      for(int i=1;i<=M;i++)if(f[j][i].c.b>scale*KMAX*U)return false;
      I a=wt;
      while(a>0){
         I u=a<19*ONE/10?a:ONE;
         r.expand(f[j],good,u,u);a-=u;
      }
   }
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
   return true;
 }
 bool check(Rect& r,int d=6){
   if(!precheck(r))return false;
   lev=1;
   if(!r.calc(0,0,U/2,U/2,U/2,U/2,0))return false;
   lev=2;
   for(auto it:array<array<int,4>,6>{{{1,1,1,2},{4,4,1,4},{4,1,4,4},{9,1,9,6},{1,4,4,4},{1,9,9,6}}}){
      auto [a,b,c,k]=it;I base=2*(a+b+k);
      I w=(2*a+k)*U/base,z=(a+b-c)*U/base,e=U/base;
      if(!r.calc(w,w+1,z,z+1,e,e+1,0))return false;
   }
   lev=3;
   return r.grid(U/2,U,0,U/2,1,d)&&r.grid(0,U/2,0,U/2,1,d);
 }
};
struct Batch {
 long long passed=0,excluded=0,bad=0,boxes=0,sweeps=0,atoms=0;
 int category,id;
 bool visit(I h,I H,I v,I V0,int n){
    Box f{h,H,v,V0,category==0};
    if(f.outside()){
       excluded++;
       printf("skip %d %d %lld %lld %lld %lld\n",id,n,(long long)h,(long long)H,(long long)v,(long long)V0);
       fflush(stdout);return true;
    }
    auto *r=new Rect{};
    int depth=category?5:(n==0?6:7);
    bool ok=f.check(*r,depth);
    if(ok){
       ++passed;boxes+=r->boxes;sweeps+=r->nsweeps;atoms+=r->atoms;
       printf("pass %d %d %lld %lld %lld %lld %lld %lld %lld %.7g %d %ld %ld %ld\n",id,n,(long long)h,(long long)H,(long long)v,(long long)V0,(long long)f.err,(long long)r->cnt,(long long)r->parmax,double(r->asym)/U/ONE,r->maxdepth,r->boxes,r->nsweeps,r->atoms);
       fflush(stdout);
    }
    delete r;
    if(ok)return true;
    bad++;
    if(n>=8){fprintf(stderr,"failed category=%d id=%d x=[%g,%g], y=[%g,%g] level=%lld\n",category,id,toD(h),toD(H),toD(v),toD(V0),(long long)f.lev);return false;}
    I a=(h+H)/2,b=(v+V0)/2;
    bool split_h=(2*(H-h)>mu(V0-v,H)||f.eh>2*f.ev);
    if(split_h)return visit(h,a,v,V0,n+1)&&visit(a,H,v,V0,n+1);
    return visit(h,H,v,b,n+1)&&visit(h,H,b,V0,n+1);
 }
 int run(int cat,int start,int finish){
   category=cat;
   assert(0<=start&&start<finish&&finish<=(cat?149:42));
   assert(cat==0||start>=21);
   assert(cat==1||start>=6);
   for(int j=start;j<finish;j++){
      id=j;I h=cat?U/256*j:max(U/80,U/512*j),H=cat?U/256*(j+1):U/512*(j+1);
      int n=cat?16:4;
      for(int i=0;i<n;i++)if(!visit(h,H,U/(2*n)*i,U/(2*n)*(i+1),0))return 1;
   }
   printf("PASSED category=%d [%d,%d): %lld covered %lld outside %lld parents %lld boxes %lld sweeps %lld atoms\n",cat,start,finish,passed,excluded,bad,boxes,sweeps,atoms);
   return 0;
 }
};

void run(int argc,char**argv){
   int m=argc>1?atoi(argv[1]):8,n=argc>2?atoi(argv[2]):5;
   int k=argc>3?atoi(argv[3]):6;
   I dh=U>>m,dv=U>>n;
   for(int j:vector<int>{13,18,25,40,55,65,78,82,90,100,120,150,175,250,350,400,500,550,577}){
      I h=j*U/1000,v=U*4/10;
      Box f{h,h+dh,v,v+dv,j<82};
      if(f.outside()||(argc>4&&j>atoi(argv[4])))continue;
      auto *r=new Rect{};
      bool ok=f.check(*r,k);
      printf("h=%.4f v=%.4f e=(%.6f,%.6f) cnt=%g tail=%.3f nodes=%zu %s lev=%lld d=%d B=%ld atoms=%ld\n",toD(h),toD(v),toD(f.eh),toD(f.ev),double(r->cnt)/ONE,double(r->asym)/U/ONE,r->faces.size(),ok?"ok":"miss",(long long)f.lev,r->maxdepth,r->boxes,r->atoms);fflush(stdout);delete r;
   }
}
}
#ifndef OMIT_TRI_MAIN
int main(int argc,char **argv){
 if(argc==4&&std::string(argv[1])=="broad")return cert::Batch{}.run(1,atoi(argv[2]),atoi(argv[3]));
 if(argc==4&&std::string(argv[1])=="narrow")return cert::Batch{}.run(0,atoi(argv[2]),atoi(argv[3]));
 cert::run(argc,argv);
}
#endif
