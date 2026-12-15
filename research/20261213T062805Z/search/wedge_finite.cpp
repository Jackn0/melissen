// Octahedral W for all 1/192 <= t <= 1/4.
#include "wedge_base.cpp"
namespace wedge {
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
struct Finite{
 Test t;
 I trials=0,leaves=0,events=0,dep=0,floor=I(1)<<60;
 bool box(Window w,int n){
    trials++;
    auto F=ShapeW(D(R(w.a,w.b),1)).facets(n,false);
    auto G=w.point((w.a+w.b)/2).facets(n,false);
    auto W1=w.weights(n,false);
    t.den=V(4);t.vec.clear();t.flat=0;t.slope=0;
    t.bottom=sq(V(1)/192).a;
    for(size_t j=0;j<F.size();j++){
       I wt=W1[j];bool good=wt>0;
       I q[3];
       for(int i=0;i<3;i++){
          I d=mu((w.b-w.a+1)/2,F[j][i].d.norm());
          q[i]=good?G[j][i].v.r+d:G[j][i].v.l-d;
          if(q[i]<0)return false;
       }
       Tri u=makeTri(q[0],q[1],q[2]);
       V h=area3(u);
       t.flat+=W(2*wt)*(good?h.a:h.b);t.slope+=wt;
       t.expand(u,-2*wt);
       if(j+1==F.size()){
          assert(!good);
          I p=sq(V(1)/u.c).b;
          if(p<=t.bottom){t.flat+=W(wt)*p;t.slope-=wt;}
          else t.vec.push_back({p,-wt});
       }
    }
    events+=t.vec.size();
    W low=t.flat+t.slope*t.bottom;
    if(low<=0)return false;
    sort(t.vec.begin(),t.vec.end());
    for(auto x:t.vec){
       if(x.point>U/16)break;
       low=min(low,t.flat+t.slope*x.point);
       if(low<=0)return false;
       t.flat-=W(x.coeff)*x.point;t.slope+=x.coeff;
    }
    low=min(low,t.flat+t.slope*(U/16));
    if(low<=0)return false;
    floor=min(floor,narrow(low/U));return true;
 }
 bool rec(I a,I b,int n,int d=0){
    if(box(Window{a,b},n)){leaves++;dep=max(dep,I(d));return true;}
    if(d>=20){fprintf(stderr,"miss a=%g b=%g method=%d\n",toD(a),toD(b),n);return false;}
    I m=(a+b)/2;
    return rec(a,m,n,d+1)&&rec(m,b,n,d+1);
 }
};
}
int main(){
  wedge::Finite f;
  for(int i=1;i<80;i++){
    I a=U*i/80,b=(U*(i+1)+79)/80;
    int n=i<16?0:-1;
    if(!f.rec(a,b,n))return 1;
    printf("hnum=%d method=%d leaves=%lld trials=%lld depth=%lld events=%lld minimum=%lld\n",i,n,(long long)f.leaves,(long long)f.trials,(long long)f.dep,(long long)f.events,(long long)f.floor);fflush(stdout);
  }
  assert(f.trials==2*f.leaves-79);
  puts("PASSED W octahedron for h in [1/80,1], t in [1/192,1/4]");
}
