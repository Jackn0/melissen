#include "../edge/dyadic.hpp"
#include <iostream>
using namespace std;
using Vec=array<I,5>;
const I d=root(3), C=inv(2*pi/(3*d)-1);
I ff(Z u){
  I y(u,u);
  return 1+C*(y-2*angle(d*y/(2-y))/d);
}
I th(Z u,Z v){
  return pi*rat(1,2)-angle(root((1+sq(I(u,u)))*(1+sq(I(v,v)))-1));
}
I pos(I x){return I(max(Z(0),x.a),max(Z(0),x.b));}
long long boxes=0,skip=0,leaves=0;
int deep=0;
void check(int n,Vec u,int depth) {
 boxes++;deep=max(deep,depth);
 if(n==4 && u[0].b<=S/8 && u[2].b<=S/8 && u[1].a>=S*7/8 && u[3].a>=S*7/8){leaves++;return;}
 I a=0,q=0;
 Vec g{};
 for(int j=0;j<n;j++){
    if(u[0].a>u[j].b){skip++;return;}
    a=a+th(u[j].b,u[(j+1)%n].b);
    g[j]=ff(u[j].a);
    q=q+g[j];
 }
 if(a.a>pi.b){skip++;return;}
 for(int j=0;j<n;j++)q=q+pos(1-g[j]-g[(j+1)%n])*rat(3,10);
 if(q.b<=2*S){leaves++;return;}
 if(depth>86){
   cerr<<"unresolved "<<n<<" score "<<q.mid()<<" angles "<<a.mid();
   for(int j=0;j<n;j++)cerr<<" "<<u[j].mid();
   cerr<<endl;throw logic_error("unproved");
 }
 int k=0;
 for(int j=1;j<n;j++)if(u[j].b-u[j].a>u[k].b-u[k].a)k=j;
 Z r=u[k].b,m=(u[k].a+u[k].b)/2;
 if(m==u[k].a)throw logic_error("precision");
 u[k].b=m;check(n,u,depth+1);
 u[k]=I(m,r);check(n,u,depth+1);
}
int main(){
 for(int n:{4,5}){
   Vec u;for(auto &x:u)x=I(0,S);
   boxes=skip=leaves=0;deep=0;
   check(n,u,0);
   cout<<n<<" boxes "<<boxes<<" excluded "<<skip<<" proved "<<leaves<<" depth "<<deep<<endl;
 }
}
