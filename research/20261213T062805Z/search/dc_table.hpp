// Lower approximations by certified piecewise-linear interpolation.
#pragma once
constexpr int KLOG=12, KNUM=1<<KLOG;
struct RadialTable{
 Z point[KNUM+1]{};
 I slope[KLOG+1][KNUM];
 void init(){
   const I d=root(3),k=inv(2*pi/(3*d)-1);
   for(int j=0;j<=KNUM;j++){
      I u=rat(j,KNUM);
      I p=1+k*(u-2*angle(d*u/(2-u))/d);
      point[j]=p.a-S/(1<<23);
   }
   for(int j=0;j<KNUM;j++){
      Z d=(point[j+1]-point[j])*KNUM;
      slope[0][j]=I(d,d);
   }
   for(int l=1;l<=KLOG;l++)
    for(int j=0;j+(1<<l)<=KNUM;j++)
     slope[l][j]=hull(slope[l-1][j],slope[l-1][j+(1<<(l-1))]);
 }
 F eval(F x)const{
   const Z a=max(Z(0),x.r.a),b=min(S,x.r.b);
   if(a>b||x.r.a<-100||x.r.b>S+100)throw logic_error("table argument");
   const int lo=min(KNUM-1,int(a*KNUM/S)),hi=min(KNUM-1,int(b*KNUM/S));
   int l=0;while(2<<l<=hi+1-lo)l++;
   const I d=hull(slope[l][lo],slope[l][hi+1-(1<<l)]);
   F val(I(point[lo],point[lo])+slope[0][lo]*I(a-lo*(S/KNUM),a-lo*(S/KNUM))+d*I(0,b-a));
   for(int j=0;j<3;j++)val.d[j]=d*x.d[j];
   return val;
 }
} hf;
