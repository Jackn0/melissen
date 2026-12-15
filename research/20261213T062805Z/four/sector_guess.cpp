// Numerical guesses only.  sector.py checks all signs without floats.
#include <cmath>
#include <algorithm>
constexpr int LIMIT=40;
using namespace std;
// f: strip C index 2, walls 0,1, other nodes starting at 3.
// pin<0: strip with x_C=1 and parallel walls
// pin>=0: wedge with x_pin=1; x_C=1/y.
extern "C" int predict(int n,int nf,int* f,int pin,double y,int sign,double* out){
    if(n>=LIMIT) return 1;
    double u[LIMIT]={},x[LIMIT],J[LIMIT][LIMIT],k[LIMIT];
    for(int iter=0;iter<90;iter++){
        for(int i=0;i<n;i++){
            x[i]=exp(0.5*u[i]); k[i]=2*M_PI-sign*1e-7;
            for(int j=0;j<n;j++)J[i][j]=0;
        }
        auto edge=[&](int i,int j,double w){
            J[i][i]+=w;
            if(j>=0){J[j][j]+=w;J[i][j]-=w;J[j][i]-=w;}
        };
        for(int m=0;m<nf;m++){
            auto tri=f+3*m;
            int p=tri[0]-3,i=tri[1]-3,j=tri[2]-3;
            if(i==-2){ k[j]-=M_PI; }
            else if(i==-1){
                k[j]-=2*atan2(1,y*x[j]);
                double z=y*x[j];edge(j,-1,z/(1+z*z));
            }else if(p<-1){
                double V=2*atan2(x[j],x[i]);
                k[i]-=V;k[j]-=M_PI-V;
                edge(i,j,x[i]*x[j]/(x[i]*x[i]+x[j]*x[j]));
            }else if(p==-1){
                double A=x[i],B=x[j],D=sqrt(1+y*y*(A*A+B*B));
                k[i]-=2*atan2(B,A*D);k[j]-=2*atan2(A,B*D);
                double h=A*B/D;
                edge(i,j,h/(A*A+B*B));
                edge(i,-1,h*y*y/(1+y*y*A*A));
                edge(j,-1,h*y*y/(1+y*y*B*B));
            }else{
                double A=x[i],B=x[j],C=x[p],D=sqrt(A*A+B*B+C*C);
                k[p]-=2*atan2(A*B,C*D);k[i]-=2*atan2(B*C,A*D);k[j]-=2*atan2(A*C,B*D);
                double h=A*B*C/D;
                edge(i,j,h/(A*A+B*B));edge(j,p,h/(B*B+C*C));edge(p,i,h/(A*A+C*C));
            }
        }
        if(pin>=0){
            for(int i=0;i<n;i++) J[i][pin]=J[pin][i]=0;
            J[pin][pin]=1;k[pin]=0;
        }
        double err=0;
        for(int i=0;i<n;i++){ if(!isfinite(k[i]))return 1; err=max(err,abs(k[i])); }
        if(err<1e-10){for(int i=0;i<n;i++)out[i]=x[i];return 0;}
        for(int i=0;i<n;i++){
            if(!(J[i][i]>1e-18))return 1;
            for(int j=i+1;j<n;j++){
                double z=J[j][i]/J[i][i];
                for(int l=i+1;l<n;l++)J[j][l]-=z*J[i][l];
                k[j]-=z*k[i];
            }
        }
        double largest=0;
        for(int i=n-1;i>=0;i--){
            for(int j=i+1;j<n;j++)k[i]-=J[i][j]*k[j];
            k[i]/=J[i][i];
            largest=max(largest,abs(k[i]));
        }
        for(int i=0;i<n;i++){
            u[i]-=k[i]/max(1.,largest/1.4);
            if(abs(u[i])>40)return 1;
        }
    }
    return 1;
}
