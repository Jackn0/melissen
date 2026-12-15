/*
Cusp double-cone competitor. The outer gap is A,B,C and the apexes are
C, X. A, B are two consecutive equatorial disks; all remaining ones are
newly inserted. L=m+1 is the length of the equator.
*/
#include "bends.hpp"
Pool double_cone(D a,D b,D c,int m){
  int L=m+1;
  D delta=acos(-1.)/L,u=cos(delta),w=sin(delta);
  D x=c+(a+b)/(u*u)+2*sqrt(a*b+b*c+c*a)/u;
  Pool v;v.seed(x);v.cusp(a,b,x);
  D prev=a;
  for(int j=1;j<L;j++){
     D k=b;
     if(j<L-1){
         D v0=(2*j+1)*delta;
         k=(a+b)*cos(v0)/(2*u)+(a-b)*sin(v0)/(2*w)+(x+c)*u*(sin(j*delta)/w)*(sin((j+1)*delta)/w);
         assert(k>0);v.seed(k);
     }
     v.cusp(prev,k,x);v.cusp(prev,k,c);prev=k;
  }
  return v;
}
int main(){
  D a,b,c;int m,n;
  cout<<setprecision(16)<<"a,b,c,m,n,gain_max_relative,prefix,gain_end_relative,nr2_gain_max,m_rel,scaled_end\n";
  while(cin>>a>>b>>c>>m>>n){
     Pool g,v=double_cone(a,b,c,m);
     g.cusp(a,b,c);
     D sum=0,df=0,best=-2,rb=-1,zbest=-1e300,bm=-1e300,ww=0;
     for(int i=1;i<=n;i++){
       D p=g.pop(),q=v.pop();
       df+=(q-p)*(q+p);
       sum+=p*p;
       D rel=df/sum;
       if(rel>best){best=rel;rb=i;}
       zbest=max(zbest,df/(i*p*p));
       if(i==m)bm=rel;
       ww=df/(i*p*p);
     }
     cout<<a<<","<<b<<","<<c<<","<<m<<","<<n<<","<<best<<","<<rb<<","<<df/sum<<","<<zbest<<","<<bm<<","<<ww<<"\n";
     if(best>0)cerr<<"positive trial "<<a<<" "<<b<<" "<<c<<" "<<m<<" "<<n<<" "<<best<<"\n";
  }
}
