#include <algorithm>
#include <cmath>
struct Profile{
 int m; const double *t; double *p;
 void run(double a,double b,double c,double s){
    double d=a+b+c+2*s;
    if(d*t[0]>=1)return;
    double v=1/d;
    auto idx=std::lower_bound(t,t+m,v)-t;
    p[idx]+=v*v; p[idx+m+1]++; p[idx+2*(m+1)]+=v;
    if((d+3*(a+b)+2*s)*t[0]<1)run(a,b,d,a+b+s);
    if((d+3*(a+c)+2*s)*t[0]<1)run(a,c,d,a+c+s);
    if((d+3*(b+c)+2*s)*t[0]<1)run(b,c,d,b+c+s);
 }
};
extern "C" void profile(int n, int m, const double *v, const double *t, double *g){
 for(int i=0;i<n;i++,v+=3,g+=3*(m+1)){
    double a=v[0],b=v[1],c=v[2];
    Profile p{m,t,g}; p.run(a,b,c,sqrt(a*b+b*c+c*a));
 }
}
