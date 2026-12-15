// P core in the triangle. u=v-d, j=(2v-1)/u. Fixed-point cert::D.
#define OMIT_TRI_MAIN
#include "../search/tri_compact.cpp"
namespace cert {
V g3(V x){
   if(x.a<=3*U)return gterm(x);
   V r=fix(x.a);
   Z angle=pi4+pi4-alt(V(1)/r);
   V val=pos(signedV(r)-angle)/sq(r);
   I e=(x.b-x.a+2)/3;
   return V(max(I(0),val.a-e),val.b+e);
}
V area3(Tri t){
   return (g3(t.a/t.s)+g3(t.b/t.s)+g3(t.c/t.s))/(sq(t.s)*pi);
}
Tri makeTri(I a,I b,I c){
   V x=fix(a),y=fix(b),z=fix(c);
   return {x,y,z,root(x*y+y*z+z*x)};
}
}
#include <ctime>
#include <stdexcept>
namespace cert::pent {
D sqr(D x){return x*x;}
D twice(D x){return 2*x;}
struct Retry{};
struct Form{
   D d,v,M,K,ell[3],k[4],r[4],t[3],w[3];
   Form(D u,D j){
     v=(1+u*j)/2;d=v-u;
     M=1-sqr(d);K=M+sqr(v);
     D h=v/(2-v);
     r[0]=h*(1+d)/(1-d);
     r[1]=h*(1-d)/(1+d);
     r[2]=M/(v*(2-v)*K);
     r[3]=h*M/K;
     for(int i=0;i<4;i++){
         if(r[i].v.l<=0)throw Retry{};
         k[i]=1/r[i];
     }
     auto g=2/((2-v)*radical(K));
     ell[0]=(1-(1-j)*u)*g;ell[1]=u*g;ell[2]=(1-v)*g;
     for(int i=0;i<3;i++){
        auto y=1-r[i],a=sqr(y)+sqr(ell[i]);
        if(a.v.l<=0)throw Retry{};
        auto e=radical(a);
        if((y+e).v.l<=0)throw Retry{};
        t[i]=ell[i]/(y+e);
        w[i]=(1+r[i])*sqr(y+e)/(4*e);
     }
   }
};
struct Region{
 I l,h,a,b;
 I c()const{return (l+h)/2;}
 I d()const{return (a+b)/2;}
 bool outside()const{
    if(mu(h,2*U-a)<U)return false;
    return md(l,2*U-b)>U;
 }
 I upper(D m,D x,D y)const{return m.v.r+mu((h-l+1)/2,x.d.norm())+mu((b-a+1)/2,y.d.norm());}
 I lower(D m,D x,D y)const{return -upper(0-m,0-x,0-y);}
 bool bisect(Region& r,Region& s)const{
    r=s=*this;
    if(h-l>mu(b-a,h)){
       if(h-l<2)return false;
       r.h=s.l=c();
    }else{
       if(b-a<2)return false;
       r.b=s.a=d();
    }
    return true;
 }
};
struct Values{
   Form m,x,y;
   I k[4],w[3],t[3],low[3],Wlo[3];
   bool out=false;
   Values(Region f):
      m(D(fix(f.c())),D(fix(f.d()))),x(D(R(f.l,f.h),1),D(R(f.a,f.b))),y(D(R(f.l,f.h)),D(R(f.a,f.b),1)){
      for(int i=0;i<4;i++){
         k[i]=f.upper(m.k[i],x.k[i],y.k[i]);
         if(k[i]<U){out=true;return;}
         if(i<3){
            w[i]=min(U,f.upper(m.w[i],x.w[i],y.w[i]));
            Wlo[i]=max(I(0),f.lower(m.w[i],x.w[i],y.w[i]));
            t[i]=min(U,f.upper(m.t[i],x.t[i],y.t[i]));
            low[i]=max(I(0),f.lower(m.t[i],x.t[i],y.t[i]));
            if(t[i]<0||w[i]<=0||Wlo[i]>U||low[i]>U){out=true;return;}
         }
      }
   }
};
const int shapes[6][3]={{4,0,2},{4,1,2},{4,0,3},{4,1,3},{0,2,3},{1,2,3}};
struct Base{
   long long nodes=0,done=0,skipped=0,fin=0;int depth=0,lev=0;
   bool high(const Values&s){
      V e=fix(U/16);
      I cost=0;
      for(int i=0;i<4;i++){
          I q2=sq(V(max(I(0),s.x.r[i].v.l),s.x.r[i].v.r)).b;
          I add=max(I(0),q2-e.a);
          if(i<3)add=min(add,mu(U-e.a,U-s.Wlo[i]));
          cost+=add;
      }
      return cost<=U-e.a;
   }
   template<class Func>bool walk(Region f,Func& fun,int dep=0){
      nodes++;depth=max(dep,depth);lev=0;
      if(f.outside()){skipped++;return true;}
      try{
         Values s(f);
         if(s.out){skipped++;return true;}
         if(fun(f,s)){
            done++;return true;
         }
      }catch(Retry&){}
      Region r,t;
      if(dep>=42||!f.bisect(r,t)){
         printf("failed %.10f %.10f %.10f %.10f level %d\n",toD(f.l),toD(f.h),toD(f.a),toD(f.b),lev);return false;
      }
      return walk(r,fun,dep+1)&&walk(t,fun,dep+1);
   }
   template<class Func>int run(int i,int j,int n,Func& func){
      assert(n>=1&&i>=0&&j<=n&&i<j);
      for(;i<j;i++){
         for(int h=0;h<12;h++){
             Region f{max(U/1024,i*U/n),((i+1)*U+n-1)/n,h*U/12,((h+1)*U+11)/12};
             if(f.h<=f.l)continue;
             if(!walk(f,func))return 1;
         }
         printf("passed %d/%d boxes %lld done %lld skip %lld iterations %lld depth %d sec %.2f\n",i+1,n,nodes,done,skipped,fin,depth,double(clock())/CLOCKS_PER_SEC);fflush(stdout);
      }
      return 0;
   }
};
}
