#include "common.hpp"
namespace cert::pent {
struct FinitePent:Base{
 Test t;
 bool operator()(Region,const Values& s){
    if(!high(s))return false;
    lev=1;
    t.flat=t.slope=0;t.vec.clear();t.den=V(4);t.bottom=sq(V(1)/192).a;
    auto cap=[&](I value,I coeff){
       if(value<=t.bottom)t.flat+=W(coeff)*value;
       else {t.slope+=coeff;t.vec.push_back({value,-coeff});}
    };
    auto add=[&](Tri u,I w){
       V a=area3(u);
       t.flat+=W(2*w)*(w>0?a.a:a.b);
       t.slope+=w;
       t.expand(u,-2*w);
    };
    for(auto &p:shapes){
       add(makeTri(p[0]==4?0:s.k[p[0]],s.k[p[1]],s.k[p[2]]),U);
    }
    for(int i=0;i<4;i++){
       I r=sq(V(1)/fix(s.k[i])).a;
       cap(r,2*U);t.slope-=2*U;
       if(i>=3)continue;
       I h=s.t[i],w=s.w[i];
       if(h<U/20){
          // Sum over the entire sector cell no larger than 4 h^3 (q=h^2).
          V c=fix(h);
          t.flat-=W(2*w)*(4*c*c*c).b;
       }else{
          I g=dd(U,ux(h));
          add(makeTri(0,U,g),-2*w);
          I q2=sq(V(1)/fix(g)).b;
          t.slope+=2*w;cap(q2,-2*w);
       }
    }
    W z=t.flat+t.slope*t.bottom;
    fin+=t.vec.size();if(z<=0)return false;
    sort(t.vec.begin(),t.vec.end());
    for(auto e:t.vec){
       if(e.point>U/16)break;
       if(t.flat+t.slope*e.point<=0)return false;
       t.flat-=W(e.coeff)*e.point;t.slope+=e.coeff;
    }
    return t.flat+t.slope*(U/16)>0;
 }
};
}
int main(int argc,char**argv){
   assert(argc==4);
   cert::pent::FinitePent p{};
   return p.run(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]),p);
}
