// Crossing step, low-threshold projection. All acceptance uses fixed-point integers.
#include "../edge/dyadic.hpp"
#include <chrono>
#include <vector>
#include <iostream>
using namespace std;
using namespace std::chrono;
static void demand(bool p){if(!p)throw logic_error("assert");}
inline I hull(I a,I b){return I(min(a.a,b.a),max(a.b,b.b));}
template<int N> J<N> mn(J<N>a,J<N>b){
 if(a.r.b<=b.r.a)return a;
 if(b.r.b<=a.r.a)return b;
 J<N> z(I(min(a.r.a,b.r.a),min(a.r.b,b.r.b)));
 for(int i=0;i<N;i++)z.d[i]=hull(a.d[i],b.d[i]);
 return z;
}
template<int N> J<N> mx(J<N>a,J<N>b){return -mn(-a,-b);}
const I half=rat(1,2),quarter=rat(1,4),fourthird=rat(4,3);
template<int N>
struct Test{
 using D=J<N>;
 D one=1,two=2;
 struct Scale { D a,b,c,h; };
 struct Change{Scale u,v; D x,y,z,dh;};
 D A,B0,C,L,anchor;
 D K(const Scale&s)const{return A*s.a+B0*s.b+C*s.c+L*s.h;}
 D diff(const Change&r)const{return A*r.x+B0*r.y+C*r.z+L*r.dh;}
 Scale make(D a,D b,D c)const{return {a,b,c,root(a*b+(a+b)*c)};}
 Change change(D a,D b,D c,D a1,D b1,D c1,D da,D db,D dc)const{
    Scale s=make(a,b,c),v=make(a1,b1,c1);
    D dh=(da*(b+c)+db*(a1+c)+dc*(a1+b1))/(s.h+v.h);
    return {s,v,da,db,dc,dh};
 }
 // Unit change in power, given an interval enclosure of (r-1)/D.
 D jump(D coeff,D ratio)const{
    D a=root(ratio),b=root(a),c=root(b);
    D r0=ratio/((one+a)*(one+b));
    D lo=one+r0;
    D inc=r0*b/(one+c);
    D extra=mx(D(rat(4,5)),D(4)/(D(4)+c))*inc;
    return coeff*lo+mn(D(0),coeff*extra);
 }
 D pay(D coeff,D k)const{
    D r=anchor/k;
    D b=root(root(r)),c=root(b);
    D lowval=coeff*r*b;
    D highval=lowval*(one+(c-one)*mx(D(rat(4,5)),D(4)/(D(4)+c)));
    return mn(lowval,highval);
 }
 D duo(D coeff,const Change&r,D fixed)const{
    D k=K(r.u),k1=K(r.v);
    return pay(fixed+jump(coeff*diff(r)/k,k1/k),k1);
 }
 int N0;int task;
 vector<Change> v;
 D U,h,y,l,x,x2,W,Z,G,p,g,q,extra,capA,capZ;
 Scale tailA,tailZ,basic,extra1,extra2;
 void setup1(D xx,D ll){
    x=xx;l=ll;x2=sq(x);W=one+l*x;
    U=(one+l)*half/W;
    p=x2/W;h=U*x2*(one-l);y=one-h;
    D y2=sq(y),iy2=one/y2;
    g=l-(one-l)*U*x*W;
    extra= (task>=2? x2*rat(6,25):D(0));
    v.clear();
    for(int j=0;j<=1;j++){
       D c=x2*j;
       v.push_back(change(one,sq(W),c*iy2,one,sq(one+x),c,
                    D(0),x*(W+one+x),-c*U*x2*(one+y)*iy2));
    }
    for(int i=0;i<N0;i++){
       D b=W+x*i,b1=b+x,a=one+x*(i+1),a1=a+x;
       for(int j=0;j<=1;j++)v.push_back(change(sq(b),sq(b1),x2*j,sq(a),sq(a1),x2*j,
                 x*(a+b),x*(a1+b1),D(0)));
    }
    v.push_back(change(one,iy2,D(0),one,one,D(0),
          D(0),-U*x2*(one+y)*iy2,D(0)));
    D a=one+x*(1+N0),z=W+x*N0;
    tailA=make(sq(a),sq(a),D(0));tailZ=make(sq(z),sq(z),D(0));
    capA=-U*(x*3+a*fourthird);capZ=-U*W*(x*3+z*fourthird);
    extra1=make(one,one,D(4));extra2=make(one,D(4),D(0));
 }
 D first(){
    D R;
    for(int j=0;j<=1;j++)R=R+duo(one,v[j],one-U*x);
    D t=-U*x*(one+W);
    for(int i=0;i<2*N0;i++)R=R+duo(g,v[2+i],t);
    R=R+pay(capA,K(tailA))+pay(capZ,K(tailZ));
    auto &b=v.back();
    D val=jump(p/y*diff(b)/K(b.u),K(b.v)/K(b.u))+p*U*x2/y;
    R=R+pay(val-extra,x2*K(b.v));
    if(extra.r.b>0)
       R=R+pay(extra,x2*K(extra1))+pay(extra*2,x2*K(extra2));
    return R;
 }
 void setup2(D d,D c){
    x=one-c*d;Z=one-d;
    p=x*Z;
    l=d*(one-c)/p;
    h=p*(one-sq(l))*half;
    D b=one+c*Z+l*(one-c);
    y=(one+d*b)*half;
    D a=one+c*Z+(one+c)*half+l*(one-c)*(x+Z)*half/p;
    D sx=one/sq(x),sz=one/sq(Z),sy=one/sq(y);
    D da=-c*(one+x)*sx,db=-(one+Z)*sz,dc=b*(one+y*2)*sy;
    v.clear();
    v.push_back(change(sx,sz,D(0),one,one,D(0),da,db,D(0)));
    v.push_back(change(sx,sz,sy,one,one,D(4),da,db,dc));
    v.push_back(change(one,sx,D(0),one,one,D(0),D(0),da,D(0)));
    v.push_back(change(one,sz,D(0),one,one,D(0),D(0),db,D(0)));
    G=a;
    capA=-l-h/x;capZ=l-h/Z;
    q=a*2-(one+c*Z+b)/y;
    for(int i=0;i<N0;i++){
       D r=one/y+D(i),s=D(2+i);
       for(int j=0;j<=1;j++)v.push_back(change(sq(r),sq(r+one),D(j),sq(s),sq(s+one),D(j),
                   b*(s+r)/y,b*(s+r+two)/y,D(0)));
    }
    tailA=make(sq(D(2+N0)),sq(D(2+N0)),D(0));
 }
 D second(){
   D R=duo(one,v[0],D(0))+duo(one,v[1],G)+duo(capA,v[2],D(0))+duo(capZ,v[3],D(0));
   for(int j=0;j<N0*2;j++)R=R+duo(p/y,v[4+j],q);
   return R+pay(mn(q,D(0))*(D(3)+D(2+N0)*fourthird),K(tailA));
 }
 D operator()(int task0,int row,const array<I,4>&box,int n){
   D a(box[0],0),b(box[1],1),u(box[2],2),vv(box[3],3);
   task=task0;N0=n;
   if(task<4)setup1(a,b);else setup2(a,b);
   D mn0,d;
   if(!row){
      mn0=sq(u)*quarter;d=mn0*vv;
      L=u*half*root(two-mn0*(D(3)+sq(vv)));
   }else{
      mn0=(D(3)+u)*rat(1,12);d=(one-u)*quarter*vv;
      L=root(mn0*(two-mn0*3)-sq(d));
   }
   D M=one-mn0;
   array<D,3> dirs={mn0,(M-d)*half,(M+d)*half};
   anchor=(one+L)*(task==1?rat(3,4):task==3?I(2):I(1));
   D R;
   for(int k=0;k<3;k++)for(int e=1;e<=2;e++){
       A=dirs[k];B0=dirs[(k+e)%3];C=dirs[(k+3-e)%3];
       R=R+(task<4?first():second());
   }
   return R;
 }
};
struct Work{
 int task,row,n,depth=0;long count=0,fine=0,broad=0;
 Test<4> t;Test<0> p;
 steady_clock::time_point start=steady_clock::now();
 void stats(){
   cout<<"task="<<task<<" row="<<row<<" n="<<n<<" count="<<count<<" depth="<<depth<<" broad="<<broad<<" fine="<<fine
        <<" s="<<duration<double>(steady_clock::now()-start).count()<<endl;
 }
 bool outside(const array<I,4>&box){
   if(task!=4)return false;
   I d=box[0],c=box[1],z=I(1)-d,x=I(1)-c*d,l=d*(I(1)-c)/(x*z);
   return x.b<rat(74,100).a||l.a>rat(2,5).b||(x.b<rat(9,10).a&&l.a>rat(1,4).b);
 }
 void visit(array<I,4>box,int d){
   count++;depth=max(depth,d);if(outside(box)){broad++;return;}
   if(count%10000==0)stats();
   array<I,4> mid;
   Z r[4];
   int k=0;for(int i=0;i<4;i++){
      Z h=(box[i].a+box[i].b)/2;
      mid[i]=I(h,h);r[i]=box[i].b-h;if(r[i]>r[k])k=i;
   }
   if(d<4)k=d;
   else try{
      J<4> f=t(task,row,box,n);
      if(f.r.a>0){broad++;return;}
      auto g=p(task,row,mid,n);
      if(g.r.b<=0&&!outside(mid)){
         cout<<"BAD "<<g.r.mid();for(auto x:mid)cout<<" "<<x.mid();cout<<endl;stats();throw logic_error("point");
      }
      Z best=0,sum=0;
      for(int i=0;i<4;i++){
         Z b=high(W(r[i])*max(abs(f.d[i].a),abs(f.d[i].b)));
         sum=checked(W(sum)+b);
         if(b>best){best=b;k=i;}
      }
      if(g.r.a>sum){fine++;return;}
      if(g.r.a<=0&&outside(mid))k=r[0]>r[1]?0:1;
   }catch(const overflow_error&){}catch(const runtime_error&){}
   demand(d<80&&box[k].b-box[k].a>=2);
   auto low=box,highbox=box;
   low[k].b=mid[k].a;highbox[k].a=mid[k].a;
   visit(low,d+1);visit(highbox,d+1);
 }
};
int main(int argc,char**argv){
 demand(argc>=4);
 Work w;
 w.task=atoi(argv[1]);w.row=atoi(argv[2]);w.n=atoi(argv[3]);
 demand(w.n>0&&w.n<100&&w.task>=1&&w.task<=4&&(w.row==0||w.row==1));
 I T(0,S),x=T,l=T;
 if(w.task==1)x=I(rat(1,25).a,rat(74,100).b);
 if(w.task==2)x=I(rat(74,100).a,rat(9,10).b);
 if(w.task==3)x=I(rat(9,10).a,S);
 if(w.task==4)x=I(0,rat(1,2).b);
 if(w.task==2)l=I(rat(1,4).a,S);
 if(w.task==3)l=I(rat(2,5).a,S);
 if(argc>4){ int i=atoi(argv[4]),j=atoi(argv[5]);Z a=x.a,b=x.b;x=I(a+(b-a)*i/32,a+((b-a)*j+31)/32); }
 w.visit({x,l,T,T},0);w.stats();demand(w.count==2*(w.broad+w.fine)-1);
 cout<<"PASS"<<endl;
}
