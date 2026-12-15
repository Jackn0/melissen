// Rigorous derivative comparison in the degenerating corner of the three m=4 T cores.
// Input follows core4.jsonl.gz, with exterior walls 0,1,2.  Dyadic interval arithmetic.
#include "../20261214_structure/cert/dyadic.hpp"
#include <iostream>
#include <sstream>
#include <string>
using namespace std;
using F=J<1>;
using R=array<I,7>;
using D=array<F,7>;
using Faces=array<array<int,3>,9>;
I hull(I x,I y){return I(min(x.a,y.a),max(x.b,y.b));}
void need(bool ok){if(!ok) throw runtime_error("proof did not close");}
F pos(F x){
 if(x.r.b<=0)return F(0);
 if(x.r.a>=0)return x;
 x.r.a=0;x.d[0]=hull(I(0),x.d[0]);return x;
}
const I zeroToOne(0,S);
int shape;
Faces ff;
int anchor[3];
// Radius derivatives implicit in the three angle sum equations. r[3] is fixed.
R velocities(R r,const D& z){
 I a[7][8]{};
 for(auto f:ff){
    auto [i,j,k]=f;
    if(j<3){
       F t=z[3-i-j];
       a[k][7]=4*t.d[0]/(1+sq(t.r));
       continue;
    }
    I h=i<3?root(r[j]*r[k]):root(r[i]*r[j]*r[k]/(r[i]+r[j]+r[k]));
    for(int u:f)if(u>=4)for(int v:f)if(v>=3&&v!=u){
       I g=h/(r[u]+r[v]);
       a[u][u]=a[u][u]+g;
       if(v>=4)a[u][v]=a[u][v]-g;
    }
 }
 for(int i=4;i<=6;i++){
     I invdiag=inv(a[i][i]);
     for(int k=i+1;k<=7;k++)a[i][k]=a[i][k]*invdiag;
     for(int j=i+1;j<=6;j++)for(int k=i+1;k<=7;k++)
          a[j][k]=a[j][k]-a[j][i]*a[i][k];
 }
 R v{};
 for(int i=6;i>=4;i--){
    v[i]=a[i][7];
    for(int j=i+1;j<=6;j++)v[i]=v[i]-a[i][j]*v[j];
 }
 for(int i=4;i<=6;i++)v[i]=v[i]*r[i];
 return v;
}
R init;
I slopes[2];
int leaves,deep;
void check(I c,I p,int depth){
 D z{};
 z[2]=F(c,0);z[1]=F(1)-z[2]*p;
 z[0]=(F(1)-z[1]*z[2])/(z[1]+z[2]);
 R r=init;
 for(int i=4;i<=6;i++)r[i]=init[i]+I(-S/400,S/400);
 // Enclose the solution for the whole interval 0 <= s <= c.high before refinement.
 D path{};
 path[2]=F(I(0,c.b),0);path[1]=F(1)-path[2]*p;
 path[0]=(F(1)-path[1]*path[2])/(path[1]+path[2]);
 for(int j=0;j<3;j++){
     auto v=velocities(r,path);
     for(int i=4;i<=6;i++){
        I dv=I(0,c.b)*v[i];
        if(!j)need(dv.a> -S/400&&dv.b < S/400);
        r[i]=init[i]+(j==2?c*v[i]:dv);
     }
 }
 auto v=velocities(r,z);
 D L{},X{};
 for(int i=3;i<=6;i++){X[i]=F(r[i]);X[i].d[0]=v[i];}
 for(auto [i,j,k]:ff)if(i<3&&j>=3)L[i]=L[i]+root(X[j]*X[k]);
 D U{};
 for(int i=0;i<3;i++)U[i]=L[(i+1)%3]+L[(i+2)%3]-L[i];
 F R0=X[anchor[0]]+U[0]*(F(1)-sq(z[0]))/(z[0]*I(2));
 D Y{};
 for(int i=3;i<=6;i++)Y[i]=X[i]/R0;
 bool good=true;
 I ds[2];
 for(int e=0;e<2;e++){
   F t(rat(1,e?81:100)),g=F(1)-t;
   for(int i=3;i<=6;i++)g=g-(sq(Y[i])-t);
   for(int i=0;i<2;i++){
       F q=sq(z[i]),b=q/sq(F(1)+z[i]);
       F M=(U[i]/R0)*(F(1)+Y[anchor[i]])/(z[i]*I(2)*(F(1)+q));
       need(M.r.a>=0 && M.r.b<=S && sq(q).r.a>=t.r.b && sq(b).r.a>=t.r.b);
       F l=q/sq(F(2)+z[i]),w=q/sq(F(1)+z[i]*I(2));
       // Linear minorant across the two positive-part breakpoints.
       if(shape==1)g=g+M*(sq(q)+sq(b)*I(2)-t*I(3));
       else g=g+M*(sq(q)+(sq(b)+sq(l)+sq(w))*I(2)-t*I(7));
   }
   int count=0;for(auto [i,j,k]:ff)if(j>=3){
       F x=i<3 ? F(0) : F(1)/Y[i],y=F(1)/Y[j],w=F(1)/Y[k];
       F d=x+y+w+root(x*y+y*w+w*x)*I(2);
       g=g-pos(sq(F(1)/d)-t);
       if(i<3){
           if(Y[j].r.b>S*51/100 && Y[k].r.b>S*51/100){
               need(shape!=1 && i==2); ++count;
               g=g-(F(rat(1,81))-t)*I(2);
           }
       }
   }
   need(count==(shape==1?0:1)); ds[e]=g.d[0];
   if(ds[e].a<S/1000)good=false;
 }
 if(good){
    for(int e=0;e<2;e++)slopes[e]=leaves?hull(slopes[e],ds[e]):ds[e];
    ++leaves;deep=max(deep,depth);return;
 }
 if(depth>=18){cerr<<"box "<<c.mid()<<" "<<p.mid()<<" low "<<ds[0].a/double(S)<<" "<<ds[1].a/double(S)<<endl;need(false);}
 if((p.b-p.a)>0*(c.b-c.a)){
    Z m=(p.b+p.a)/2;check(c,I(p.a,m),depth+1);check(c,I(m,p.b),depth+1);
 }else{
    Z m=(c.b+c.a)/2;check(I(c.a,m),p,depth+1);check(I(m,c.b),p,depth+1);
 }
}
int main(int argc,char**argv){
 string line;
 for(shape=0;shape<3;shape++){
    need(bool(getline(cin,line)));
    for(auto& c:line)if(c<'0'||c>'9')c=' ';
    stringstream s(line);
    for(auto& f:ff){
       for(int& i:f){need(bool(s>>i));need(i>=0&&i<=6);}
       sort(f.begin(),f.end());
       auto [i,j,k]=f;
       if(j<3)anchor[3-i-j]=k;
    }
    R a{0,0,0,rat(1,9),1,1,rat(1,4)};
    R b{0,0,0,rat(1,2),1,rat(1,2),1};
    R d{0,0,0,rat(1,9),rat(1,4),1,1};
    init=shape==0?a:shape==1?b:d;
    if(argc>1 && shape!=atoi(argv[1]))continue;
    deep=leaves=0;
    check(I(0,rat(1,1000000).b),I(0,2*S),0);
    cout<<"PASS shape "<<shape<<" leaves "<<leaves<<" depth "<<deep
        <<" derivative lower (denominator 2^36) "<<slopes[0].a<<" "<<slopes[1].a<<endl;
 }
 need(!getline(cin,line));
}

