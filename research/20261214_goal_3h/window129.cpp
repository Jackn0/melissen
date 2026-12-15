// Integer certificate for mixed threshold inequalities.  Units: t=1, wall span=2K.
#include "../20261214_structure/cert/dyadic.hpp"
#include <iostream>
#include <set>
using namespace std;
using F=J<3>;
using Box=array<I,3>;
const F unit(1);
const I pinv=inv(pi),half=rat(1,2),quarter=rat(1,4);
I R,T4,T9,g4,g9,lambda,bwall,coef,alphaA,constH;
F pos(F x){
 if(x.r.b<=0)return F(0);
 if(x.r.a>=0)return x;
 x.r.a=0;
 for(auto &d:x.d)d=I(min(Z(0),d.a),max(Z(0),d.b));
 return x;
}
F descendants(const F&a,const F&b,const F&c,const F&s){
 F d=a+b+c+s*I(2);
 if(d.r.a>=S)return F(0);
 F v=sq(unit/d);
 F p=pos(v-unit)-pos(v-F(T9))*g9;
 p=p-pos(v-F(T4))*g4;
 for(int i=0;i<3;i++){
  const F&x=i==0?a:i==1?b:c;
  const F&y=i==0?b:i==1?c:a;
  if(d.r.a+3*(x.r.a+y.r.a)+2*s.r.a<S)p=p+descendants(x,y,d,x+y+s);
 }
 return p;
}
F charge(const F&r){
 return pos(F(T4)-sq(r))*g4+pos(F(T9)-sq(r))*g9;
}
F face(const Box& box,bool wall){
 F a(box[0],0),b(box[1],1),c(box[2],2);
 F h=wall?root(a*b):root(a*b*c/(a+b+c));
 F A,ang,G;
 for(int i=0;i<(wall?2:3);i++){
   const F&r=i==0?a:i==1?b:c;
   F u=angle(h/r);
   I d=h.r-r.r*u.r;
   A.r=A.r+d*r.r;
   A.d[i]=2*d;
   F v=root(root(r))*lambda;
   ang=ang+u*(charge(r)-v)*pinv;
   if(i>0||wall) ang=ang+v*quarter;
 }
 F C=descendants(unit/a,unit/b,wall?F(0):unit/c,unit/h);
 G=A*alphaA+F(constH)-C+ang-h*(a+b+c)*coef;
 if(wall)G=G-h*bwall;
 return G-F(rat(1,100000));
}
Z cuts,outside,ranges,slopes,md;
bool pass(F f,const Box& box,bool wall){
 if(f.r.a>=0){ranges++;return true;}
 Box mid=box;
 I z(0);
 for(int i=0;i<3;i++){
   I v=box[i],d=f.d[i];
   Z m=d.a>=0?v.a:d.b<=0?v.b:(v.a+v.b)/2;
   mid[i]=I(m,m);
   z=z+d*(v-mid[i]);
 }
 if((face(mid,wall).r+z).a>=0){slopes++;return true;}
 return false;
}
void split(Box box,int j,bool wall,int lev);
void run(Box box,bool wall,int lev=0){
 md=max(md,Z(lev));
 I a=box[0],b=box[1],c=box[2];
 if(a.b<b.a||b.b<c.a){outside++;return;}
 for(int j=0;j<3;j++)if(box[j].b>2*box[j].a){
   split(box,j,wall,lev);return;
 }
 if(!wall && (4*(a/R)*(b/R)*(c/R)-sq((a+b-a*b/R)/R)).a>0){outside++;return;}
 F f=face(box,wall);
 if(pass(f,box,wall))return;
 if(lev>80||f.r.b<0){
   for(auto v:box)cout<<double(v.a)/S<<".."<<double(v.b)/S<<" ";
   cout<<" fail "<<f.r.mid()<<" boxdepth "<<lev<<endl;
   throw runtime_error("failed");
 }
 double best=0;int j=-1;
 for(int i=0;i<3;i++){
   Z width=box[i].b-box[i].a;
   double cost=width*(.001+double(f.d[i].b-f.d[i].a)/S);
   if(width>1&&cost>best){j=i;best=cost;}
 }
 if(j<0)throw runtime_error("precision");
 split(box,j,wall,lev);
}
void split(Box box,int j,bool wall,int lev){
 I v=box[j];
 Z w=(v.a+v.b)/2;
 cuts++;
 box[j]=I(v.a,w);run(box,wall,lev+1);
 box[j]=I(w,v.b);run(box,wall,lev+1);
}
int main(){
 const int k=129;
 R=k;T4=sq(rat(k,4));T9=sq(rat(k,9));
 g4=rat(1911,100000);g9=rat(2586,100000);
 lambda=rat(9185,1000);bwall=rat(43811,100000);
 alphaA=(1-g4-g9)*pinv;
 constH=(1-T4*g4-T9*g9)*half;
 I w=inv(R);
 I B=(2-pi*half)*sq(R)*alphaA+constH-descendants(0,w,w,w).r;
 coef=(B/R-bwall)/(2*R);
 I M=rat(128003,1000);
 alphaA=alphaA-(1-sq(I(128)/M))*pinv;
 for(bool wall:{true,false}){
   I r(S,M.b);
   cuts=outside=ranges=slopes=md=0;
   run({r,r,wall?I(0):r},wall);
   if(cuts+1!=outside+ranges+slopes)throw runtime_error("count");
   cout<<"OK 1/"<<k<<" wall "<<wall
       <<" splits "<<cuts<<" outside "<<outside<<" direct "<<ranges<<" slope "<<slopes<<" depth "<<md<<endl;
 }
}
