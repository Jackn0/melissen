// Floating point guesses only. Acceptance entirely in verify.py using integers.
#include <cmath>
#include <algorithm>
constexpr int N=36;
using namespace std;
extern "C" int guess(int n,int nf,const int *faces,int anchor,double b,double c,int sign,
                     int seed,const double *from,double *out) {
    if(n>=N)return 1;
    double u[N]={},x[N]={},k[N],J[N][N];
    double A[]={4*atan(b)+4*atan(c)-M_PI,M_PI-4*atan(b),M_PI-4*atan(c)};
    if(seed) for(int i=0;i<n;i++)u[i]=2*log(from[i]);
    for(int t=0;t<112;t++){
        for(int i=0;i<n;i++){
            x[i]=exp(.5*u[i]); k[i]=2*M_PI-sign*2.e-7;
            for(int j=0;j<n;j++)J[i][j]=0;
        }
        auto edge=[&](int i,int j,double v){
            J[i][i]+=v; J[j][j]+=v;
            J[i][j]-=v; J[j][i]-=v;
        };
        for(int f=0;f<nf;f++) {
            const int *s=faces+3*f;
            int a=s[0]-3, i=s[1]-3,j=s[2]-3;
            if(i<0)k[j]-=M_PI-A[-3-i-a];
            else if(a<0){
                double theta=2*atan2(x[j],x[i]);
                k[i]-=theta; k[j]-=M_PI-theta;
                edge(i,j,x[i]*x[j]/(x[i]*x[i]+x[j]*x[j]));
            }else{
                double y=x[a],v=x[i],z=x[j];
                double d=sqrt(y*y+v*v+z*z),h=y*v*z/d;
                k[a]-=2*atan2(v*z,y*d); k[i]-=2*atan2(y*z,v*d); k[j]-=2*atan2(y*v,z*d);
                edge(a,i,h/(y*y+v*v)); edge(i,j,h/(v*v+z*z));edge(j,a,h/(z*z+y*y));
            }
        }
        k[anchor]=0;
        for (int i=0;i<n;i++)J[i][anchor]=J[anchor][i]=0;
        J[anchor][anchor]=1;
        double err=0;
        for(int i=0;i<n;i++){if(!isfinite(k[i]))return 1; err=max(err,abs(k[i]));}
        if(err<1.e-10){for(int i=0;i<n;i++)out[i]=x[i];return 0;}
        for(int i=0;i<n;i++){
            if(!(J[i][i]>1.e-15))return 1;
            for(int j=i+1;j<n;j++){
                double z=J[j][i]/J[i][i];
                for(int l=i+1;l<n;l++)J[j][l]-=z*J[i][l];
                k[j]-=z*k[i];
            }
        }
        double mx=0;
        for(int i=n-1;i>=0;i--){
            for(int j=i+1;j<n;j++)k[i]-=J[i][j]*k[j];
            k[i]/=J[i][i];
            mx=max(mx,abs(k[i]));
        }
        for(int i=0;i<n;i++){
            u[i]-=k[i]/max(1.,mx/1.6);
            if(abs(u[i])>85)return 1;
        }
    }
    return 1;
}
