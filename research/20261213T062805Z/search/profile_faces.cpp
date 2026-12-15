// Independent cubic and angular evaluation for PHYSICAL.md (5).
#include "../edge/dyadic.hpp"
#include <fstream>
#include <iostream>
#include <stdexcept>
using namespace std;
constexpr int N=32;
using X=J<3>;
using Box=array<I,3>;
I H[33],slope[33],V[33],w2[37],w4[37];
I hull(I x,I y){return I(min(x.a,y.a),max(x.b,y.b));}
I fixed(Z p){return I(p,p);}
void read(){
 ifstream f("../profile/fit_542_32_20.dat");
 for(auto tab:{H,slope,V})for(int i=0;i<=N;i++){
    Z k;if(!(f>>k))throw runtime_error("missing");
    tab[i]=rat(k,1000000000);
 }
 w2[0]=rat(1,3);w4[0]=rat(1,5);
 for(int k=1;k<=36;k++){
    w2[k]=w2[k-1]*rat(2*k,2*k+3);
    w4[k]=w4[k-1]*rat(2*k+2,2*k+5);
 }
}
// h=t²/(1+t²). The coefficients of (1-h)^-1 B and (1-h)^-2 J
// in h are positive decreasing beta integrals.
pair<I,I> at(Z arg){
 if(arg<0||arg>S)throw logic_error("domain");
 I v=inv(1+sq(fixed(arg)));
 I h=1-v;
 I b(0,2*w2[36].b),j(0,2*w4[36].b);
 for(int i=35;i>=0;i--){b=w2[i]+h*b;j=w4[i]+h*j;}
 return {b*v,j*sq(v)};
}
X kernel(X x){
 auto [lo,dl]=at(x.r.a);auto [hi,dh]=at(x.r.b);
 X z(I(hi.a,lo.b));
 for(int i=0;i<3;i++)z.d[i]=-2*x.d[i]*x.r*I(dh.a,dl.b);
 return z;
}
pair<X,X> shape(X x){
 // Hermite cubic expressed about the midpoint of each grid interval.
 I a,b,da,db,u=x.r*N;
 if(u.a<0||u.b>N*S)throw logic_error("outside");
 int l=min(int(u.a/S),N-1),r=min(int(u.b/S),N-1);
 for(int i=l;i<=r;i++){
   I v=I(max(0LL,u.a-i*S),min(S,u.b-i*S))-rat(1,2);
   I c0=(H[i]+H[i+1])*rat(1,2)+(slope[i]-slope[i+1])*rat(1,8);
   I c1=(H[i+1]-H[i])*rat(3,2)-(slope[i]+slope[i+1])*rat(1,4);
   I c2=(slope[i+1]-slope[i])*rat(1,2);
   I c3=slope[i]+slope[i+1]-2*(H[i+1]-H[i]);
   I A=c0+v*c1+sq(v)*(c2+v*c3),D=c1+2*v*c2+3*sq(v)*c3;
   I T=(V[i]+V[i+1])*rat(1,2)+v*(V[i+1]-V[i]),E=V[i+1]-V[i];
   if(i==l){a=A;b=T;da=D;db=E;}
   else{a=hull(a,A);b=hull(b,T);da=hull(da,D);db=hull(db,E);}
 }
 X A(a),T(b);
 for(int i=0;i<3;i++){A.d[i]=N*da*x.d[i];T.d[i]=N*db*x.d[i];}
 return {A+x*T*6,T};
}
X check(Box b){
 X z(b[0],0),r(b[1],1),s(b[2],2),one(1);
 X g=one+sq(s)+sq(r*s);
 X y=root(g),a=r*y,t=r/y,u=t*sq(s);
 X p=a*(X(pi*rat(1,2))-angle(a)),j=kernel(t),k=kernel(u);
 auto [A,F]=shape(z);auto [B,G]=shape(z*r);auto C=shape(z*r*s).first;
 // Sum the scaled defect one corner at a time.
 return (one-p-sq(z)*p*A)+(j/g-sq(z)*(one-sq(t)*j)*B)
      +(sq(s)*k/g-sq(z)*(one-sq(u)*k)*C)
      +z*sq(z)*y*(F*r*2+G)*pi;
}
Z cut=0,leaf=0,md=0;
void recurse(Box b,int depth=0){
 md=max(md,Z(depth));
 X f=check(b);I value=f.r;
 if(value.a>=0){leaf++;return;}
 Box c=b;I g;
 double best=0;int k=-1;
 for(int i=0;i<3;i++){
    I v=b[i],d=f.d[i];Z len=v.b-v.a;
    c[i]=fixed(d.b<0?v.b:d.a>0?v.a:(v.a+v.b)/2);
    g=g+d*(v-c[i]);
    double score=double(len)*(.025+double(d.b-d.a)/S);
    if(len>1&&score>best){k=i;best=score;}
 }
 if((g+check(c).r).a>=0){leaf++;return;}
 if(depth>85||k<0)throw runtime_error("unresolved");
 cut++;I v=b[k];Z m=(v.a+v.b)/2;
 b[k]=I(v.a,m);recurse(b,depth+1);
 b[k]=I(m,v.b);recurse(b,depth+1);
}
int main(){
 read();
 for(int i=0;i<8;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)
    recurse({I(i*S/8,(i+1)*S/8),I(j*S/4,(j+1)*S/4),I(k*S/4,(k+1)*S/4)});
 if(cut+128!=leaf)throw logic_error("count");
 cout<<"PASS alternate bisections="<<cut<<" leaves="<<leaf<<" depth="<<md<<endl;
}
