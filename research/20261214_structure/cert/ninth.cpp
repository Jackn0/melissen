#include "dyadic.hpp"
#include <iostream>
#include <string>
#include <cstdlib>
using namespace std;
const I t=rat(1,9), M=rat(289,324), K=(1-sq(t)+2*(rat(1,16)-sq(t)))*rat(1,4);
const I penalty=sq(t)*rat(1,2), dpi=inv(pi);
const Z nums[]={16822587,-35769571,-24848644,-6326398,-9398917,-5066064,-39403545,15926070,-15681748,33850175,-7090625};
I d[11];
template<int N> J<N> g(J<N> a,J<N> b,J<N> y,J<N> z,J<N> x){
 using V=J<N>;
 V A=a+b-V(1),D=a-b,r=sq(D);
 V u=V(d[0])+r*d[1]+A*(V(d[2])+r*d[3]+A*(V(d[4])+A*d[5]));
 V v=V(d[6])+r*d[7]+A*(V(d[8])+A*d[9]);
 return x*((y+z)*(u+(sq(y)+sq(z))*(2*d[10]))+(y-z)*D*v);
}
using Box=array<I,4>;
int mode,signC;
template<int N> bool calc(Box b, J<N>& f){
 using V=J<N>;
 V a(b[0],0),u(b[1],1),v(b[2],2),z(b[3],3);
 if(mode<0){
   V h=root(a*u);
   f=(a+u)*h*K+V(penalty-rat(1,100000000))-(sq(a)*angle(h/a)+sq(u)*angle(h/u))*dpi
       +g(a,u,a-V(1),u-V(1),h*I(2));
   return true;
 }
 V S0=a+u+v,h=root(a*u*v/S0);
 V area=h*S0;
 V H=a+v*(a-u)/(a+u),D=area*I(2)/(a+u);
 V ss=sq(z),den=V(1)+ss;
 V c=(V(1)-ss)*I(signC)/den,s=z*I(2)/den;
 V Y[]={0,(a+u)*s,H*s-D*c},R[]={a,u,v};
 V Y0=R[mode]-V(1)-Y[mode];
 for(int i=0;i<3;i++){
    Y[i]=(i==mode?R[i]-V(1):Y0+Y[i]);
    if(N>0 && (Y[i].r.a>S-R[i].r.a || Y[i].r.b<R[i].r.a-S))return false;
 }
 V X=(a+u)*c,Z0=H*c+D*s;
 f=area*K+V(penalty-rat(1,100000000))-(sq(a)*angle(h/a)+sq(u)*angle(h/u)+sq(v)*angle(h/v))*dpi
   +g(a,u,Y[0],Y[1],X)+g(u,v,Y[1],Y[2],Z0-X)+g(v,a,Y[2],Y[0],-Z0);
 return true;
}
struct Stats {Z split=0,out=0,tiny=0,slope=0,cut=0;int depth=0;};
Stats st;
void rec(Box box,int depth){
 st.depth=max(st.depth,depth);
 if(box[0].b<box[1].a||box[1].b<box[2].a){st.out++;return;}
 // Pre-split loose boxes before forming interval quotients.
 for(int i=0;i<4;i++)if(box[i].b-box[i].a>(i==3?S/2:S/5)){
    I x=box[i];Z m=(x.a+x.b)/2;
    st.split++;
    box[i]=I(x.a,m);rec(box,depth+1);
    box[i]=I(m,x.b);rec(box,depth+1);
    return;
 }
 J<4> h;
 int n=mode<0?2:4;
 if(!calc(box,h)){st.out++;return;}
 if(h.r.a>=0){st.tiny++;return;}
 Box pt=box;
 I bound(0);
 for(int i=0;i<n;i++){
    I x=box[i],grad=h.d[i];
    Z u=grad.a>=0?x.a:grad.b<=0?x.b:(x.a+x.b)/2;
    pt[i]=I(u,u);
    bound=bound+grad*(x-pt[i]);
 }
 J<0> f;
 if(!calc(pt,f))throw runtime_error("unexpected node");
 if((f.r+bound).a>=0){st.slope++;return;}
 if(depth>=96){
    for(I a:box)printf("%.12g..%.12g ",double(a.a)/S,double(a.b)/S);
    printf(" f=%.13g\n",f.r.mid());fflush(stdout);
    throw runtime_error("unresolved");
 }
 int k=0;
 double cost=0;
 for(int i=0;i<n;i++){
    Z width=box[i].b-box[i].a;
    double g=double(h.d[i].b-h.d[i].a)/S;
    double W=width*(g+.01);
    if(width>=2&&W>cost){cost=W;k=i;}
 }
 if(cost==0)throw runtime_error("resolution");
 I x=box[k];Z m=(x.a+x.b)/2;
 st.split++;
 if(st.split%1000000==0)cout<<"progress "<<st.split<<" depth "<<depth<<endl;
 box[k]=I(x.a,m);rec(box,depth+1);
 box[k]=I(m,x.b);rec(box,depth+1);
}
int main(int argc,char**argv){
 for(int i=0;i<11;i++)d[i]=rat(nums[i],1000000000);
 int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):9;
 for(int z=first;z<=last;z++){
    int cap=(z==0||z==2||z==3);
    mode=(z<2?-1:z<4?0:(z-4)/2);
    signC=(z%2?-1:1);
    st=Stats();
    I r(t.a,M.b);
    Box q={cap?I(1):r,r,mode<0?I(0):r,mode<0?I(0):I(-S,S)};
    cout<<"start "<<z<<" cap "<<cap<<" mode "<<mode<<" cos "<<signC<<endl;
    rec(q,0);
    if(st.tiny+st.slope+st.out!=st.split+1)throw runtime_error("count");
    cout<<"OK "<<z<<" depth "<<st.depth<<" split "<<st.split<<" out "<<st.out<<" range "<<st.tiny<<" slope "<<st.slope<<endl;
 }
}

