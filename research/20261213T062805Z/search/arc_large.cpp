// Self-contained arc length certificates for large irreducible L cores up to K=28.
#include "../edge/dyadic.hpp"
#include <iostream>
using namespace std;
using F=J<4>;
using Box=array<I,4>;
const F unit(1);
const I pinv=inv(pi),half=rat(1,2),cashwall=rat(526,1000),cash=rat(548,1000);
F pos(F x){
 if(x.r.b<=0)return F(0);
 if(x.r.a>=0)return x;
 x.r.a=0;
 for(auto &d:x.d)d=I(min(Z(0),d.a),max(Z(0),d.b));
 return x;
}
F greedy(const F&a,const F&b,const F&c,const F&s){
 F d=a+b+c+s*I(2);
 if(d.r.a>=S)return F(0);
 F p=pos(sq(unit/d)-unit);
 for(int i=0;i<3;i++){
  const F&x=i==0?a:i==1?b:c;
  const F&y=i==0?b:i==1?c:a;
  if(d.r.a+3*(x.r.a+y.r.a)+2*s.r.a<S)p=p+greedy(x,y,d,x+y+s);
 }
 return p;
}
bool wall,dual;
F eval(Box box,int last){
 F a(box[0],0),b(box[1],1),c(box[last],last);
 F h=wall?root(b*c):root(a*b*c/(a+b+c));
 F A,ang;
 if(wall)ang=h*cashwall;
 for(int i=wall?1:0;i<3;i++){
   const F&r=i==0?a:i==1?b:c;
   F u=angle(h/r);
   I d=h.r-r.r*u.r;
   A.r=A.r+d*r.r;
   A.d[i==2?last:i]=2*d;
   if(i==0||(i==1&&dual))ang=ang+r*u*cash;
 }
 F C=greedy(wall?F(0):unit/a,unit/b,unit/c,unit/h);
 return A*pinv+F(half)-C-ang;
}
F target(const Box& box){
 F first=eval(box,2);
 return dual?first-eval(box,3)+F(wall?rat(118,100):rat(59,100)):first+F(rat(18,100));
}
Z cuts,outside,ranges,slopes,md;
bool pass(F f,const Box& box){
 if(f.r.a>=0){ranges++;return true;}
 Box mid=box;
 I z(0);
 for(int i=0;i<4;i++){
   I v=box[i],d=f.d[i];
   Z m=d.a>=0?v.a:d.b<=0?v.b:(v.a+v.b)/2;
   mid[i]=I(m,m);
   z=z+d*(v-mid[i]);
 }
 if((target(mid).r+z).a>=0){slopes++;return true;}
 return false;
}
void split(Box box,int j,int lev);
void run(Box box,int lev=0){
 md=max(md,Z(lev));
 I a=box[0],b=box[1],y=box[2],g=box[3];
 if(dual){
    if(y.a>g.b||(!wall&&a.a>b.b)){outside++;return;}
    I u=inv(root(wall?I(28):a))+inv(root(b));
    if((sq(u)*g).a>S){outside++;return;}
 }else if(b.a>y.b){outside++;return;}
 for(int j=0;j<4;j++)if(box[j].b>2*box[j].a){
   split(box,j,lev);return;
 }
 F f=target(box);
 if(pass(f,box))return;
 if(lev>108||f.r.b<0){
   for(auto v:box)cout<<double(v.a)/S<<".."<<double(v.b)/S<<" ";
   cout<<" fail "<<f.r.mid()<<" boxdepth "<<lev<<endl;
   throw runtime_error("failed");
 }
 double best=0;int j=-1;
 for(int i=0;i<4;i++){
   Z width=box[i].b-box[i].a;
   double cost=width*(.0005+double(f.d[i].b-f.d[i].a)/S);
   if(width>1&&cost>best){j=i;best=cost;}
 }
 if(j<0)throw runtime_error("precision");
 split(box,j,lev);
}
void split(Box box,int j,int lev){
 I v=box[j];
 Z w=(v.a+v.b)/2;
 cuts++;
 box[j]=I(v.a,w);run(box,lev+1);
 box[j]=I(w,v.b);run(box,lev+1);
}
int main(){
 if((I(3)*inv(root(I(3)))*pinv).a<rat(55,100).b)throw runtime_error("base");
 for(bool c:{false,true})for(bool w:{true,false}){
   wall=w;dual=c;
   I outer(S,28*S),inner(S,7*S);
   cuts=outside=ranges=slopes=md=0;
   run({wall?I(0):outer,dual?outer:inner,inner,dual?inner:I(0)});
   if(cuts+1!=outside+ranges+slopes)throw runtime_error("count");
   cout<<"OK K=28 outer_count "<<(1+int(dual))<<" wall "<<wall
       <<" splits "<<cuts<<" outside "<<outside<<" direct "<<ranges<<" slope "<<slopes<<" depth "<<md<<endl;
 }
}
