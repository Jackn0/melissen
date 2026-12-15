#include <iostream>
#include <cmath>
#include <algorithm>
#include <array>
#include <vector>
#include <iomanip>
using namespace std;
constexpr double U=1LL<<30;
using Triple=array<int,3>;
using Coef=array<double,4>;
double sq(double x){return x*x;}
double fourth(double x){return sq(sq(x));}
struct Tri{
 double a,b,c;
 double S()const{return sqrt(a*b+a*c+b*c);}
 double k()const{return a+b+c+2*S();}
};
struct Atom{double q,u,r,m;};
struct P{
 int m,index;
 vector<Triple> faces;
 vector<Coef> rows;
 bool read(){
    if(!(cin>>m>>index))return false;
    rows.resize(m);faces.resize(2*m+1);
    for(auto &f:faces)for(auto &i:f)cin>>i;
    for(auto &r:rows)for(auto &x:r){
      double a,b;cin>>a>>b;x=((a+b)/2)/U;
    }
    return true;
 }
 double p()const{return rows[0][3]/2;}
 vector<pair<Tri,double>> terms(double x,double y){
    // shapes a=yb, b=x^2, c=1
    double b=x*x,a=b*y,s=sqrt(a+b+a*b),D=1+a+b+2*s;
    vector<pair<Tri,double>> out;
    auto add=[&](double i,double j,double k,double m){
      out.push_back({{i/D,j/D,k/D},m});
    };
    vector<double> vals={a,b,1};
    for(auto [A,B,C,F]:rows)vals.push_back(a*A+b*B+C+s*F);
    for(int j=1;j<=2*m;j++){
       auto [i,r,k]=faces[j];add(vals[i],vals[r],vals[k],1.);
    }
    double d=1;
    double delta=p()-floor(p());
    double w=delta;
    if(a+b>1e-12){
       double t=s/(a+b)+floor(p());
       auto first=[&](double v){return 1-fourth(v/(v+delta));};
       auto second=[](double v){return fourth(v/(v+1));};
       w=first(t+4)/(1-second(t+4));
       for(int i=3;i>=0;i--)w=first(t+i)+second(t+i)*w;
    }
    for(int i=1;i<=floor(p())+1;i++){
       double n=1+(a+b)*i*i+2*s*i;
       double f=i<=floor(p())?-1:-w;
       add(a,d,n,f);add(b,d,n,f);
       d=n;
    }
    return out;
 }
};
struct Node{double q,u,r,m;};
struct Test{
 vector<Node> roots;
 double low=10,hi=36;
 double ac=0,gc=0,ap=0,gp=0;
 void add(Tri t,double m,double weight=1.){
    double a=t.a,b=t.b,c=t.c;
    if(a>b)swap(a,b);if(b>c)swap(b,c);if(a>b)swap(a,b);
    double k=t.k(),q=a+b;
    double next=min(weight,max(0.,(hi-k)/(hi-low)));
    if(next<weight){
       double w=m*(weight-next);
       roots.push_back({q,t.S()/q,a/q,w});
       (m>0?ac:gc)+=abs(w);(m>0?ap:gp)+=abs(w)/sqrt(q);
    }
    if(next>1e-12){
       add({a,b,k},m,next);add({a,c,k},m,next);add({b,c,k},m,next);
    }
 }
 double worst(double w,double z,double e){
    // geometric grid interpolation of ratio minima, heuristic only
    const int N=180;
    double G[N+1]={},A[N+1]={};
    double fG[N+1]={},fA[N+1]={};
    constexpr double step=1.05;
    double s=1/log(step);
    for(auto [q,u,l,m]:roots)for(auto r:{l,1-l}){
       auto c=m>0?A:G;
       auto f=m>0?fA:fG;
       double x=1+u-w,B=sq(r-z)-sq(e),tail;
       int n=0;
       for(;;x++){
           double y=q*(x*x+B);
           if(y>2048)break;
           n++;
           int i=clamp(int(ceil(log(y)*s)+45),0,N);
           c[i]+=abs(m);
           f[i]-=abs(m)/sq(y);
           f[0]+=abs(m)/sq(y);
       }
       double h=x-.5;
       tail=1/(3*pow(h,3))-(2*B/5+1./6)/pow(h,5);
       f[0]+=abs(m)*tail/sq(q);
    }
    double ratio=1e10;
    for(int i=0;i<N;i++){
       double h=pow(step,i-45),v=sq(h);
       if(i){A[i]+=A[i-1];G[i]+=G[i-1];fG[i]+=fG[i-1];fA[i]+=fA[i-1];}
       ratio=min(ratio,(A[i]+fA[i]*v)/(G[i]+fG[i]*v));
    }
    return ratio;
 }
};
int main(int argc,char **argv){
   int m1=argc>1?atoi(argv[1]):4, m2=argc>2?atoi(argv[2]):m1;
   double low=argc>3?atof(argv[3]):10,high=argc>4?atof(argv[4]):36;
   P p;
   while(p.read()){
      if(p.m<m1||p.m>m2)continue;
      double cnt=1e30,asym=1e30,worst=1e30;
      double X=0,Y=0,W=0,Z=0;
      for(double x:{0.,.1,.35,.75,1.})for(double y:{0.,.5,1.}){
          Test t;t.low=low;t.hi=high;
          for(auto [r,m]:p.terms(x,y))t.add(r,m);
          cnt=min(cnt,t.ac/t.gc);asym=min(asym,t.ap/t.gp);
          for(auto [w,z,e]:vector<array<double,3>>{{0,0,0},{1,0,0},{.5,.5,0},{.5,.125,.125},{.3,.1,0},{.8,.04,0},{0,.5,.5}}){
              double a=t.worst(w,z,e);
              if(a<worst)worst=a,X=x,Y=y,W=w,Z=z;
          }
      }
      cout<<setprecision(7)<<p.m<<' '<<p.index<<' '<<p.p()<<' '<<cnt<<' '<<asym<<' '<<worst<<' '<<X<<' '<<Y<<' '<<W<<' '<<Z<<endl;
   }
}
