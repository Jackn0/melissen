// Lower approximations by certified piecewise-linear interpolation.
#pragma once
constexpr int KLOG=12, KNUM=1<<KLOG;
I expneg(I x){
 if(x.a<0||x.b>32*S)throw logic_error("exp argument");
 const I y=x*rat(1,64);
 I p(1);
 for(int j=14;j>=1;j--)p=1-p*y*rat(1,j);
 // remainder <= (1/2)^15/15! < 2^-54
 p=p+I(-1,1);
 for(int j=0;j<6;j++)p=sq(p);
 return p;
}
Z phiLower(I x) {
 if(x.a< S)throw logic_error("phi argument");
 if(x.a>=10*S)return 0;
 const I q=pi*x;
 return max(Z(0),((2*q-1)*expneg(q)).a);
}
struct GaussTable{
 Z point[KNUM+1]{};
 I slope[KLOG+1][KNUM];
 void init(int mode){
   for(int j=0;j<=KNUM;j++){
      I u=rat(j,KNUM);
      Z k=0;
      if(mode==2)k=phiLower(2+u*6);
      else if(mode==0||j>KNUM/4){
        I a=1+(mode==0?sq(u):inv(sq(u)));
        k=phiLower(a)+phiLower(4*a);
      }
      point[j]=k-S/(1<<20);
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
} hf,hi,hg;
