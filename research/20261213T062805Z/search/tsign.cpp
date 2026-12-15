// Incircle contact multiplier. Delta and orientation shape variables u,z,
// where v=1-u*z, w=(1-u*v)/(u+v), u<=v and w<=1.
#include "../edge/dyadic.hpp"
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
constexpr int N=400;
const I half=rat(1,2),eighth=rat(1,8),T0=rat(1,N*N);
I square4(I x){return sq(sq(x));}
I nonneg(I x){return I(max(x.a,0LL),max(x.b,0LL));}
I mincap(I x,I y){return I(min(x.a,y.a),min(x.b,y.b));}
I span(I a,I b){return I(a.a,b.b);}
I point(Z k){return I(k,k);}
struct Param{
 I u,z,v,w,mu,D;
 bool valid(I U,I Z0){
    u=U;z=Z0;
    if((u*(1+z)).a>S||((1+u)*z).a>2*S)return false;
    I y=1-u*z;
    v=I(max({y.a,u.a,((1-u)/(1+u)).a,rat(41,100).a}),y.b);
    w=mincap((1-u*v)/(u+v),1);
    mu=nonneg(half-((1-sq(u))*(1+v)*z/v)*eighth);
    I m=u*v;
    D=(m*sq(m)-2*sq(m)+sq(u)+3*m+sq(v))/((1+sq(u))*(1+sq(v)))*rat(1,4);
    return true;
 }
};
struct Linear{
 int a,b,c;
 int value()const{return a+b+c;}
 Linear operator+(Linear o)const{return {a+o.a,b+o.b,c+o.c};}
 I denom(I x)const{return a*sq(x)+b+c*x;}
 I p(I x)const{
    I l=point(x.a),h=point(x.b);
    return span(sq(l)/denom(l),sq(h)/denom(h));
 }
};
vector<Linear> ids;
void addr(Linear x,Linear y,Linear z,Linear s){
   Linear d=x+y+z+s+s;
   if(d.value()>N)return;
   assert(d.a>0&&d.b>0&&d.c>0);
   ids.push_back(d);
   addr(x,y,d,s+x+y);
   addr(x,z,d,s+x+z);
   addr(y,z,d,s+y+z);
}
struct Pair{I k,t;};
struct Event {
 Z r,j,q;
 bool operator<(const Event& o)const{return r==o.r?j<o.j:r>o.r;}
};
struct Finite:Param{
 vector<Event> events;
 Z counts=0,visited=0,passed=0,outside=0,md=0,margin=S,large=0;
 Z pending=0;
 void jump(I r,I val){
    if(r.b<T0.a)return;
    if(val.a!=0)events.push_back({val.a<0?r.b:r.a,val.a,0});
 }
 void hinge(I r,I weight){
    if(r.b<T0.a)return;
    if(weight.a!=0)events.push_back({weight.a<0?r.b:r.a,0,weight.a});
 }
 void geo(){
    // One geometric progression for every address of a side adjacent to a wedge chain.
    if(u.b<=S/8){
       I L=sq(v)*(2*u+v*(1-sq(u)))*((1+v)*z-2*v)/((1+sq(v))*(u+v))*eighth;
       for(auto h:ids){
          I a=h.p(w),b=h.p(v);
          hinge(sq(a),D*2);
          I r=(h.b*(w+v)+h.c*w*v)/h.denom(w)/h.denom(v)*(a+b);
          jump(sq(b),2*L*r);
       }
    }else{
       I a=sq(u)*(2*v+u*(1-sq(v)))/(v*(1+sq(u)))*eighth;
       I b=sq(v)*(2*u+v*(1-sq(u)))/(u*(1+sq(v)))*eighth;
       I M=square4(u+v)/(u*v*(1+sq(u))*(1+sq(v)))*eighth;
       for(auto h:ids){
          hinge(sq(h.p(w)),M*2);
          hinge(sq(h.p(u)),-a*2);
          hinge(sq(h.p(v)),-b*2);
       }
    }
 }
 void disk(Pair a){
    I r=inv(a.k);
    jump(sq(r),a.t*r*r*r);
 }
 void tree(Pair a,Pair b,Pair c){
    I x=a.k,y=b.k,z=c.k;
    I k=x+y+z;if(k.a>N*S)return;
    I s=root(x*y+y*z+z*x);
    k=k+2*s;if(k.a>N*S)return;
    I ds=a.t*((y+z)/s)+b.t*((x+z)/s)+c.t*((x+y)/s);
    Pair d{k,a.t+b.t+c.t+ds};
    disk(d);
    tree(a,b,d);tree(a,c,d);tree(b,c,d);
 }
 void side(I x){
    if(sq(x).b*N<S)return;
    I R=inv(x);
    Pair prev{0,0};
    for(int j=1;j<=20;j++){
       I B=R+(j-1),k=sq(B);
       if(k.a>N*S)break;
       I q=sq(k)*rat(1,6)+(rat(1,3)-mu)*k+R*(sq(R)-1)*B*rat(1,12);
       Pair d{k,-q};
       if(j>=2){disk(d);tree(prev,d,{0,0});}
       tree(prev,d,{1,mu});
       prev=d;
    }
 }
 bool test(){
    if(D.a<=0)return false;
    events.clear();
    geo();side(u);side(v);
    events.push_back({T0.a,0,0});
    events.push_back({S/16,0,0});
    sort(events.begin(),events.end());
    counts+=events.size();
    W f=W(D.a)*S,g=D.a;
    Z best=S;
    for(auto k:events){
       if(k.r<T0.a)break;
       if(k.r<=S/16){
          W b=f-k.r*g+W(min(0LL,k.j))*S;
          if(b<=0){pending=k.r;return false;}
          best=min(best,checked(b>>B));
       }
       f+=W(k.j)*S+W(k.q)*k.r;g+=k.q;
    }
    margin=min(best,margin);
    return true;
 }
 void visit(I U,I ZZ,int lev=0){
    visited++;md=max(md,Z(lev));
    if(!valid(U,ZZ)){outside++;return;}
    try{
       if(test()){passed++;return;}
    }catch(const overflow_error &){large++;}
    if(lev>40){
       cerr<<"deep "<<u.mid()<<" "<<v.mid()<<" "<<w.mid()<<" "<<z.mid()<<" "<<sqrt(double(pending)/S)<<endl;
       throw logic_error("unresolved");
    }
    if((U.b-U.a)*2>=ZZ.b-ZZ.a){
       Z m=(U.a+U.b)/2;
       visit(I(U.a,m),ZZ,lev+1);visit(I(m,U.b),ZZ,lev+1);
    }else{
       Z m=(ZZ.a+ZZ.b)/2;
       visit(U,I(ZZ.a,m),lev+1);visit(U,I(m,ZZ.b),lev+1);
    }
 }
};
int main(){
  addr({0,0,0},{1,0,0},{0,1,0},{0,0,1});
  cout<<"addresses "<<ids.size()<<endl;
  Finite t;
  for(Z i=0;i<32;i++){
    for(Z j=0;j<32;j++)t.visit(I(S*i/32,S*(i+1)/32),I(S*j/16,S*(j+1)/16));
    cout<<"row "<<i<<" cumulative "<<t.visited<<" margin "<<t.margin<<endl;
  }
  if(t.visited+1024!=2*(t.outside+t.passed))throw logic_error("count");
  cout<<"PASS finite calls="<<t.visited<<" positive="<<t.passed<<" exterior="<<t.outside
      <<" depth="<<t.md<<" events="<<t.counts<<" margin_units="<<t.margin<<" overflow_split="<<t.large<<endl;
  return 0;
}
