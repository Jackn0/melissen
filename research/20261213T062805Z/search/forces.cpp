/*
Incremental KKT pressure scan for greedy triangular disk packing.
Inputs are two triangle angles in degrees and a disk count. Radius of
the first disk is one; all scores concern the sum of squared radii.
This is numerical exploration only.
*/
#include <array>
#include <cmath>
#include <vector>
#include <queue>
#include <iostream>
#include <iomanip>
#include <algorithm>
#include <cassert>
using namespace std;
using Real=double;
struct V { Real x=0,y=0;
 V operator +(V b)const{return {x+b.x,y+b.y};}
 V operator -(V b)const{return {x-b.x,y-b.y};}
 V operator *(Real s)const{return {x*s,y*s};}
 Real dot(V b)const{return x*b.x+y*b.y;}
 Real len()const{return hypot(x,y);}
 Real cross(V b)const{return x*b.y-y*b.x;}
};
using Tri=array<int,3>;
struct Gap { Tri par;
 Real r;V c;
 bool operator<(const Gap& b)const{return r<b.r || (r==b.r && par<b.par);}
};
struct Node {
 Gap g;
 V dirs[3],vec;
 Real scalar=0;
 Real lambda[3]={0};
 int prev=0;
};
struct TriPack {
 V normal[3],vertex[3];
 priority_queue<Gap> pq;
 vector<Node> nodes;
 TriPack(Real a,Real b){
   a*=acos(-1)/180; b*=acos(-1)/180;
   normal[0]={0,-1};normal[1]={-sin(a),cos(a)};normal[2]={sin(b),cos(b)};
   for(int i=0;i<3;i++){
      V d=normal[(i+1)%3],e=normal[(i+2)%3];
      vertex[i]=V{e.y-d.y,d.x-e.x}*(1/d.cross(e));
   }
   pq.push({{-3,-2,-1},1,{0,0}});
 }
 void add(Tri t){
   int i=t[0],j=t[1],k=t[2]; Gap h=nodes[k].g;
   if(j<0){
     V c=vertex[5+i+j]; Real d=c.len();
     Real r=h.r*(d-1)/(d+1);
     pq.push({t,r,h.c + (c-h.c)*((h.r+r)/((c-h.c).len()))});
     return;
   }
   Gap p=nodes[j].g;
   if(i<0){
     V u=normal[-i-1];
     Real x=sqrt(p.r),y=sqrt(h.r),z=x*y/(x+y);
     V c=(p.c+u*p.r)*(y/(x+y))+(h.c+u*h.r)*(x/(x+y))-u*(z*z);
     pq.push({t,z*z,c});return;
   }
   Gap q=nodes[i].g;
   Real a=1/p.r,b=1/q.r,c=1/h.r;
   Real r=1/(a+b+c+2*sqrt(a*b+b*c+c*a));
   V u=p.c-h.c,v=q.c-h.c;
   Real H=(h.r*(h.r+p.r+r)-p.r*r), K=(h.r*(h.r+q.r+r)-q.r*r);
   V centre=h.c+V{H*v.y-K*u.y,K*u.x-H*v.x}*(1/u.cross(v));
   pq.push({t,r,centre});
 }
 void insert(){
   int n=nodes.size(); Gap g=pq.top();pq.pop();
   Node curr{}; curr.g=g;
   for(int j=0;j<3;j++){
     int k=g.par[j]; V d;
     if(k<0)d=normal[-1-k];
     else {
       d=nodes[k].g.c-g.c;
       d=d*(1/d.len());
     }
     curr.dirs[j]=d;
   }
   nodes.push_back(curr);
   for(int j=0;j<3;j++)add({g.par[j>0?0:1],g.par[j>1?1:2],n});
 }
 Real mn=1e300, mxWall=1e300, mnRadius=1e300,mnEnd=1e300;
 int idx=-1, p=-1, stage=-1;
 void eval(int k){
   int n=nodes.size();
   Node &z=nodes[k]; Real s=z.scalar; V b=z.vec;
   z.scalar=0; z.vec={};
   for(int j=0;j<3;j++){
     V u=z.dirs[j], v=z.dirs[(j+1)%3],w=z.dirs[(j+2)%3];
     Real d=(b-w*s).cross(v-w)/(u-w).cross(v-w);
     z.lambda[j]+=d;
     int t=z.g.par[j];
     if(t>=0){nodes[t].vec=nodes[t].vec+u*d;nodes[t].scalar-=d;}
     Real score=z.lambda[j]/z.g.r;
     if(score<mn){mn=score;idx=k;p=t;stage=n;}
     if(t<0)mxWall=min(mxWall,score);
     mnRadius=min(mnRadius,z.lambda[j]);
     mnEnd=min(mnEnd,z.lambda[j]/nodes.back().g.r);
   }
 }
 void scan(int N,bool online=true){
   for(int i=0;i<N;i++){
     insert();
     nodes[i].scalar=2*nodes[i].g.r;
     if(online)for(int k=i;k>=0;k=nodes[k].g.par[2])eval(k);
   }
   if(!online)for(int i=N-1;i>=0;i--)eval(i);
 }
};
int main(int argc,char**argv){
  bool online=(argc==1);double a,b;int n;
  cout<<setprecision(16)<<"a,b,n,min_rel,disk0,parent0,prefix,boundary_min_rel,min_lambda,min_lambda_by_last_r,r_N\n";
  while(cin>>a>>b>>n){
     TriPack p(a,b);p.scan(n,online);
     cout<<a<<","<<b<<","<<n<<","<<p.mn<<","<<p.idx<<","<<p.p<<","<<p.stage<<","<<p.mxWall<<","<<p.mnRadius<<","<<p.mnEnd<<","<<p.nodes.back().g.r<<"\n";
     if(p.mn<0)cerr<<"Negative trial "<<a<<" "<<b<<" "<<n<<" at "<<p.stage<<"\n";
  }
}
