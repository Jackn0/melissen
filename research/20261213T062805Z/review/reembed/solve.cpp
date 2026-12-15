// Floating search only. Angle Newton and direct prefix values for L, W and T.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int MAXN=65;
struct Params {
 int n;const int* f;
 double A[3],q[MAXN],k[MAXN],H[MAXN][MAXN],G[MAXN];
 bool compute(double a,double b,double c){
   if(n>MAXN)return false;
   bool triangle=c<0, wedge=!triangle&&a<0;
   if(triangle){
       A[0]=-a;A[1]=-b;A[2]=-c;
       for(int i=0;i<3;i++)k[i]=0;
   }else if(wedge){
       A[2]=-a;A[0]=A[1]=0;
       k[0]=k[1]=0;k[2]=c;
   }else{
       if(a<0||b<=0||c<=0)return false;
       k[0]=a;k[1]=b;k[2]=c;
   }
   double d=(triangle||wedge)?1:a+b+c+2*sqrt(a*b+b*c+c*a);
   for(int i=3;i<n;i++)q[i]=log(d*3);
   for(int it=0;it<150;it++){
      for(int i=3;i<n;i++){
         k[i]=exp(q[i]);G[i]=-2*M_PI;
         for(int j=3;j<n;j++)H[i][j]=0;
      }
      for(int p=0;p<2*n-5;p++){
         const int *t=f+3*p;
         double x=k[t[0]],y=k[t[1]],z=k[t[2]],s=sqrt(x*y+y*z+z*x);
         for(int r=0;r<3;r++){
            int i=t[r];if(i<3)continue;
            if(s==0){G[i]+=M_PI-A[3-t[(r+1)%3]-t[(r+2)%3]];continue;}
            G[i]+=2*atan(k[i]/s);
            for(int j:{t[(r+1)%3],t[(r+2)%3]}){
               double w=k[i]*k[j]/(s*(k[i]+k[j]));
               H[i][i]+=w;
               if(j>=3)H[i][j]-=w;
            }
         }
      }
      if(triangle){
        G[3]=0;for(int j=3;j<n;j++)H[3][j]=H[j][3]=0;
        H[3][3]=1;
      }
      double err=0;
      for(int i=3;i<n;i++) {
         if(!isfinite(G[i]))return false;
         err=max(err,abs(G[i]));
      }
      if(err<5e-13){
         if(triangle){
           double d=0,e=0;
           for(int p=0;p<2*n-5;p++){
              int i=f[3*p],j=f[3*p+1],l=f[3*p+2];
              if(i&&j&&l)continue;
              if(!j)swap(i,j);
              if(!l)swap(i,l);
              if(l<j)swap(l,j);
              if(j<3){
                double v=1/tan(A[3-j]/2);
                e+=v;d+=v/k[l];
              }else d+=2/sqrt(k[j]*k[l]);
           }
           for(int i=3;i<n;i++)k[i]*=d/e;
         }
         return true;
      }
      for(int i=3;i<n;i++) {
         if(!(H[i][i]>1e-15))return false;
         for(int j=i+1;j<n;j++){
            double x=H[j][i]/H[i][i];
            if(x==0)continue;
            for(int r=i;r<n;r++)H[j][r]-=x*H[i][r];
            G[j]-=x*G[i];
         }
      }
      double largest=0;
      for(int i=n-1;i>=3;i--){
          for(int j=i+1;j<n;j++)G[i]-=G[j]*H[i][j];
          G[i]/=H[i][i];largest=max(largest,abs(G[i]));
      }
      for(int i=3;i<n;i++)q[i]-=G[i]*min(1.,1.5/largest);
   }
   return false;
 }
 vector<double>h;
 void tree(double a,double b,double c,double top){
    double u=a+b+c+2*sqrt(a*b+b*c+c*a);
    if(u>top||h.size()>=400000)return;
    h.push_back(1/(u*u));tree(a,b,u,top);tree(a,c,u,top);tree(b,c,u,top);
 }
 void scores(int m,const double* t,double*out,double* radii){
    for(int i=3;i<n;i++){
      radii[i-3]=1/k[i];h.push_back(1/(k[i]*k[i]));
    }
    if(m==0)return;
    for(int i=0;i<2*n-5;i++){
       int a=f[3*i],b=f[3*i+1],c=f[3*i+2];
       if(a>b)swap(a,b);
       if(b>c)swap(b,c);
       if(a>b)swap(a,b);
       double top=1/t[m<0?0:m-1];
       if(k[b]>0)tree(k[a],k[b],k[c],top);
       else{
          double z=tan((M_PI-A[3-a-b])*.25),u=k[c];
          while(u<=top*z*z&&h.size()<400000){
             double v=u/(z*z);h.push_back(1/(v*v));
             tree(0,u,v,top);tree(0,u,v,top);u=v;
          }
       }
    }
    if(m<0)return;
    sort(h.begin(),h.end(),greater<double>());
    size_t j=0;double sum=0;
    for(int i=0;i<m;i++){
       double s=t[i]*t[i];
       while(j<h.size()&&h[j]>s)sum+=h[j++];
       out[i]=sum-s*j;
    }
 }
};
extern "C" int solve(int n,const int*f,double a,double b,double c,int m,const double*t,double* out,double*radii){
 Params p;p.n=n+3;p.f=f;
 if(!p.compute(a,b,c))return 1;
 p.scores(m,t,out,radii);
 return p.h.size()>=400000?2:0;
}
// Return minimum of average gain/t^.7 r^1.3 over all breakpoints in [r/d,r].
extern "C" int cuts(int n,const int*f,double a,double b,double c,int d,
                     const int*g,double r,double inv,double*out){
 vector<pair<double,int>> events;
 double low=r/inv;
 double RR[MAXN];
 for(int i=-1;i<d;i++){
   Params p;p.n=n+(i<0?3:2);p.f=(i<0?f:g+3*i*(2*n-1));
   if(!p.compute(a,b,c))return 1;
   p.scores(-1,&low,nullptr,RR);
   if(p.h.size()>=400000)return 2;
   for(double x:p.h)if(x>=low*low)events.emplace_back(x,i);
 }
 events.emplace_back(r*r,-2);events.emplace_back(low*low,-2);
 sort(events.begin(),events.end(),greater<pair<double,int>>());
 double last=events[0].first, sum=0, best=1e16, arg=0;
 double val[12]={};int num[12]={};int cnt=0;
 for(auto e:events){
    double x=e.first;
    sum+=(last-x)*cnt;
    for(int i=0;i<d;i++)val[i]+=(last-x)*num[i];
    last=x;
    if(x<=r*r){
       double unit=pow(x/(r*r),.35)*(r*r);
       double z=sum/(d*unit);
       if(z<best){
         best=z;arg=sqrt(x)/r;
         for(int i=0;i<d;i++)out[2+i]=val[i]/unit;
       }
    }
    if(e.second==-1){
       cnt-=d;
       for(int i=0;i<d;i++)num[i]--;
    }else if(e.second!=-2){cnt++;num[e.second]++;}
 }
 out[0]=best;out[1]=arg;
 return 0;
}
