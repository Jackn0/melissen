// L-parent opening pressure. Filter all t >= 1/128 using weighted chain telescoping.
#include "../../edge/dyadic.hpp"
#include <iostream>
#include <cassert>
#include <vector>
#include <algorithm>
using namespace std;
constexpr int KMAX=128;
constexpr Z BOTTOM=S/(KMAX*KMAX);
struct Pair{I k,v;};
struct Event{
 Z t,j,w;
 bool operator<(Event o)const{return t==o.t?j<o.j:t>o.t;}
};
I pos(I x){return I(max(0LL,x.a),max(0LL,x.b));}
I span(I a,I b){return I(a.a,b.b);}
I forced(I a,I b){return I(max(a.a,b.a),min(a.b,b.b));}
struct Param{
 I a,b,c,s,D,mu,x,z,w,H;
 bool shape(I X,I Z){
    x=X;z=Z;
    I X0(x.a,x.a),X1(x.b,x.b),Z0(z.a,z.a),Z1(z.b,z.b);
    w=span(Z0*(1-Z0),Z1*(1-Z1));H=root(1+sq(x)*w);
    auto cc=[](I x,I H){return 1+sq(x)-2*x*H;};
    I C=span(cc(X1,I(H.b,H.b)),cc(X0,I(H.a,H.a)));
    if(C.b<0)return false;
    c=pos(C);D=1+c;a=sq(x)*z;b=sq(x)*(1-z);
    s=forced(pos(x*(H-x)),pos((1-sq(x)-c)*rat(1,2)));
    mu=forced(D*x*H*rat(1,2),I(0,S/2));
    return true;
 }
};
struct Test:Param{
 vector<Event> e;
 Z bottom=BOTTOM;
 long long events=0,attempts=0,leaves=0,absent=0;
 int depth=0,n=4;
 Z mindiff=S;
 bool disk(Pair r,I wt=0,int mode=0){
    if(r.k.a>KMAX*S)return false;
    I u=inv(r.k);
    Z j=(mode<0)?0:(2*r.v*u*u*u).a;
    Z w=wt.a; // lower signed multiplier at the integrated tail
    I pos=sq(u);
    // w and the explicit derivative have the same sign on a tail estimate.
    assert(!w||j==0||((j>0)==(w>0)));
    e.push_back({(w<0||j<0)?pos.b:pos.a,j,w});
    return true;
 }
 void tree(Pair x,Pair y,Pair z,I w=0,int mode=0){
    if(x.k.a+y.k.a+z.k.a>KMAX*S)return;
    I s=root(x.k*y.k+z.k*(x.k+y.k));
    I ds=(x.v*(y.k+z.k)+y.v*(x.k+z.k)+z.v*(x.k+y.k))/s;
    Pair d{x.k+y.k+z.k+2*s,x.v+y.v+z.v+ds};
    if(disk(d,w,mode)){
       tree(x,y,d,w,mode);tree(x,z,d,w,mode);tree(y,z,d,w,mode);
    }
 }
 void along(I A,I B,int first,I w){
    Pair prev{};
    for(int i=first;i<=first+n;i++){
       Pair v{1+(i*i-1)*(A+B)+(i-1)*2*s,2*w*((A+B)*i+s)};
       bool at=i==first+n;
       int mode=at?(w.a>0?-1:1):0;I tail=at?w:I(0);
       if(i!=1&&!disk(v,tail,mode))break;
       if(i>first){tree({A,0},prev,v,tail,mode);tree({B,0},prev,v,tail,mode);}
       prev=v;
    }
 }
 bool test(){
    e.clear();Z hi=0;
    along(a,b,1,D*rat(1,4));
    for(I t:{a,b}){
        along(t,c,2,-D*rat(1,2));
        Pair prev{t,0};
        for(int j=1;j*j<=KMAX;j++){
           I k=t+D*(j*j)+(2*j)*(t+c+s);
           if(j==1)hi=max(hi,sq(inv(k)).b);
           I v= -D*(j*(j+1))*(D*(j*(j-1))+(4*j+2)*(t+c)+(4*j-1)*s)*rat(1,6);
           Pair r{k,v};
           if(j>1&&!disk(r))break;
           tree(prev,r,{1,mu});
           if(j>1)tree(prev,r,{c,0});
           prev=r;
        }
    }
    e.push_back({hi,0,0});e.push_back({bottom,0,0});
    sort(e.begin(),e.end());events+=e.size();
    W flat=W(2*mu.a)*S,slope=0;Z margin=S;
    for(auto r:e){
        if(r.t<bottom)break;
        if(r.t<=hi){
            W p=flat-slope*r.t+W(min(0LL,r.j))*S;
            if(p<=0)return false;
            margin=min(margin,checked(p>>B));
        }
        flat+=W(r.j)*S+W(r.w)*r.t;slope+=r.w;
    }
    mindiff=min(mindiff,margin);return true;
 }
 void visit(I X,I Z0,int level){
    attempts++;
    try { if(!shape(X,Z0)){absent++;return;}
    if(test()){leaves++;depth=max(level,depth);return;}
    } catch(std::exception &e){cerr<<"bad x="<<X.mid()<<" z="<<Z0.mid()<<" level="<<level<<" "<<e.what()<<endl;throw;}
    if(level>=38){
       cerr<<"unresolved x="<<X.mid()<<" z="<<Z0.mid()<<" a="<<a.mid()<<" b="<<b.mid()<<" c="<<c.mid()<<endl;
       throw std::runtime_error("unresolved");
    }
    if(X.b-X.a>=((Z0.b-Z0.a)/2)){
       Z m=(X.a+X.b)/2;
       visit(I(X.a,m),Z0,level+1);visit(I(m,X.b),Z0,level+1);
    }else{
       Z m=(Z0.a+Z0.b)/2;
       visit(X,I(Z0.a,m),level+1);visit(X,I(m,Z0.b),level+1);
    }
 }
};
int main(int argc,char**argv){
   Test t;
   if(argc>1)t.n=atoi(argv[1]);
   assert(t.n>=1&&t.n<=64);
   for(int i=0;i<32;i++){
      for(int j=0;j<16;j++)t.visit(I(S*i/32,S*(i+1)/32),I(S*j/32,S*(j+1)/32),0);
      cout<<"band "<<i<<" ok "<<t.leaves<<" absent "<<t.absent<<" depth "<<t.depth<<" eval "<<t.events<<" margin "<<t.mindiff<<endl;
   }
   assert(t.attempts==2*(t.leaves+t.absent)-512);
   cout<<"PASS KMAX="<<KMAX<<" n="<<t.n<<" calls="<<t.attempts<<endl;
   return 0;
}
