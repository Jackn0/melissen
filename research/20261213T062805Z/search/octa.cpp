#include "bends.hpp"
void tri(D A,D B, Pool &g,Pool &v){
  Arr angles={rad(A),rad(B),rad(180-A-B)},t,k;
  g.seed(1);
  for(int i=0;i<3;i++){g.wedge(1,growth(angles[i])); t[i]=1+tan(angles[i]/4);}
  for(int i=0;i<3;i++){k[i]=2*t[i]/(t[(i+1)%3]*t[(i+2)%3]); v.seed(k[i]); v.wedge(k[i],growth(angles[i]));}
  for(int i=0;i<3;i++)v.cusp(0,k[i],k[(i+1)%3]);
  v.cusp(k[0],k[1],k[2]);
}
void cusp(D a,D b,D c,Pool &g,Pool &v){
  D s=sqrt(a*b+b*c+c*a),z=2*(a+b+c)+2*sqrt(2)*s;
  D x=z-a,y=z-b,w=z-c;
  g.cusp(a,b,c);
  v.seed(x);v.seed(y);v.seed(w);
  v.cusp(a,b,w);v.cusp(a,c,y);v.cusp(b,c,x);
  v.cusp(a,y,w);v.cusp(b,x,w);v.cusp(c,x,y);
  v.cusp(x,y,w);
}
void wedge(D A,Pool &g,Pool &v){
  D a=rad(A),q=growth(a),c=cos(a/2),d=sqrt(2.)*sin(a/4),H=c/((1+d)*(1+d));
  g.wedge(1,q);
  D x=1/(H*H),y=(1+c)/(c*H);
  v.seed(x);v.seed(y);v.seed(y);
  v.wedge(x,q); v.cusp(0,1,y);v.cusp(0,1,y);v.cusp(0,x,y);v.cusp(0,x,y);v.cusp(1,y,y);v.cusp(x,y,y);
}
int main(){
  string mode;D a,b,c;int n;
  cout<<setprecision(16)<<"domain,a,b,c,n,max_gain_fraction,argmax,last_gain_fraction,last_g,last_v\n";
  while(cin>>mode>>a>>b>>c>>n){
    Pool g,v;
    if(mode=="tri")tri(a,b,g,v);
    else if(mode=="cusp")cusp(a,b,c,g,v);
    else if(mode=="wedge")wedge(a,g,v);
    else abort();
    D sum=0,diff=0,m=-2,l=0,x=0,y=0;
    int j=-1;
    for(int i=1;i<=n;i++){
      x=g.pop();y=v.pop();sum+=x*x;diff+=(x-y)*(x+y);
      l=-diff/sum;
      if(l>m){m=l;j=i;}
    }
    cout<<mode<<","<<a<<","<<b<<","<<c<<","<<n<<","<<m<<","<<j<<","<<l<<","<<x<<","<<y<<"\n";
    if(m>0)cerr<<mode<<" "<<a<<" "<<b<<" "<<c<<" "<<j<<"  "<<m<<"\n";
  }
}
