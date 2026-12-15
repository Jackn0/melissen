// Four coefficient enclosures and the face radical S.
#include <iostream>
using Lin = array<V,4>;
using Ind = array<int,3>;
struct Map {
 int m=0,idx=0,n=0,ng=0;
 I lam=0;
 vector<Ind> f;
 vector<Lin> h,rad;
 bool read(){
   if(!(cin>>m>>idx))return false;
   f.resize(2*m+1);h.resize(m+3);rad.resize(2*m+1);
   h[0]={1,0,0,0};h[1]={0,1,0,0};h[2]={0,0,1,0};
   for(auto &v:f)for(auto &x:v){cin>>x;assert(0<=x&&x<m+3);}
   assert((f[0]==Ind{0,1,3}));
   for(int i=3;i<m+3;i++)for(auto &c:h[i]){
      I x,y;cin>>x>>y;assert(cin);c=V(x,y);
   }
   I p=(h[3][3].b+1)/2;
   assert(p>=U);n=int(p/U);lam=p-n*U;
   ng=2*(n+(lam>0));
   for(int i=1;i<=2*m;i++){
      auto [x,y,z]=f[i];
      auto &a=h[x],&b=h[y],&c=h[z],&d=rad[i];
      for(int j=0;j<=2;j++)d[j]=root(a[j]*b[j]+b[j]*c[j]+c[j]*a[j]);
      d[3]=(a[3]*(b[2]+c[2])+b[3]*(c[2]+a[2])+c[3]*(a[2]+b[2]))/(2*d[2]);
   }
   return true;
 }
} map0;
vector<Tri> start(V a,V b,V c,V s){
    auto val=[&](Lin t){return a*t[0]+b*t[1]+c*t[2]+s*t[3];};
    vector<Tri> out;
    V d=c;
    for(int i=1;i<=map0.ng/2;i++){
      V e=c+i*i*(a+b)+2*i*s;
      for(V l:{a,b})out.push_back({l,d,e,l+d+(i-1)*(a+b)+s});
      d=e;
    }
    vector<V> vals;
    for(auto k:map0.h)vals.push_back(val(k));
    for(int i=1;i<=2*map0.m;i++){
       auto [x,y,z]=map0.f[i];out.push_back({vals[x],vals[y],vals[z],val(map0.rad[i])});
    }
    return out;
}
void permute_center(array<Tri,M+1>&r){
    // Any order is admissible. Frozen across the whole rectangle.
    if(r[0].a.a>r[0].b.a)for(auto &v:r)swap(v.a,v.b);
    if(r[0].b.a>r[0].c.a)for(auto &v:r)swap(v.b,v.c);
    if(r[0].a.a>r[0].b.a)for(auto &v:r)swap(v.a,v.b);
}
