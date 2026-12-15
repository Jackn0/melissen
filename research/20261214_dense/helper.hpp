/* Auxiliary inequalities for E and for opening one contact next to a unit pair. */
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wreturn-type"
#define main not_used_main
#include "../20261213T062805Z/search/octa_finite.cpp"
#undef main
#pragma clang diagnostic pop
int SCALE=4;
struct Item {
 bool plus;
 V mass;
 Tri tri;
 Item(bool plus,V w,V a,V b,V c):plus(plus),mass(w),tri{a,b,c,root(a*b+a*c+b*c)}{}
};
bool projected(const vector<Item>& items,int lo=10,int hi=36,int depth=6){
 auto *r=new Rect{};
 r->lo=lo;r->hi=hi;
 for(auto& u:r->denom)u=V(SCALE);
 for(auto &s:items){
   assert(s.tri.c.b<=KMAX*SCALE*U&&s.tri.a.b<=s.tri.b.b&&s.tri.b.b<=s.tri.c.b);
   Set t;t.fill(s.tri);
   I w=s.plus?wd(s.mass.a):wu(s.mass.b);
   r->expand(t,s.plus,w,w);
 }
 bool ok=r->cnt>=0&&r->parmax<=KMAX*U;
 W p=0,v=0,q=0;
 for(auto &f:r->faces){
    auto x=f.atom[0];
    p+=W(f.wt)*(f.good?dd(U,su(x.q.b)):-du(U,sd(x.q.a)));
    v+=W(f.wt)*(f.good?x.u.b:-x.u.a);
    q+=W(f.wt)*su(x.q.b);
    ok=ok&&x.q.b<=2*KMAX*U;
 }
 I s=sd(T*U);
 W lower=4*s*p/(3*U)-v-W(r->cnt)*U/2-2*q*U/s-1;
 ok=ok&&p>0&&lower>0;
 bool primary=ok&&r->calc(0,0,U/2,U/2,U/2,U/2,0);
 bool large=primary;
 for(auto row:array<array<int,4>,6>{{{1,1,1,2},{4,4,1,4},{4,1,4,4},{9,1,9,6},{1,4,4,4},{1,9,9,6}}}){
    auto [a,b,c,k]=row;I base=2*(a+b+k);
    I w=(2*a+k)*U/base,z=(a+b-c)*U/base,e=U/base;
    large=large&&r->calc(w,w+1,z,z+1,e,e+1,0);
 }
 bool rest=large&&r->grid(U/2,U,0,U/2,1,depth)&&r->grid(0,U/2,0,U/2,1,depth);
 printf("lo=%d hi=%d cnt=%g par=%g tail=%g faces=%zu p=%d l=%d r=%d maxd=%d boxes=%ld atoms=%ld\n",lo,hi,double(r->cnt)/ONE,toD(r->parmax),double(lower)/ONE/U,r->faces.size(),primary,large,rest,r->maxdepth,r->boxes,r->atoms);fflush(stdout);
 delete r;return rest;
}
bool finite_check(const vector<Item>& v,V end){
 Test t;t.bottom=sq(V(1)/(KMAX*SCALE)).a;t.den=V(SCALE);
 t.flat=0;t.slope=0;
 for(auto &s:v){
   V a=area(s.tri);
   I mass=s.plus?s.mass.a:-s.mass.b;
   t.flat+=W(2*mass)*(s.plus?a.a:a.b);
   t.slope+=mass;
   t.expand(s.tri,-2*mass);
 }
 sort(t.vec.begin(),t.vec.end());
 W cur=t.flat+t.slope*t.bottom;
 I upper=sq(end).b;
 for(auto e:t.vec){
    if(e.point>upper)break;
    cur=min(cur,t.flat+t.slope*e.point);
    t.flat-=W(e.coeff)*e.point;t.slope+=e.coeff;
 }
 cur=min(cur,t.flat+t.slope*upper);
 printf("finite events=%zu lower=%g\n",t.vec.size(),double(cur)/U/U);
 return cur>0;
}
