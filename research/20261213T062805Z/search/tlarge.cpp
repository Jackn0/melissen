// Reproduce the continuous inequalities for the T-root fifth-radius comparison.
// All interval bounds are on 2^-36 rationals. Floating point only ranks subdivisions.
#include "../edge/dyadic.hpp"
#include <iostream>
#include <initializer_list>
using namespace std;
using F=J<4>;
using Box=array<I,4>;
const I half=rat(1,2),fifth=rat(1,5),K=rat(37,2000),pii=inv(pi),k0=pii-K;
const F one(1),two(2),zero(0);
I range(int a,int b){return I(rat(a,1000).a,rat(b,1000).b);}
I span(I a,I b){return I(min(a.a,b.a),max(a.b,b.b));}
F biggest(const F& x,const F& y){
 if(x.r.a>=y.r.b)return x;
 if(y.r.a>=x.r.b)return y;
 F z(I(max(x.r.a,y.r.a),max(x.r.b,y.r.b)));
 for(int i=0;i<4;i++)z.d[i]=span(x.d[i],y.d[i]);
 return z;
}
F smallest(const F& x,const F& y){return -biggest(-x,-y);}
F pos(const F& x){return biggest(x,zero);}
F cs(const F& h){return one/root(one+sq(h));}
F al(const F& h,const F& c){return (one+sq(h)*2)*c*rat(1,4)-h*angle(h)*pii;}
F de(const F& c){return sq(c)*c/sq(one+c)*rat(1,16);}
enum Kind {tri,bc,wall0,wall6,dual,singleB,singleC};
struct job{
 Kind kind;
 int term;
 bool outside(const Box& b)const{
    I x=b[0],u=b[1],h=b[2];
    switch(kind){
     case tri: case bc:return x.b<u.a;
     case wall0: case wall6:{
        I y=inv(x);
        if(u.a>min(x.b,y.b)||u.b<max((x*fifth).a,(y*fifth).a))return true;
        I p=kind==wall6?rat(3,5):I(0),c=inv(root(1+sq(h)));
        I a=x+u*p-h,l=y+h,high=u*rat(15,2)-h;
        I cross=2*u*(1+c)/sq(c);
        if(max(a.a,l.a)>high.b)return true;
        if(term==0&&a.b<l.a)return true;
        if(term==1&&l.b<a.a)return true;
        if(term==2&&(cross.b<max(a.a,l.a)||cross.a>high.b))return true;
        return false;
     }
     case dual:return x.a>u.b;
     case singleB: case singleC:return (sq(u)+2*x*u).a>S;
    }
    throw logic_error("kind");
 }
 F expression(const Box& b)const;
};
struct coeff{
 F P,Q,L,U;
 coeff(F h,F tau){
    F c=cs(h),B=F(k0)-al(h,c),D=de(c)*2;
    F z=one-sq(h)*rat(1,6);
    F A=tau/z*rat(1,4),a=tau/(z+sq(sq(h))*rat(3,40))*rat(1,4);
    P=smallest(B+a,B-D+a*3);
    Q=smallest(B+A,B-D+A*3);
    L=h*(B-D-A*3);
    U=h*(-B+D+A*3/(one-h));
 }
 F plus(F x)const{return P*x+L*sq(x)*half;}
};
F job::expression(const Box& b)const{
 F x(b[0],0),u(b[1],1),h(b[2],2),v(b[3],3);
 if(kind==tri){
    F tot=one+x+u,t=root(x*u/tot);
    return tot*t*k0-(angle(t)+sq(x)*angle(t/x)+sq(u)*angle(t/u))*pii+F(rat(1,2500));
 }
 if(kind==bc){
    F g=root(x*u),r=sq(g/(root(x)+root(u)));
    F Z=(x+u)*g*k0-(sq(x)*angle(g/x)+sq(u)*angle(g/u))*pii+F(rat(1,50))-pos(sq(r)-F(rat(1,25)));
    return Z-g*rat(72,1000);
 }
 if(kind==wall0||kind==wall6){
    F y=one/x,p(kind==wall6?rat(3,5):I(0));
    F k=term==0?x+u*p-h:term==1?y+h:term==2?two*u*(one+cs(h))/sq(cs(h)):u*rat(15,2)-h;
    F g=one/(x+y+two),c=cs(h);
    I k1=kind==wall6?rat(785,1000):rat(83,100);
    F Z=(x+y)*k0-(sq(x)*angle(y)+sq(y)*angle(x))*pii+sq(u)*k1-pos(sq(g)-sq(u));
    F drift=(al(h,c)-F(k0))*k-sq(u)/(c*k)*rat(1,4)+pos(de(c)*k*2-sq(u)/(c*k)*half);
    return Z+drift*2;
 }
 // x=w,u=d,h=tau,v=z or y.
 coeff W(x,h);
 F e=(x+u)/(one-x*u);
 auto loss=[](F f,F r){return (f*k0-angle(f)*pii)*(one-sq(r));};
 if(kind==dual){
    coeff D(u,h);
    F dist=e*(one-v);
    F value=W.plus(dist)+D.plus(dist)-loss(e,v)-h*(x+u)*rat(3,2)+h*rat(7,10);
    if(term==0)return value;
    F m=two/(two+x+u);
    if(term==1)return value+m*(W.P-D.Q)+sq(m)*(W.L-D.U)*half;
    return value+m*(D.P-W.Q)+sq(m)*(D.L-W.U)*half;
 }
 if(kind==singleB||kind==singleC){
    F a=kind==singleB?one/u:e;
    F dist=a*(one-v);
    F value=W.plus(dist)-loss(a,v)+dist*rat(36,1000);
    if(kind==singleC)return value+h*(term==0?rat(5,100):rat(25,100));
    F q=sq(root(one+sq(u))-u);
    for(auto j:{sq(q),sq(sq(q))})value=value+smallest(pos(j-h),j*(one-sq(v)));
    return value+h*(F(term==0?rat(99,100):rat(79,100))-x*rat(3,2));
 }
 throw logic_error("kind");
}
struct proof{
 Z cuts=0,ranges=0,slopes=0,out=0,depth=0;
 job test;
 void split(Box b,int j,int d){
   I x=b[j];Z k=(x.a+x.b)/2;
   if(k==x.a||k==x.b)throw logic_error("precision");
   cuts++;b[j]=I(x.a,k);run(b,d+1);b[j]=I(k,x.b);run(b,d+1);
 }
 void run(const Box& b,int d){
    depth=max(depth,Z(d));
    if(test.outside(b)){out++;return;}
    if(d>100){
      cerr<<"deep";
      for(I x:b)cerr<<" "<<x.mid();
      cerr<<endl;throw logic_error("depth");
    }
    if(test.kind==singleB&&b[1].b-b[1].a>S/10){split(b,1,d);return;}
    F f=test.expression(b);
    if(f.r.a>=0){ranges++;return;}
    Box mid=b;
    I z(0);double cost=-1;int j=-1;
    for(int a=0;a<4;a++){
      I x=b[a],g=f.d[a];
      Z m=g.a>=0?x.a:g.b<=0?x.b:(x.a+x.b)/2;
      mid[a]=I(m,m);
      z=z+g*(x-mid[a]);
      double complexity=double(x.b-x.a)*(.001+double(g.b-g.a)/S);
      if(complexity>cost&&x.b-x.a>1){cost=complexity;j=a;}
    }
    if((test.expression(mid).r+z).a>=0){slopes++;return;}
    if(j<0||f.r.b<0){
      for(I x:b)cerr<<" "<<x.mid();
      cerr<<" value "<<f.r.mid()<<endl;throw logic_error("refine");
    }
    split(b,j,d);
 }
 proof(job f,const Box& b):test(f){
    run(b,0);
    if(cuts+1!=out+ranges+slopes)throw logic_error("cover");
    cout<<"pass "<<f.kind<<"."<<f.term<<" cuts="<<cuts<<" outside="<<out<<" direct="<<ranges<<" slopes="<<slopes<<" depth="<<depth<<endl;
 }
};
int main(){
 I radii=range(200,1000),tau(rat(1,25).a,rat(1,16).b);
 for(auto k:{tri,bc})proof({k,0},{radii,radii,I(0),I(0)});
 for(auto k:{wall0,wall6})for(int j=0;j<=3;j++)
    proof({k,j},{range(447,2237),radii,range(0,300),I(0)});
 for(auto box:{Box{range(0,214),range(0,214),tau,range(200,860)},Box{range(0,162),range(214,272),tau,range(200,860)},Box{range(0,135),range(272,300),tau,range(200,860)}})
    for(int j=0;j<=2;j++)proof({dual,j},box);
 for(auto k:{singleB,singleC})for(int j=0;j<=1;j++)
    proof({k,j},{range(0,135),j==0?range(300,450):range(450,1000),tau,radii});
}
