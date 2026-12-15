// W octahedral cap, all 0<t<=1/192.
#include "wedge_base.cpp"
namespace wedge {
struct Cell:Window {
 int n=0,lev=0;
 bool shortgamma=false;
 I err=0,scale=4;
 bool precheck(Rect&r){
   if(shortgamma){scale=5;r.lo=4;r.hi=14;}
   else if(a<U/8){scale=6;r.lo=7;r.hi=24;}
   auto weights0=weights(n,shortgamma);
   ShapeW x=ShapeW(D(R(a,b),1));
   auto F=x.facets(n,shortgamma);
   size_t count=F.size();assert(weights0.size()==count);
   vector<Set> outer(count);
   auto take=[&](D y){
      if(y.v.l<=0){err=U;return;}
      I top=(mu(ux(b-a),y.u.norm())+7)/8;
      err=max(err,du(top,y.v.l));
   };
   for(auto &f:F) {
      take(f[3]);take(f[0]+f[1]);take(f[0]+f[2]);take(f[1]+f[2]);
   }
   if(err>U/100)return false;
   r.err=err;
   I xx[5]={(a+b)/2,a,b,a,b};
   for(int i=0;i<5;i++){
      auto p=point(xx[i]).facets(n,shortgamma);
      r.denom[i]=V(scale);
      for(size_t j=0;j<count;j++)outer[j][i]=Box::totri(p[j]);
   }
   for(size_t j=0;j<count;j++){
      I w=weights0[j];bool good=w>0;
      I z=good?wd(w):wu(-w);
      for(int i=1;i<=M;i++)if(outer[j][i].c.b>scale*KMAX*U)return false;
      while(z>0){
         I x=z<19*ONE/10?z:ONE;
         r.expand(outer[j],good,x,x);z-=x;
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

bool check(I a,I b,int n,bool g,int dep,bool verbose=true){
   auto*r=new Rect{};Cell c{};c.a=a;c.b=b;c.n=n;c.shortgamma=g;
   bool ok=c.check(*r,dep);
   if(verbose||ok)printf("%s %lld %lld %d %d h=%.7g err=%.6g cnt=%.6g tail=%.6g max=%.5g lev=%d depth=%d boxes=%ld sweeps=%ld atoms=%ld\n",ok?"pass":"miss",(long long)a,(long long)b,n,int(g),toD(a),toD(c.err),double(r->cnt)/ONE,double(r->asym)/U/ONE,toD(r->parmax)*c.scale,c.lev,r->maxdepth,r->boxes,r->nsweeps,r->atoms);
   fflush(stdout);delete r;return ok;
}
}
long long leaves=0,parents=0;
bool run(I a,I b,int n,bool g,int d){
  if(wedge::check(a,b,n,g,g?7:5,false)){leaves++;return true;}
  if(d>=10){fprintf(stderr,"failed [%g,%g] mode=%d gamma=%d\n",toD(a),toD(b),n,int(g));return false;}
  parents++;
  I m=(a+b)/2;
  return run(a,m,n,g,d+1)&&run(m,b,n,g,d+1);
}
int main(int argc,char**argv){
  if(argc==2&&string(argv[1])=="all"){
    for(int j=6;j<41;j++)if(!run(max(U/80,U*j/512),U*(j+1)/512,0,true,0))return 1;
    for(int j=41;j<64;j++)if(!run(U*j/512,U*(j+1)/512,2,false,0))return 2;
    for(int j=16;j<32;j++)if(!run(U*j/128,U*(j+1)/128,1,false,0))return 3;
    for(int j=16;j<64;j++)if(!run(U*j/64,U*(j+1)/64,1,false,0))return 4;
    assert(leaves==122+parents);
    printf("PASSED W h=[1/80,1] leaves=%lld parents=%lld\n",leaves,parents);return 0;
  }
  int m=argc>1?atoi(argv[1]):11;
  int d=argc>2?atoi(argv[2]):6;
  int l=argc>3?atoi(argv[3]):-2;
  int g=argc>4?atoi(argv[4]):-1;
  for(int j:{13,18,23,30,40,50,60,70,75,80,85,90,100,125,160,190,250,300,400,500,600,700,800,900,990}){
    if(argc>5&&j<atoi(argv[5]))continue;
    if(argc>6&&j>atoi(argv[6]))continue;
    I a=U*j/1000,b=a+(U>>m);
    wedge::check(a,b,l==-2?j<=82?0:2:l,g==-1?j<=82:g,d);
  }
}
