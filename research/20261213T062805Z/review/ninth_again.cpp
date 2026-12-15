// Alternate Ninth check. Hand derivatives in physical coordinates.
// Uses only the elementary interval primitives of the original header, not AD.
#include "../edge/dyadic.hpp"
#include <iostream>
using namespace std;
constexpr int n=4;
using Bx=array<I,n>;
const I t=rat(1,9),M=rat(289,324);
const I k=rat(235,864); // (9/8 - 3/81) / 4
const I c0=rat(1,162),p=inv(pi);
const Z ticks[]={16822587,-35769571,-24848644,-6326398,-9398917,-5066064,-39403545,15926070,-15681748,33850175,-7090625};
I d[11];
int cosSign,pivot;
struct Trial{
 I f,dx[3],dy[3];
 Bx grad;
 bool outside=false;
 Trial(Bx q,bool deriv){
   I a=q[0],b=q[1],c=q[2],z=q[3];
   bool wall=pivot<0;
   int m=wall?2:3;
   I l=a+b,L=l+c,h=wall?root(a*b):root(a*b*c/L),A=L*h;
   f=c0+k*A;
   I X[3],Y[3],alpha[3];
   for(int i=0;i<m;i++){
     I w=angle(h/q[i]);
     f=f-sq(q[i])*w*p;
     if(deriv){
       // dA - 2h dL = sum r_i^2 d theta_i
       alpha[i]=(inv(q[i])+(wall?2:1)*inv(L))*rat(1,2);
       grad[i]=(k-p)*A*alpha[i]+2*p*(h-q[i]*w);
     }
   }
   I C,U,H,D;
   if(wall){X[1]=2*h;Y[0]=a-1;Y[1]=b-1;}
   else{
     C=cosSign*(1-sq(z))/(1+sq(z));
     U=2*z/(1+sq(z));
     D=2*A/l;H=a+c*(a-b)/l;
     X[1]=l*C;Y[1]=l*U;
     X[2]=H*C+D*U;Y[2]=H*U-D*C;
     I trans=q[pivot]-1-Y[pivot];
     for(int i=0;i<3;i++){
       Y[i]=i==pivot?q[i]-1:Y[i]+trans;
       if(deriv&&(Y[i].a>S-q[i].a||Y[i].b<q[i].a-S)){
         outside=true;return;
       }
     }
   }
   for(int i=0;i<(wall?1:3);i++){
     int j=(i+1)%3;
     I r=q[i]+q[j]-1,e=q[i]-q[j],w=Y[i]+Y[j],v=Y[i]-Y[j],x=X[j]-X[i];
     I U=d[0]+d[1]*sq(e)+(d[2]+d[3]*sq(e))*r+(d[4]+d[5]*r)*sq(r);
     I V=d[6]+d[7]*sq(e)+r*(d[8]+d[9]*r);
     I Z=U+d[10]*(sq(w)+sq(v)),base=w*Z+v*e*V;
     f=f+x*base;
     if(deriv){
       I db_dw=Z+2*d[10]*sq(w),db_dv=e*V+2*d[10]*w*v;
       I db_de=w*2*e*(d[1]+r*d[3])+v*(V+2*d[7]*sq(e));
       I db_dr=w*(d[2]+d[3]*sq(e)+r*(2*d[4]+3*d[5]*r))+v*e*(d[8]+2*d[9]*r);
       grad[i]=grad[i]+x*(db_dr+db_de);
       grad[j]=grad[j]+x*(db_dr-db_de);
       dx[i]=dx[i]-base;dx[j]=dx[j]+base;
       dy[i]=dy[i]+x*(db_dw+db_dv);
       dy[j]=dy[j]+x*(db_dw-db_dv);
     }
   }
   if(!deriv)return;
   if(wall){
     for(int i=0;i<2;i++)grad[i]=grad[i]+dy[i]+dx[1]*(h/q[i]);
   }else{
     grad[pivot]=grad[pivot]+(dy[0]+dy[1]+dy[2]);
     dy[pivot]=-(dy[(pivot+1)%3]+dy[(pivot+2)%3]);
     I El=dx[1]*C+dy[1]*U,EH=dx[2]*C+dy[2]*U,ED=dx[2]*U-dy[2]*C;
     I Hprime[]={1+2*b*c/sq(l),-2*a*c/sq(l),(a-b)/l};
     for(int i=0;i<3;i++)
       grad[i]=grad[i]+(i==2?I(0):El)+EH*Hprime[i]+ED*D*(alpha[i]-(i==2?I(0):inv(l)));
     I rot=l*(dy[1]*C-dx[1]*U)+D*EH-H*ED;
     grad[3]=rot*(2*cosSign)/(1+sq(z));
   }
 }
};
struct Stats{Z split=0,out=0,pass=0;int deep=0;} st;
void rec(Bx q,int level){
 if(level>88)throw runtime_error("depth");
 st.deep=max(st.deep,level);
 if(q[0].b<q[1].a||q[1].b<q[2].a){st.out++;return;}
 int axis=-1;
 for(int i=0;i<n;i++)if(q[i].b-q[i].a>(i==3?S/2:S/4))axis=i;
 if(axis<0){
   Trial box(q,true);
   if(box.outside){st.out++;return;}
   if(box.f.a>=0){st.pass++;return;}
   Bx node=q;
   I E=0;
   W best=0;
   for(int i=0;i<n;i++){
     I x=q[i],u=box.grad[i];Z mid=u.a>=0?x.a:u.b<0?x.b:(x.a+x.b)/2;
     node[i]=I(mid,mid);E=E+(x-node[i])*u;
     W cost=W(x.b-x.a)*(u.b-u.a+S/256);
     if(x.b-x.a>=2&&cost>best){best=cost;axis=i;}
   }
   Trial pt(node,false);
   if((pt.f+E).a>=0){st.pass++;return;}
 }
 if(axis<0)throw runtime_error("resolution");
 I x=q[axis];Z mid=(x.a+x.b)/2;
 st.split++;
 q[axis]=I(x.a,mid);rec(q,level+1);
 q[axis]=I(mid,x.b);rec(q,level+1);
}
int main(){
 for(int i=0;i<11;i++)d[i]=rat(ticks[i],1000000000LL);
 I r(t.a,M.b);
 for(int i=0;i<10;i++){
   bool wall=i<2,cap=(i==0||i==2||i==3);
   pivot=wall?-1:cap?0:(i-4)/2;
   cosSign=i%2?-1:1;
   st=Stats();
   rec({cap?I(1):r,r,wall?I(0):r,wall?I(0):I(-S,S)},0);
   if(st.pass+st.out!=st.split+1)throw runtime_error("count");
   cout<<"OK "<<i<<" depth "<<st.deep<<" split "<<st.split<<" out "<<st.out<<" pass "<<st.pass<<endl;
 }
}
