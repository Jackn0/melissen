// Shared W geometry and sawtooth bounds.
#define OMIT_TRI_MAIN
#include "tri_compact.cpp"
namespace wedge {
using namespace cert;
D square(D x){return x*x;}
D power4(D x){return square(square(x));}
Q4 face(D a,D b,D c){return {a,b,c,radical(a*b+b*c+c*a)};}
struct ShapeW{
 D h,b,u,K,Y,L,omega;
 ShapeW(D h):h(h){
    b=h*h;u=h/(1+radical(1+b));
    K=4/power4(1+u);Y=square((1+h)/(1+u));
    L=(1+u*u)/(2*(1+u));
    omega=power4(1-u*u)*(2+square(1+u))*(4+power4(1+u))/(16*(1-u*u+2*u)*(square(1-u*u)+4*u*u));
 }
 D p(D x){return square(1+x*h);}
 vector<Q4> facets(int n,bool gamma){
    vector<Q4> z{face(0,Y,K),face(b,Y,Y),face(Y,Y,K)};
    if(n<0){
       z.push_back(face(0,b,Y));z.push_back(face(0,b,1));
    }else{
       for(int alt=1;alt>=0;alt--)for(int j=0;j<n+1-alt;j++){
           D r=p(j+alt*L),s=p(j+1+alt*L);
           z.push_back(face(0,r,s));z.push_back(face(b,r,s));
       }
    }
    z.push_back(gamma?face(0,1,1):Q4{0,1,1/b,1/h});
    return z;
 }
};
struct Window{
 I a,b;
 ShapeW point(I x)const{return ShapeW(D(fix(x)));}
 I weight(int n)const{
    assert(n>=0);
    I lam=point(a).L.v.r;
    I t=dd(U,b)+n*U;
    auto first=[&](I v){I x=dd(v,v+lam);return U-mx(mx(x));};
    auto second=[&](I v){I x=du(v,v+U);return ux(ux(x));};
    I w=du(first(t+4*U),U-second(t+4*U));
    for(int j=3;j>=0;j--)w=first(t+j*U)+mu(second(t+j*U),w);
    I d=du(U,t);
    return min(w,lam+(d+1)/2+(10*ux(d)+26)/27);
 }
 I omega()const{
    D f=ShapeW(D(R(a,b),1)).omega;
    return min(U,point((a+b)/2).omega.v.r+mu((b-a+1)/2,f.d.norm()));
 }
 I gamma()const{
    assert(b<=U/8);
    V x=fix(b)/fix(U-(3*b+1)/2);
    V y=x;for(int i=0;i<5;i++)y=root(y);
    return (V(13)/5*x*root(x)*y).b;
 }
 vector<I> weights(int n,bool shortgamma)const{
    vector<I> z{2*U,U,U};
    if(n<0){z.push_back(2*U);z.push_back(-2*U);}
    else{
       z.insert(z.end(),2*n,2*U);z.insert(z.end(),2*n,-2*U);
       z.insert(z.end(),2,-2*weight(n));
    }
    z.push_back(-mu(omega(),shortgamma?gamma():2*U));
    return z;
 }
};
}
