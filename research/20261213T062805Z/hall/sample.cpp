// Experimental, scalar double only. f(0,b,c) uses wall in place of 0 radius.
#include <cmath>
#include <algorithm>
static constexpr double pi=3.14159265358979323846;
double loss(double a,double b,double c,double s,double t){
  double k=a+b+c+2*s;
  if(t*k>=1){
    // a,b,c now denote curvatures
    double f=0;
    for(double m:{a,b,c}){
      if(m>0){
        double z=m/s;
        f+=(z<0.01?z*z*z*(1./3-z*z*(.2-z*z/7)):z-atan(z))/(m*m);
      }
    }
    return f/pi+.5*t*t;
  }
  return loss(a,b,k,a+b+s,t)+loss(b,c,k,b+c+s,t)+loss(c,a,k,c+a+s,t);
}
extern "C" void eval(int n,double* a,double* b,double* c,double t,double* data){
  double base=loss(0,1,1,1,t);
  for(int i=0;i<n;i++){
    double x=a[i]==0?0:1/a[i],y=1/b[i],z=1/c[i];
    data[i]=loss(x,y,z,std::sqrt(x*y+y*z+z*x),t)/base;
  }
}
