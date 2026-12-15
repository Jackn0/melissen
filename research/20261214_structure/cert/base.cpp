// Directed-angle certificate in SIXTEENTH.md. All claimed inequalities use integer intervals.
#include "dyadic.hpp"
#include <iostream>
using namespace std;
using F=J<3>;
using Box=array<I,3>;
I tau,pi0,H0,M;
const F u(1),two(2);
F positive(F x){
 if(x.r.b<=0)return F(0);
 if(x.r.a>=0)return x;
 x.r=I(0,x.r.b);
 for(auto &a:x.d)a=I(min(a.a,Z(0)),max(a.b,Z(0)));
 return x;
}
// Exact for all gaps used by the proof, since only 4 addresses can be active.
// Child curvature via a+b+s = sqrt(ab+d(a+b)). Use no subtractive terms in wide boxes.
F fastgain(F a,F b,F c,F s){
 F d=a+b+c+s*2;
 F v=positive(u/sq(d)-F(tau));
 for(auto x:{a+b,b+c,a+c})v=v+positive(u/sq(d+x*3+s*2)-F(tau));
 return v;
}
F expression(const Box& box, bool wall){
 F a(box[0],0),b(box[1],1),c(box[2],2);
 F h=wall?root(a*b):root(a*b*c/(a+b+c));
 F A=h*(a+b+c);
 F aa=angle(h/a),ab=angle(h/b);
 F G=aa*sq(a)+ab*sq(b),W=aa*a+ab*b;
 if(!wall){F ac=angle(h/c);G=G+ac*sq(c);W=W+ac*c;}
 F P=fastgain(u/a,u/b,wall?F(0):u/c,u/h);
 F H=(A-G)*pi0+F(tau*rat(1,2))-P;
 F target=wall?(a+b-W*(4*pi0)):b+c-W*(4*pi0);
 F result=H-(A*rat(3,10)-target*rat(1,8))*H0;
 if(wall)result=result-h*(rat(1,5)*2*H0);
 return result-F(rat(1,100000000));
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
 if((expression(mid,wall).r+z).a>=0){slopes++;return true;}
 return false;
}
void split(Box box,int j,bool wall,int lev);
void run(Box box,bool wall,int lev=0){
 md=max(md,Z(lev));
 I a=box[0],b=box[1],c=box[2];
 if(a.b<b.a||b.b<c.a||(!wall&&(4*a*b*c-sq(a+b-a*b)).a>0)){outside++;return;}
 for(int j=0;j<3;j++)if(box[j].b>2*box[j].a){
   split(box,j,wall,lev);return;
 }
 F f=expression(box,wall);
 if(pass(f,box,wall))return;
 if(lev>80||f.r.b<0){
   for(auto v:box)cout<<double(v.a)/S<<".."<<double(v.b)/S<<" ";
   cout<<" fail "<<f.r.mid()<<endl;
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
I gap(I a,I b,I c){
 // bends, zero for a wall
 I s=root(a*b+a*c+b*c);
 I value(0);
 for(auto r:{a,b,c})if(r.a>0)value=value+(r/s-angle(r/s))/sq(r);
 return value*pi0;
}
I residual(I a,I b,I c){
 I s=root(a*b+a*c+b*c);
 I g=fastgain(a,b,c,s).r;
 return gap(a,b,c)-g;
}
void certify_less(I x,I y,const char* msg){
 if(x.b>=y.a)throw runtime_error(msg);
 cout<<msg<<" ["<<x.a<<".."<<x.b<<"] < ["<<y.a<<".."<<y.b<<"] / "<<S<<endl;
}
int main(){
 pi0=inv(pi);
 tau=rat(1,256);
 I base=gap(16,16,16)*20;
 certify_less(residual(1,1,1),tau*11,"no wall");
 certify_less(residual(0,1,rat(8,5)),tau*11,"small wall");
 for(auto pair:{make_pair(I(1),rat(6,5)),make_pair(rat(6,5),rat(8,5))}){
   I x=pair.first,y=pair.second;
   I opt=residual(0,1,x),waste=base+gap(0,y,16)*2+gap(y,y,16);
   certify_less(opt,waste+tau*11,"corners + 11");
 }
 for(int k:{12,16}){
   I t=rat(1,k);tau=sq(t);M=sq(1-t*rat(1,2));
   H0=residual(0,1,1)+tau*rat(1,2);
   for(bool wall:{true,false})for(bool end:{true,false}){
      I r=I(t.a,M.b);
      cuts=outside=ranges=slopes=md=0;
      run({end?I(1):r,r,wall?I(0):r},wall);
      if(cuts+1!=outside+ranges+slopes)throw runtime_error("count");
      cout<<"OK 1/"<<k<<" wall "<<wall<<" endpoint "<<end
          <<" splits "<<cuts<<" outside "<<outside<<" direct "<<ranges<<" slope "<<slopes<<" depth "<<md<<endl;
   }
 }
}
