// Integer interval operations. Overflow checks and exact post-tests after every radical guess.
#pragma once
#include <algorithm>
#include <cmath>
#include <stdexcept>
#include <cstdio>
#include <array>
using Z=long long;
using W=__int128_t;
constexpr int B=42;
constexpr Z S=Z(1)<<B, LIMIT=Z(1)<<60;
static_assert((W(-1)>>B)==-1,"signed arithmetic shift required");
inline Z checked(W x){
 if(x>=LIMIT||x<=-LIMIT)throw std::overflow_error("large interval");
 return (Z)x;
}
inline Z low(W x){return checked(x>>B);}
inline Z high(W x){return -low(-x);}
struct I {
 Z a,b;
 I():a(0),b(0){}
 I(int n):a(checked(W(n)*S)),b(a){}
 I(Z l,Z h):a(l),b(h){if(l<=-LIMIT||h>=LIMIT||l>h)throw std::overflow_error("interval");}
 double mid()const{return (a+b)*(.5/S);}
};
inline I rat(Z n,Z d){
 if(d<=0)throw std::runtime_error("den");
 if(n>=0)return I(checked(W(n)*S/d),checked((W(n)*S+d-1)/d));
 I v=rat(-n,d);return I(-v.b,-v.a);
}
inline I operator-(I x){return I(-x.b,-x.a);}
inline I operator+(I x,I y){return I(x.a+y.a,x.b+y.b);}
inline I operator-(I x,I y){return I(x.a-y.b,x.b-y.a);}
inline I operator*(I x,I y){
 W a=W(x.a)*y.a,b=W(x.a)*y.b,c=W(x.b)*y.a,d=W(x.b)*y.b;
 return I(low(std::min(std::min(a,b),std::min(c,d))),high(std::max(std::max(a,b),std::max(c,d))));
}
inline I operator*(I x,int n){return n>=0 ? I(checked(W(x.a)*n),checked(W(x.b)*n)):I(checked(W(x.b)*n),checked(W(x.a)*n));}
inline I operator*(int n,I x){return x*n;}
inline I inv(I x){
 if(x.a<=0)throw std::runtime_error("inverse");
 return I(checked(W(S)*S/x.b),checked((W(S)*S+x.a-1)/x.a));
}
inline I operator/(I a,I b){return a*inv(b);}
inline I sq(I x){
 if(x.a>=0||x.b<=0)return x*x;
 return I(0,high(std::max(W(x.a)*x.a,W(x.b)*x.b)));
}
inline Z isqrt(Z n){
 if(n<0)throw std::runtime_error("sqrt");
 W x=W(n)*S;
 Z g=(Z)std::sqrt(double(x));
 if(W(g)*g>x)--g;
 if(W(g+1)*(g+1)<=x)++g;
 if(!(g>=0&&W(g)*g<=x&&W(g+1)*(g+1)>x))throw std::runtime_error("radical check");
 return g;
}
inline I root(I x){return I(isqrt(x.a),isqrt(x.b)+1);}
inline I small_atan(I x){
 if(x.a<0||x.b>S/2)throw std::runtime_error("atan radius");
 I z=x,s=x,h=sq(x);
 for(int k=3;k<55;k+=2){
    z=-z*h;
    if(z.a>=-4*k&&z.b<=4*k)return s+I(-4,4);
    s=s+I(z.a/k-1,z.b/k+1);
 }
 throw std::runtime_error("atan order");
}
inline const I pi=4*(small_atan(rat(1,2))+small_atan(rat(1,3)));
inline I at_pt(Z n){
 if(n<0)throw std::runtime_error("negative atan");
 if(n==S)return pi*rat(1,4);
 I x(n,n);
 bool big=n>S;
 if(big)x=inv(x);
 I y=x.b<=S/2?small_atan(x):pi*rat(1,4)-small_atan((1-x)/(1+x));
 return big?pi*rat(1,2)-y:y;
}
inline I angle(I x){return I(at_pt(x.a).a,at_pt(x.b).b);}
template<int D> struct J {
 I r;
 std::array<I,D> d;
 J(){}
 J(int v):r(v){}
 J(I v):r(v){}
 J(I v,int i):r(v){if(i<D)d[i]=1;}
};
template<int N> inline J<N> operator+(J<N> x,const J<N>&y){x.r=x.r+y.r;for(int i=0;i<N;i++)x.d[i]=x.d[i]+y.d[i];return x;}
template<int N> inline J<N> operator-(J<N> x,const J<N>&y){x.r=x.r-y.r;for(int i=0;i<N;i++)x.d[i]=x.d[i]-y.d[i];return x;}
template<int N> inline J<N> operator-(J<N> x){x.r=-x.r;for(int i=0;i<N;i++)x.d[i]=-x.d[i];return x;}
template<int N> inline J<N> operator*(const J<N>&x,const J<N>&y){
 J<N> z(x.r*y.r);for(int i=0;i<N;i++)z.d[i]=x.d[i]*y.r+x.r*y.d[i];return z;
}
template<int N> inline J<N> operator*(J<N>x,I c){x.r=x.r*c;for(int i=0;i<N;i++)x.d[i]=x.d[i]*c;return x;}
template<int N> inline J<N> operator/(const J<N>&x,const J<N>&y){
 I v=inv(y.r);
 J<N> z(x.r*v);for(int i=0;i<N;i++)z.d[i]=(x.d[i]-z.r*y.d[i])*v;return z;
}
template<int N> inline J<N> sq(const J<N>&x){
 J<N> z(sq(x.r));for(int i=0;i<N;i++)z.d[i]=(2*x.r)*x.d[i];return z;
}
template<int N> inline J<N> root(const J<N>&x){
 J<N> z(root(x.r));I v=inv(2*z.r);
 for(int i=0;i<N;i++)z.d[i]=v*x.d[i];return z;
}
template<int N> inline J<N> angle(const J<N>&x){
 J<N> z(angle(x.r));I v=inv(1+sq(x.r));
 for(int i=0;i<N;i++)z.d[i]=v*x.d[i];return z;
}

