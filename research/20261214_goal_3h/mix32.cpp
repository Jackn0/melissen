// Integer certificate for mixed threshold inequalities.  Units: t=1, wall span=2K.
#include "../20261214_structure/cert/dyadic.hpp"
#include <iostream>
#include <set>
using namespace std;
using F=J<3>;
using Box=array<I,3>;
const F unit(1);
const I pinv=inv(pi),half=rat(1,2),quarter=rat(1,4);
struct Param{int k,g4,g9,g12,g16,lambda,c;};
static const Param params[]={
 {129,1642358,1367680,1974680,1616523,764690721,39089649},
 {136,1532164,1328740,1630634,2075266,781528062,39362774},
 {144,1397293,1601822,685817,2699021,823612188,40505175},
 {145,1382038,1609762,660739,2699485,828611388,40620161},
 {148,1343250,1582681,693146,2669933,838526192,40772841},
 {153,1279357,1502439,662771,2780524,856069031,41124656},
 {156,1261259,1593461,345985,2980187,860978157,41029915},
 {160,1240460,1654638,76930,3138577,869621854,41047087},
};
I R,T4,T9,T12,T16,g4,g9,g12,g16,lambda,bwall,coef,alphaA,constH;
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
 p=p-pos(v-F(T4))*g4-pos(v-F(T12))*g12-pos(v-F(T16))*g16;
 for(int i=0;i<3;i++){
  const F&x=i==0?a:i==1?b:c;
  const F&y=i==0?b:i==1?c:a;
  if(d.r.a+3*(x.r.a+y.r.a)+2*s.r.a<S)p=p+descendants(x,y,d,x+y+s);
 }
 return p;
}
F charge(const F&r){
 return pos(F(T4)-sq(r))*g4+pos(F(T9)-sq(r))*g9+pos(F(T12)-sq(r))*g12+pos(F(T16)-sq(r))*g16;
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
set<int> knots;
void address(int x,int y,int z,int s){
 int d=x+y+z+2*s;
 if(d>160)return;
 if(d>128)knots.insert(d);
 address(x,y,d,x+y+s);
 address(y,z,d,y+z+s);
 address(x,z,d,x+z+s);
}
int main(int argc,char**argv){
 address(0,1,1,1);knots.insert(160);
 for(auto p:params){
  int k=p.k;
  if(!knots.erase(k))throw runtime_error("bad threshold");
  if(argc>1&&atoi(argv[1])!=k)continue;
  R=k;T4=sq(rat(k,4));T9=sq(rat(k,9));T12=sq(rat(k,12));T16=sq(rat(k,16));
  g4=rat(p.g4,100000000);g9=rat(p.g9,100000000);g12=rat(p.g12,100000000);g16=rat(p.g16,100000000);
  if(g4.a<0||g9.a<0||g12.a<0||g16.a<0||p.lambda<=0)throw runtime_error("negative");
  lambda=rat(p.lambda,100000000);bwall=rat(p.c,100000000);
  alphaA=(1-g4-g9-g12-g16)*pinv;
  constH=(1-T4*g4-T9*g9-T12*g12-T16*g16)*half;
  I w=inv(R);
  I B=(2-pi*half)*sq(R)*alphaA+constH-descendants(0,w,w,w).r;
  coef=(B/R-bwall)/(2*R);
  I L(1),M=R-1+rat(1,4*k);
  for(bool wall:{true,false})for(bool end:{true,false}){
     I r(L.a,M.b);
     cuts=outside=ranges=slopes=md=0;
     run({end?R:r,r,wall?I(0):r},wall);
     if(cuts+1!=outside+ranges+slopes)throw runtime_error("count");
     cout<<"OK 1/"<<k<<" wall "<<wall<<" endpoint "<<end
         <<" splits "<<cuts<<" outside "<<outside<<" direct "<<ranges<<" slope "<<slopes<<" depth "<<md<<endl;
  }
 }
 if(!knots.empty())throw runtime_error("missed threshold");
}
