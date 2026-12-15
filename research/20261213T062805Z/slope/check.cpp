// Uniform slope test on finite scales for three mutually tangent boundaries.
#include "../edge/dyadic.hpp"
#include <cmath>
#include <cstdio>
#include <iostream>
#include <vector>
using namespace std;
constexpr Z R=Z(1)<<49; // squared radius
constexpr W R2=W(R)*S*S;
constexpr int lim=30000;
int K=1024,lower=65,upper=75;
Z visits,accepted,nodes;
void need(bool ok){if(!ok) throw runtime_error("unsafe");}
I term(I x,I s){
 if(x.b==0)return 0;
 I u=x/s;
 if(u.a>=S/4){
   // division ordered to avoid the inverse of a very small x^2
   return (u-angle(u))/x/x;
 }
 I v=0,y=sq(u);
 need(y.b<=S/8);
 for(int j=14;j>=0;j--)v=rat(1,2*j+3)-y*v;
 return x/s/s/s*(v+I(-1,0));
}
struct Entry{
 Z count=0,sum=0;
 Entry& operator+=(const Entry& r){count+=r.count;sum+=r.sum;return *this;}
};
struct Shape{
 I a,b,s,d,A;
 Entry bucket[lim+1];int end;
 Shape(Z X,Z Y){
   b=sq(I(X,X));a=b*I(Y,Y);
   s=root(a*b+a+b);
   d=1+a+b+2*s;
   A=(term(a,s)+term(b,s)+term(1,s))/pi;
 }
 // At integer j: include cells of lower curvature <=j, or upper curvature <j.
 template<bool lo> void descend(I a,I b,I c,I h){
   I k=a+b+c+2*h;
   if(k.a>W(S)*end)return;
   nodes++;
   int pos=(k.a+S-1)/S;
   int after=k.b/S+1;
   if(lo){
      bucket[pos].count++;
      if(after<=end)bucket[after].sum+=R2/(W(k.b)*k.b);
   }else{
      if(after<=end)bucket[after].count++;
      bucket[pos].sum+=1+R2/(W(k.a)*k.a);
   }
   // sum and count have different cutoff conventions. For H we need
   // the count attached to the sum, kept separately in tcnt.
   int p=lo?after:pos;if(p<=end)tcnt[p]++;
   if(k.a+3*(a.a+b.a)+2*h.a<=W(S)*end)descend<lo>(a,b,k,h+a+b);
   if(k.a+3*(a.a+c.a)+2*h.a<=W(S)*end)descend<lo>(a,c,k,h+a+c);
   if(k.a+3*(c.a+b.a)+2*h.a<=W(S)*end)descend<lo>(c,b,k,h+c+b);
 }
 Z tcnt[lim+1]={};
 template<bool lo> void build(int finish){
   end=finish;
   descend<lo>(a,b,I(1),s);
   for(int i=1;i<=end;i++){bucket[i]+=bucket[i-1];tcnt[i]+=tcnt[i-1];}
 }
 W den(int j,bool lo)const{
   return (W(lo?A.b:A.a)*(R/S)-bucket[j].sum)*j*j+W(R)*tcnt[j]+R/2;
 }
};
int maxdep=0;
void check(I X,I Y,int dep){
 visits++;maxdep=max(maxdep,dep);
 bool test=X.b-X.a<=X.a/24&&Y.b-Y.a<=S/20;
 if(test){
    // allocate on heap
    auto u=new Shape(X.a,Y.a),v=new Shape(X.b,Y.b);
    int left=K*u->d.a/(4*S),right=(K*v->d.b+S-1)/S;
    need(left>0&&right<lim);
    u->build<true>(right);
    v->build<false>(right);
    bool good=true;
    for(int i=left;i<right;i++){
       W lhs=W(2*v->bucket[i].count+1)*R*100,rhs=W(2*u->bucket[i+1].count+1)*R*100;
       if(lhs<lower*u->den(i+1,true)||rhs>upper*v->den(i,false)){
          if(dep>=36)cerr<<"bad "<<i<<" "<<X.mid()<<" "<<Y.mid()<<" "<<double(lhs)/double(u->den(i+1,true))<<" "<<double(rhs)/double(v->den(i,false))<<endl;
          good=false;break;
       }
    }
    delete u;delete v;
    if(good){accepted++;return;}
 }
 need(dep<36);
 if(W(X.b-X.a)*S>=W(Y.b-Y.a)*X.a){
    Z mid=(X.a+X.b)/2;
    check(I(X.a,mid),Y,dep+1);
    check(I(mid,X.b),Y,dep+1);
 }else{
    Z mid=(Y.a+Y.b)/2;
    check(X,I(Y.a,mid),dep+1);
    check(X,I(mid,Y.b),dep+1);
 }
}
int main(int argc,char**argv){
 if(argc>=4){K=atoi(argv[1]);lower=atoi(argv[2]);upper=atoi(argv[3]);}
 int l=argc>=5?atoi(argv[4]):0;
 int h=argc>=6?atoi(argv[5]):8;
 for(int i=l;i<h;i++){
   check(I(S>>(i+1),S>>i),I(0,S),0);
   cout<<"ok "<<i<<" "<<visits<<" "<<accepted<<" "<<nodes<<" "<<maxdep<<endl;
 }
}

