/*
Integer verifier, projected side-tree part of the cuspidal octahedron.
All inequalities are decided by 64/128-bit integers. Doubles are used
only for diagnostics and a square-root guess corrected exactly.
Compiled with checks enabled, for clang++ or g++.
*/
#ifdef NDEBUG
#error "Assertions must be enabled"
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <cstdlib>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
constexpr int P=30,B=24,E=17,S=64,N=6;
constexpr I U=I(1)<<P, ONE=I(1)<<B, DS=I(1)<<E;
constexpr I KMAX=48, T=2048;
static_assert(T>=18*KMAX);
inline I narrow(W x){assert(x>=0 && x<=(W(1)<<62));return I(x);}
inline I md(I x,I y){assert(x>=0&&y>=0);return narrow((W(x)*y)>>P);}
inline I mu(I x,I y){assert(x>=0&&y>=0);return narrow((W(x)*y+U-1)>>P);}
inline I dd(I x,I y){assert(x>=0&&y>0);return narrow(W(x)*U/y);}
inline I du(I x,I y){assert(x>=0&&y>0);return narrow((W(x)*U+y-1)/y);}
inline I sd(I x){
    assert(x>=0);W y=W(x)*U;I r=sqrt(double(y));
    while(W(r)*r>y)--r;
    while(W(r+1)*(r+1)<=y)++r;
    return r;
}
inline I su(I x){return sd(x)+1;}
inline I mx(I a){return md(a,a);}
inline I ux(I a){return mu(a,a);}
inline I wd(I f){return f>>(P-B);}
inline I wu(I f){return (f+((1<<(P-B))-1))>>(P-B);}
inline double toD(I x){return double(x)/U;}
struct V{
   I a,b;
   V(I v=0):a(v*U),b(v*U){assert(v>=0&&v<10000000);}
   V(I x,I y):a(x),b(y){assert(0<=x&&x<=y);}
   friend V operator+(V x,V y){return V(x.a+y.a,x.b+y.b);}
   friend V operator*(V x,V y){return V(md(x.a,y.a),mu(x.b,y.b));}
   friend V operator/(V x,V y){return V(dd(x.a,y.b),du(x.b,y.a));}
};
V root(V x){return V(sd(x.a),su(x.b));}
V fix(I x){return V(x,x);}
V sq(V x){return x*x;}
constexpr int M=4;
struct Tri{
   V a,b,c,s;
   V k()const{return a+b+c+2*s;}
   Tri child(int i)const {
     if(i==0)return{a,b,k(),a+b+s};
     if(i==1)return{a,c,k(),a+c+s};
     return{b,c,k(),b+c+s};
   }
};
array<Tri,10> start(V a,V b,V c,V s){
 V d=a+b+c+2*s,e=c+4*(a+b+s);
 V r=root(2),x=a+2*b+2*c+2*r*s,y=2*a+b+2*c+2*r*s,z=2*a+2*b+c+2*r*s;
 return {{
   {a,c,d,a+c+s},{b,c,d,b+c+s},
   {a,d,e,a+d+a+b+s},{b,d,e,b+d+a+b+s},
   {a,c,y,s+r*(a+c)},{b,c,x,s+r*(b+c)},
   {a,z,y,r*(2*a+b+c)+3*s},{b,z,x,r*(2*b+a+c)+3*s},
   {c,y,x,r*(2*c+a+b)+3*s},{z,y,x,2*r*(a+b+c)+5*s}
 }};
}
I weight(I X,I Y){
  V x=fix(X),y=fix(Y);
  I t=(root(1+y+x*x*y)/(x*(1+y))).a+U;
  I lam=su(2*U)-U;
  auto first=[&](I v){I a=dd(v,v+lam);return U-mx(mx(a));};
  auto second=[&](I v){I a=du(v,v+U);return ux(ux(a));};
  I w=du(first(t+4*U),U-second(t+4*U));
  for(int j=3;j>=0;j--)w=first(t+j*U)+mu(second(t+j*U),w);
  assert(w<U);return w;
}
using Set=array<Tri,M+1>;
struct Atom{
   V q,u,l;
};
struct Fr{
   bool good;I wt;
   array<Atom,M> atom;
   I qlo,qhi,ulo,uhi;
};
constexpr int NB=16*(1<<N);
inline int bucket(I x){
    assert(x>=DS/16);
    int n=63-__builtin_clzll(x);
    return ((n-(E-4))<<N)+int(x>>(n-N))-(1<<N);
}
inline I point(int j){return ((I(1)<<N)+(j&((1<<N)-1)))<<((j>>N)+E-4-N);}
static_assert((1<<N)>=32);
constexpr int MAXB=(11+4)*(1<<N);
struct Slot{
    W slope=0;I flat=0,fee=0;
};
struct Hist{
    Slot e[NB+2];W base=0;
    void empty(){base=0;fill(e,e+MAXB+2,Slot{});}
    void add(I x,I wt,bool good){
       assert(x>=DS/16&&wt>=0&&wt<2*ONE);
       W der=W(wt)<<(S+2*E-B);
       W den=W(x)*x;
       W slope=good?der/den:-((der+den-1)/den);
       base+=slope;
       if(x>=T*DS)return;
       int j=bucket(x);assert(j>=0&&j<MAXB);
       e[j+1].slope-=slope;e[j+1].flat+=good?wt:-wt;
       if(!good){
          // Chord error of min(1,L^2/x^2) in the containing grid cell.
          W a=point(j),b=point(j+1);
          I fee=narrow((W(wt)*(b*b-a*a)+4*a*a-1)/(4*a*a));
          e[j].fee+=fee;
       }
    }
    void tail(I wt,I den,bool good){
       W num=W(wt)<<(S+P-B);
       base+=good?num/den:-((num+den-1)/den);
    }
    bool check(I* fees)const{
       if(base<0)return false;
       I flat=0;W slope=base,prev=base*point(0)*point(0);
       for(int j=0;j<MAXB;j++){
          I fee=e[j].fee+fees[j];assert(fee>=0);
          W bound=W(fee)<<(S+2*E-B);
          if(prev<bound)return false;
          slope+=e[j+1].slope;flat+=e[j+1].flat;
          W pos=point(j+1);
          prev=W(flat)*(W(1)<<(S+2*E-B))+slope*pos*pos;
          if(prev<bound)return false;
       }
       return true;
    }
};
struct Proj{
  V w,z,e;
};
struct Rect{
 I x,X,y,Y,err=0;
 V denom[M+1];
 int lo=10,hi=36;
 I cnt=0,parmax=0;W asym=0;
 int worst=0,maxdepth=0;
 long atoms=0,nsweeps=0,boxes=0;
 vector<Fr> faces;
 Hist h[4*M];I fees[NB+2];
 void expand(Set& S0,bool good,I wt,I cur){
    I num=max<I>(0,hi*denom[0].b-S0[0].k().b),div=(hi-lo)*denom[0].b;
    I prob=min(cur,narrow((W(num)*wt+div/2)/div));
    if(prob<cur){
        Fr F{};F.good=good;F.wt=cur-prob;F.qlo=I(1)<<62;F.ulo=F.qlo;
        cnt+=(good?1:-1)*F.wt;
        for(int j=0;j<M;j++){
          auto [a,b,c,s]=S0[j+1];
          auto &p=F.atom[j];
          p={(a+b)/denom[j+1],s/(a+b),a/(a+b)};
          F.qlo=min(F.qlo,p.q.a);F.qhi=max(F.qhi,p.q.b);
          F.ulo=min(F.ulo,p.u.a);F.uhi=max(F.uhi,p.u.b);
        }
        faces.push_back(F);
    }
    if(prob>0){
      for(int i=1;i<=M;i++)parmax=max(parmax,du(mu(du(S0[i].k().b,denom[i].a),U+err),U-err));
      for(int k=0;k<3;k++){
         Set child;
         for(int i=0;i<=M;i++)child[i]=S0[i].child(k);
         expand(child,good,wt,prob);
      }
    }
 }
 bool init(){
   I Xs[5]={(x+X)/2,x,x,X,X},Ys[5]={(y+Y)/2,y,Y,y,Y};
   array<Set,10> roots;
   for(int i=0;i<=M;i++){
      V x0=fix(Xs[i]),y0=fix(Ys[i]),b=x0*x0,a=b*y0,s=root(a*b+a+b);
      auto R=start(a,b,1,s);
      denom[i]=a+b+1+2*s;
      for(int j=0;j<10;j++)roots[j][i]=R[j];
   }
   V dx=fix(X-x),dy=fix(Y-y),XX=fix(X),YY=fix(Y);
   V eb=sq(dx)/4,ea=YY*eb;
   V es=(3*XX*YY*sq(dx)+XX*sq(1+XX*XX)*sq(dy)/4)/8;
   auto ef=start(ea,eb,0,es);
   auto take=[&](V top,V bot){err=max(err,du(top.b,bot.a));};
   take(ea+eb+2*es,denom[1]);
   for(int j=0;j<10;j++){
      auto r=roots[j][1],u=ef[j];
      take(u.a+u.b,r.a+r.b);take(u.a+u.c,r.a+r.c);
      take(u.b+u.c,r.b+r.c);take(u.s,r.s);
   }
   if(err>=U/100)return false;
   I w=wu(weight(X,Y));
   for(int j=0;j<10;j++){
       I wt=j==2||j==3?w:ONE;
       expand(roots[j],j>=4,wt,wt);
   }
   if(cnt<0 || parmax>KMAX*U)return false;
   for(int i=0;i<M;i++){
     W p=0,r=0,q=0;
     for(auto &f:faces){
       auto a=f.atom[i];
       I z=du(f.qhi,f.qlo)-U;
       // Relative loss for the convex function x^(-1/2).
       I e=du(mu(ux(z),su(U+z))*3,32*U);
       I aa=dd(U,mu(su(mu(a.q.b,U+err)),U+e));
       I bb=du(U,sd(md(a.q.a,U-err)));
       p+=W(f.wt)*(f.good?aa:-bb);
       I ee=mu(z,f.uhi-f.ulo)/4+1+du(mu(f.uhi,2*err),U-err);
       r+=W(f.wt)*((f.good?a.u.b:-a.u.a)+ee);
       q+=W(f.wt)*su(mu(f.qhi,U+err));
       if(mu(f.qhi,U+err)>2*KMAX*U)return false;
     }
     if(p<=0)return false;
     I s=sd(T*U);
     W margin=4*s*p/(3*U)-r-W(cnt)*U/2-2*q*U/s-1;
     if(i==0 || asym>margin)asym=margin;
     if(margin<=0)return false;
   }
   return true;
 }
 bool calc(I w0,I w1,I z0,I z1,I e0=0,I e1=0,I emax=U/40+1) {
   int nv=w1==w0?M:4*M;Proj dirs[4];
   for(int i=0;i<4;i++)dirs[i]={fix((i&1)?w1:w0),fix((i&2)?z1:z0),V(e0,e1)};
   for(int k=0;k<nv;k++)h[k].empty();
   fill(fees,fees+MAXB+2,0);boxes++;
   I dvar=(ux(w1-w0)+ux(z1-z0)+3)/4+ux(emax);
   for(auto &f:faces){
     I T0=su(du(T*U,f.qlo));
     int J=max<I>(15,(T0-f.ulo+3*U)/U);
     assert(J>0&&J<128);
     for(int side=0;side<2;side++){
       I Ls[16],Us[16],Bs[16],Cs[16],qs[16],qh[16];
       for(int k=0;k<nv;k++){
         auto p=f.atom[k%M];auto [w,z,e]=dirs[k/M];
         V l=side?p.l:V(U-p.l.b,U-p.l.a);
         I lo=l.a-z.b,hi=l.b-z.a;
         Ls[k]=p.u.a-w.b;
         Us[k]=p.u.b-w.a;
         Bs[k]=mx(max({I(0),lo,-hi}))-ux(e.b);
         Cs[k]=ux(max(abs(lo),abs(hi)))-mx(e.a);
         qs[k]=p.q.a;qh[k]=p.q.b;
       }
       for(int j=1;j<=J;j++){
         I lo=I(1)<<62,hi=0,F[16];
         for(int k=0;k<nv;k++){
            I L=md(qs[k],mx(j*U+Ls[k])+Bs[k]);
            I H=mu(qh[k],ux(j*U+Us[k])+Cs[k]);
            lo=min(lo,L);hi=max(hi,H);
            F[k]=f.good?(H+(I(1)<<(P-E))-1)>>(P-E):L>>(P-E);
         }
         assert(lo>0&&hi>=lo);I z=du(hi,lo)-U,wt;
         if(f.good){
            I den=mu(ux(U+err),U+(3*ux(z)+3)/4);
            wt=narrow(W(f.wt)*U/den);
         }else{
            I v=du(dvar,mx(j*U+f.ulo-w1)-ux(e1));assert(v<U);
            I den=mx(md(U-err,U-v));assert(den>0);
            wt=narrow((W(f.wt)*U+den-1)/den);
            I kink=narrow((W(wt)*z+2*U-1)/(2*U));
            if(lo<T*U){
              int m=bucket(lo>>(P-E)),n=bucket(min(T*DS,(hi>>(P-E))+1));
              assert(m>=0&&n<=MAXB);
              fees[m]+=kink;fees[n+1]-=kink;
            }
         }
         for(int k=0;k<nv;k++)h[k].add(F[k],wt,f.good);
         atoms+=nv;
       }
       I ja=(J+1)*U,a=ja+f.ulo-w1,b=ja+f.uhi-w0;
       assert(md(f.qlo,mx(a)-U/4)>T*U);
       I lo=md(f.qlo,mx(a)-U/4),hi=mu(f.qhi,ux(b)+U);
       I z=du(hi,lo)-U,den;
       if(f.good)den=mu(ux(U+err),U+(3*ux(z)+3)/4);
       else den=mx(md(U-err,U-du(dvar,mx(a)-ux(e1))));
       for(int k=0;k<nv;k++){
          I t=ja+(f.good?Us[k]:Ls[k]);assert(t>=10*U);
          I q=f.good?qh[k]:qs[k];
          I coeff,d;
          if(f.good){
             coeff=md(U-du(2*U,mx(t)),U+dd(3*U,2*t));
             d=3*mu(ux(q),mu(ux(t),t));
          }else{
             coeff=U+du(U,mx(t));I b=t-U/2;
             d=3*md(mx(q),md(mx(b),b));
          }
          I wt=narrow((W(f.wt)*coeff+(f.good?0:den-1))/den);
          h[k].tail(wt,d,f.good);
       }
     }
   }
   for(int i=1;i<=MAXB;i++)fees[i]+=fees[i-1];
   for(int k=0;k<nv;k++){nsweeps++;if(!h[k].check(fees))return false;}
   return true;
 }
 bool grid(I w0,I w1,I z0,I z1,int level,int depth){
    I low=md(z0,U-z0);
    if(low>min(ux(w1),ux(U-w0)))return true;
    if(level>=3&&calc(w0,w1,z0,z1)){maxdepth=max(level,maxdepth);return true;}
    if(level==depth){worst=level;return false;}
    I a=(w0+w1)/2,b=(z0+z1)/2;
    return grid(a,w1,z0,b,level+1,depth)&&grid(a,w1,b,z1,level+1,depth)&&
           grid(w0,a,z0,b,level+1,depth)&&grid(w0,a,b,z1,level+1,depth);
 }
 bool test(int depth=6){
   if(!init())return false;
   // Primary chain; six large addresses in a strip cell, A<20.
   if(!calc(0,0,U/2,U/2,U/2,U/2,0))return false;
   for(auto r:array<array<int,4>,6>{{{1,1,1,2},{4,4,1,4},{4,1,4,4},{9,1,9,6},{1,4,4,4},{1,9,9,6}}}){
      auto [a,b,c,k]=r;I base=2*(a+b+k);
      // Non-dyadic coordinates: enclose by a small rectangle.
      I w=(2*a+k)*U/base,z=(a+b-c)*U/base,e=U/base;
      if(!calc(w,w+1,z,z+1,e,e+1,0))return false;
   }
   return grid(U/2,U,0,U/2,1,depth)&&grid(0,U/2,0,U/2,1,depth);
 }
};
#ifndef OMIT_PROJECTED_MAIN
int main(int argc,char**argv){
 if(argc>1&&!strcmp(argv[1],"all")){
    int start=argc>2?atoi(argv[2]):0,finish=argc>3?atoi(argv[3]):512;
    assert(start>=0&&start<finish&&finish<=512);
    long count=0,boxes=0,sweeps=0,atoms=0;
    for(int j=start;j<finish;j++){
       auto visit=[&](auto& self,I x,I X,I y,I Y,int n)->bool{
          auto *r=new Rect{x,X,y,Y};
          bool ok=r->test(n==0?5:7);
          if(ok){
             printf("%d %d %lld %lld %lld %lld %zu %lld %lld %lld %.7g %d %ld %ld %ld\n",j,n,(long long)x,(long long)X,(long long)y,(long long)Y,r->faces.size(),(long long)r->err,(long long)r->cnt,(long long)r->parmax,double(r->asym)/U/ONE,r->maxdepth,r->boxes,r->nsweeps,r->atoms);fflush(stdout);
             count++;boxes+=r->boxes;sweeps+=r->nsweeps;atoms+=r->atoms;
          }
          delete r;
          if(ok)return true;
          if(n>=4){fprintf(stderr,"failed cell %d (%f,%f)\n",j,toD(X),toD(Y));return false;}
          I a=(x+X)/2,b=(y+Y)/2;
          return self(self,x,a,y,b,n+1)&&self(self,x,a,b,Y,n+1)&&self(self,a,X,y,b,n+1)&&self(self,a,X,b,Y,n+1);
       };
       I x=U/32*(j/16),y=U/16*(j%16);
       if(!visit(visit,x,x+U/32,y,y+U/16,0))return 2;
    }
    printf("PASSED %d %d: %ld leaves, %ld projection boxes, %ld sweeps, %ld atom evaluations\n",start,finish,count,boxes,sweeps,atoms);return 0;
 }
 int n=argc>1?atoi(argv[1]):5,m=argc>2?atoi(argv[2]):4;
 int d=argc>3?atoi(argv[3]):6;
 for(auto p:vector<pair<int,int>>{{32,32},{32,1},{32,16},{16,16},{16,32},{16,1},{8,21},{3,3},{1,3}}){
    I dx=U>>n,dy=U>>m;
    I X=max(dx,p.first*U/32),Y=max(dy,p.second*U/32);
    auto *b=new Rect{X-dx,X,Y-dy,Y};
    bool ok=b->test(d);
    printf("X=%.3f Y=%.3f dx=%g dy=%g cnt=%g err=%g par=%g asym=%.3f f=%zu %s depth=%d boxes=%ld sweeps=%ld atoms=%ld\n",toD(X),toD(Y),toD(dx),toD(dy),double(b->cnt)/ONE,toD(b->err),toD(b->parmax),double(b->asym)/U/ONE,b->faces.size(),ok?"ok":"miss",b->maxdepth,b->boxes,b->nsweeps,b->atoms);fflush(stdout);
    delete b;
 }
}

#endif
