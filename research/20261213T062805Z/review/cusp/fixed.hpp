// Integer interval operations. Overflow checks and exact post-tests after every radical guess.
#pragma once
#include <algorithm>
#include <cmath>
#include <stdexcept>
#include <cstdio>
#include <array>
using Z=long long;
using W=__int128_t;
constexpr int B=46;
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
