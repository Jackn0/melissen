#include <array>
#include <iostream>
#include <fstream>
#include <cmath>
#include <cassert>
using namespace std;
constexpr int M=12, B=512;
double mass[B][M+1]{};
long long n=0;
double K;
using Cerc=array<double,3>;
Cerc next(Cerc a,Cerc b,Cerc c,Cerc d){
 for(int j=0;j<3;j++)a[j]=2*(b[j]+c[j]+d[j])-a[j];
 return a;
}
void go(Cerc a,Cerc b,Cerc c,Cerc d){
 if(d[0]>K)return;
 if(d[0]>K/2){
   double x=d[1]/d[0],y=d[2]/d[0];
   assert(0<x&&x<1&&0<y&&y<2);
   ++n;
   double v=cos(M_PI*y),m=1,l=v;
   int j=int(x*B);mass[j][0]+=1;
   for(int i=1;i<=M;i++){
     mass[j][i]+=l;
     double w=2*v*l-m;m=l;l=w;
   }
 }
 go(b,c,d,next(a,b,c,d));go(a,c,d,next(b,a,c,d));go(a,b,d,next(c,a,b,d));
}
int main(int argc,char**argv){
 if(argc<2)return 1;
 K=atof(argv[1]);
 go({0,1,0},{1,0,0},{1,0,2},{4,3,4});
 cerr<<"Census "<<n<<endl;
 cout.precision(16);
 for(int j=0;j<B;j++){
   cout<<(j+.5)/B;for(int i=0;i<=M;i++)cout<<" "<<mass[j][i]/n;cout<<endl;
 }
}
