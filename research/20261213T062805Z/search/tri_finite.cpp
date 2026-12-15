/* Fixed-point finite-threshold verifier for all non-thin T octahedra. */
#define OMIT_TRI_MAIN
#include "tri_compact.cpp"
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
struct Finite {
 long long calls=0,ok=0,skip=0,items=0;
 int dep=0;I minval=I(1)<<60;
 Test t;
 bool box(Box& f){
   calls++;
   auto [h,H,v,VV,compact]=tie(f.h,f.H,f.v,f.VV,f.shortgamma);
   Shape m=f.point((h+H)/2,(v+VV)/2);
   Shape ah(D(R(h,H),1),D(R(v,VV)),false);
   Shape av(D(R(h,H)),D(R(v,VV),1),false);
   I x=f.upper(m.wx,ah.wx,av.wx);
   I sum=f.upper(m.wx+m.wy,ah.wx+ah.wy,av.wx+av.wy);
   I z=f.upper(m.wz,ah.wz,av.wz);
   if(x>=sum)return false;
   I k[3]={f.upper(m.kx,ah.kx,av.kx),f.upper(m.ky,ah.ky,av.ky),f.upper(m.kz,ah.kz,av.kz)};
   I gx=f.point(h,v).tri[4][2].v.l;
   I gy=f.point(h,VV).tri[5][2].v.l;
   I gz=f.point(H,v).tri[6][2].v.l;
   I coeff[3]={2*x,2*(sum-x),2*z};
   if(z<=0)return false;
   t.flat=0;t.slope=0;t.vec.clear();t.den=V(4);
   t.bottom=sq(V(1)/192).a;
   auto add=[&](Tri u,I w){
       V a=area3(u);
       t.flat+=W(2*w)*(w>0?a.a:a.b);
       t.slope+=w;
       t.expand(u,-2*w);
       if(w<0){
          I pos=sq(V(1)/u.c).b;
          if(pos<=t.bottom){t.flat+=W(w)*pos;t.slope-=w;}
          else t.vec.push_back({pos,-w});
       }
   };
   add(makeTri(0,k[0],k[1]),U);
   add(makeTri(0,k[0],k[2]),U);
   add(makeTri(0,k[1],k[2]),U);
   add(makeTri(k[0],k[1],k[2]),U);
   add(makeTri(0,U,gx),-coeff[0]);
   add(makeTri(0,U,gy),-coeff[1]);
   add(makeTri(0,U,gz),-coeff[2]);
   // Keep the Jensen gap at the first individual disk of each corner.
   I supg[3]={f.point(H,VV).tri[4][2].v.r,f.point(H,v).tri[5][2].v.r,f.point(h,v).tri[6][2].v.r};
   I infg[3]={gx,gy,gz};
   auto lower=[&](D a,D b,D c){return -f.upper(0-a,0-b,0-c);};
   I infw[3]={lower(m.wx,ah.wx,av.wx),lower(m.wy,ah.wy,av.wy),lower(m.wz,ah.wz,av.wz)};
   auto minevent=[&](I c,I e){
      if(e<=t.bottom)t.flat+=W(c)*e;
      else {t.slope+=c;t.vec.push_back({e,-c});}
   };
   for(int i=0;i<3;i++){
      I w=max(I(0),infw[i]);assert(w<=U);
      V q2=sq(V(1)/fix(infg[i]));
      I e=sq(V(1)/(fix(k[i])*fix(supg[i]))).a;
      minevent(2*U,e);minevent(2*(w-U),q2.b);minevent(-2*w,sq(q2).b);
   }
   W low=t.flat+t.slope*t.bottom;
   items+=t.vec.size();
   if(low<=0)return false;
   sort(t.vec.begin(),t.vec.end());
   I upper=U/16;
   for(auto e:t.vec){
       if(e.point>upper)break;
       low=min(low,t.flat+t.slope*e.point);
       if(low<=0)return false;
       t.flat-=W(e.coeff)*e.point;
       t.slope+=e.coeff;
   }
   low=min(low,t.flat+t.slope*upper);
   if(low<=0)return false;
   minval=min(minval,narrow(low/U));
   return true;
 }
 bool visit(I h,I H,I v,I VV,int n=0){
   Box f{h,H,v,VV,false};
   if(f.outside()){skip++;return true;}
   if(box(f)){ok++;dep=max(dep,n);return true;}
   if(n>=32){
      fprintf(stderr,"failed [%g,%g] [%g,%g]\n",toD(h),toD(H),toD(v),toD(VV));return false;
   }
   I a=(h+H)/2,b=(v+VV)/2;
   if(H-h>=mu(H,VV-v))return visit(h,a,v,VV,n+1)&&visit(a,H,v,VV,n+1);
   return visit(h,H,v,b,n+1)&&visit(h,H,b,VV,n+1);
 }
};
}
int main(){
 cert::Finite f;
 for(int i=0;i<47;i++){
    I h=U*(i+1)/80,H=(U*(i+2)+79)/80;
    for(int j=0;j<16;j++){
       if(!f.visit(h,H,U*j/32,U*(j+1)/32))return 2;
    }
    printf("cell=%d trials=%lld leaves=%lld outside=%lld depth=%d events=%lld floor=%lld\n",i,f.calls,f.ok,f.skip,f.dep,f.items,(long long)f.minval);
    fflush(stdout);
 }
 assert(f.calls+2*f.skip==2*(f.ok+f.skip)-47*16+f.skip);
 puts("PASSED T octahedron: h in [1/80,3/5], t in [1/192,1/4]");
}
