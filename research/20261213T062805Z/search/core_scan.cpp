/*
Numerical search with prescribed outer circles or walls. An irreducible core
is followed by greedy filling of ALL its faces. Abbreviations "tri A B 0 N",
"wedge A 0 0 N", "cusp a b c N" use degrees or outer bends respectively.
Interior faces are consistently oriented clockwise in strip coordinates.
*/
#include "bends.hpp"
#include <fstream>
#include <limits>
#include <string>
using namespace std;
constexpr int SZ=16;
const D PI=acos(-1.);
struct Vec{
  D x=0,y=0;
  Vec operator+(Vec q)const{return {x+q.x,y+q.y};}
  Vec operator-(Vec q)const{return {x-q.x,y-q.y};}
  Vec operator*(D t)const{return {x*t,y*t};}
  Vec right()const{return {y,-x};}
  D len()const{return hypot(x,y);}
};
struct Face{int i,j,k;};
struct Params{
   bool tri=false,cusp=false;
   D ang[3],a,b,c,s;
   Params(string mode,D aa,D bb,D cc){
      a=aa;b=bb;c=cc;tri=mode=="tri";cusp=mode=="cusp";
      if(cusp){s=sqrt(a*b+b*c+c*a);for(int i=0;i<3;i++)ang[i]=0;}
      else if(tri){ang[0]=rad(a);ang[1]=rad(b);ang[2]=rad(180-a-b);}
      else{ang[0]=ang[1]=0;ang[2]=rad(a);}
   }
   Pool greedy(){
      Pool g;
      if(tri){g.seed(1);for(auto v:ang)g.wedge(1,growth(v));}
      else if(cusp)g.cusp(a,b,c);
      else g.wedge(1,growth(ang[2]));
      return g;
   }
};
struct Core{
  static constexpr D tolerance=2e-12;
  int n;
  vector<Face> F,sortedF;
  D u[SZ],r[SZ],K[SZ],H[SZ][SZ];
  D map4[SZ][4];
  bool anch=false;
  int wall;
  Core(int n,ifstream& in):n(n){
    for(int id=0;id<2*n+1;id++){
       int i,j,k;
       in>>i>>j>>k;
       F.push_back({i,j,k});
       if(i>j)swap(i,j);
       if(j>k)swap(j,k);
       if(i>j)swap(i,j);
       sortedF.push_back({i,j,k});
    }
  }
  void link(int i,int j,D d){
     if(i>=3)H[i][i]+=d;
     if(j>=3)H[j][j]+=d;
     if(i>=3 && j>=3){H[i][j]-=d;H[j][i]-=d;}
  }
  D angles(const Params& params,bool assemble){
    for(int i=3;i<n+3;i++){
      r[i]=exp(u[i]);
      K[i]=2*PI;
      if(assemble)for(int j=3;j<n+3;j++)H[i][j]=anch?0:1./n;
    }
    if(anch)r[2]=1;
    K[2]=0;
    for(auto [i,j,k]:sortedF){
       if(j<wall){
           K[k]-=PI-params.ang[3-i-j];
       }else if(i<wall){
           D x=r[j],y=r[k];
           D th=2*atan(sqrt(y/x));
           K[j]-=th;K[k]-=PI-th;
           if(assemble)link(j,k,sqrt(x*y)/(x+y));
       }else {
           D x=r[i],y=r[j],z=r[k],t=sqrt(x*y*z/(x+y+z));
           D ti=2*atan(t/x),tj=2*atan(t/y);
           K[i]-=ti;K[j]-=tj;K[k]-=PI-ti-tj;
           if(assemble){link(i,j,t/(x+y));link(i,k,t/(x+z));link(j,k,t/(y+z));}
       }
    }
    D err=0;
    for(int i=3;i<n+3;i++)err+=K[i]*K[i];
    return sqrt(err);
  }
  bool iterate(const Params& p){
     anch=!p.tri;wall=anch?2:3;
     for(int i=3;i<n+3;i++)u[i]=0;
     D du[SZ],base[SZ];
     for(int step=0;step<100;step++){
       D err=angles(p,true);
       if(err<tolerance)return true;
       for(int i=3;i<n+3;i++){
         if(!(H[i][i]>1e-14))return false;
         for(int j=i+1;j<n+3;j++){
           D w=H[j][i]/H[i][i];
           for(int k=i+1;k<n+3;k++)H[j][k]-=w*H[i][k];
           K[j]-=w*K[i];
         }
       }
       D scale=1;
       for(int i=n+2;i>=3;i--){
         D y=K[i];
         for(int j=i+1;j<n+3;j++)y-=H[i][j]*du[j];
         du[i]=y/H[i][i];base[i]=u[i];scale=max(scale,abs(du[i])/3.);
       }
       for(int count=0;;count++){
          for(int i=3;i<n+3;i++)u[i]=base[i]-du[i]/scale;
          if(angles(p,false)<err)break;
          if(count>20)return false;
          scale*=2;
       }
     }
     return false;
  }
  bool strip(){
    Params st("cusp",0,0,1);
    if(!iterate(st))return false;
    Vec p[SZ]={};
    bool seen[SZ]={};
    seen[2]=true;
    for(int f=0;f<n;f++){
      for(auto [i,j,k]:F){
         if(j<2){swap(i,j);swap(j,k);}
         else if(k<2){swap(j,k);swap(i,j);}
         if(i>=2||j<2||k<2)continue;
         if(i==0)swap(k,j);
         if(!seen[j]||seen[k])continue;
         p[k]=Vec{(2*i-1)*(1-r[k]),p[j].y+2*sqrt(r[j]*r[k])};
         seen[k]=true;
      }
    }
    for(int f=0;f<n;f++){
       for(auto [i,j,k]:F)if(i>=2&&j>=2&&k>=2){
         if(!seen[i]){swap(i,j);swap(j,k);}
         else if(!seen[j]){swap(j,k);swap(i,j);}
         if(!seen[k]&&seen[i]&&seen[j]){
            Vec dx=(p[j]-p[i])*(1/(r[i]+r[j]));
            D len=(r[i]*r[i]+r[i]*r[j]+r[i]*r[k]-r[j]*r[k])/(r[i]+r[j]);
            D h=2*sqrt(r[i]*r[j]*r[k]*(r[i]+r[j]+r[k]))/(r[i]+r[j]);
            p[k]=p[i]+dx*len+dx.right()*h;
            seen[k]=true;
         }
       }
    }
    for(int i=3;i<n+3;i++){
      if(!seen[i])return false;
      for(int j=2;j<i;j++)if((p[i]-p[j]).len()<r[i]+r[j]-1e-8)return false;
      if(abs(p[i].x)>1-r[i]+1e-8)return false;
      D x=p[i].x,y=p[i].y,d=x*x+y*y+1-r[i]*r[i];
      map4[i][0]=(d-2*x)/(4*r[i]);
      map4[i][1]=(d+2*x)/(4*r[i]);
      map4[i][2]=1/r[i];
      map4[i][3]=y/r[i];
    }
    for(auto [i,j,k]:sortedF){
      if(i<2 && abs(p[k].x-(2*i-1)*(1-r[k]))>1e-8)return false;
      if(j<2 && abs(p[k].x-(2*j-1)*(1-r[k]))>1e-8)return false;
      if(i<2 && j>=2 && abs(p[j].x-(2*i-1)*(1-r[j]))>1e-8)return false;
      if(i>=2 && (abs((p[i]-p[j]).len()-r[i]-r[j])>1e-8 ||
                   abs((p[i]-p[k]).len()-r[i]-r[k])>1e-8))return false;
      if(j>=2 && abs((p[j]-p[k]).len()-r[j]-r[k])>1e-8)return false;
    }
    return true;
  }
  bool build(const Params&p,Pool&v){
    D k[SZ]={};
    if(p.cusp){
        k[0]=p.a;k[1]=p.b;k[2]=p.c;
        for(int i=3;i<n+3;i++){
           k[i]=map4[i][0]*p.a+map4[i][1]*p.b+map4[i][2]*p.c+map4[i][3]*p.s;
           v.seed(k[i]);
        }
        for(auto [x,y,z]:sortedF)v.cusp(k[x],k[y],k[z]);
        return true;
    }
    if(!iterate(p))return false;
    D scale=1;
    if(p.tri){
      D lens[3]={},cot[3];
      for(int j=0;j<3;j++)cot[j]=1/tan(p.ang[j]/2);
      for(auto [x,y,z]:sortedF){
        if(y<3){
           D d=r[z]*cot[3-x-y];lens[x]+=d;lens[y]+=d;
        }else if(x<3)lens[x]+=2*sqrt(r[y]*r[z]);
      }
      for(int j=0;j<3;j++)lens[j]/=(cot[(j+1)%3]+cot[(j+2)%3]);
      scale=(lens[0]+lens[1]+lens[2])/3;
      for(auto L:lens)if(abs(L/scale-1)>1e-7)return false;
    }else {
      // Correct the common scale by both wall-foot lengths. The anchor
      // curvature sensitivity of the angle equations vanishes near theta=pi.
      k[2]=1;
      D A[2]={},B[2]={},cot=1/tan(p.ang[2]/2);
      for(auto [x,y,z]:sortedF){
        if(y<2){A[0]+=cot*r[z];A[1]+=cot*r[z];}
        else if(x<2 && y==2)B[x]+=2*sqrt(r[z]);
        else if(x<2)A[x]+=2*sqrt(r[y]*r[z]);
      }
      D factors[2]={};
      for(int j=0;j<2;j++)factors[j]=(B[j]+sqrt(B[j]*B[j]+4*A[j]*cot))/(2*cot);
      if(abs(factors[0]/factors[1]-1)>1e-7)return false;
      scale=pow((factors[0]+factors[1])/2,2);
    }
    for(int i=3;i<n+3;i++){k[i]=scale/r[i];v.seed(k[i]);}
    for(auto [x,y,z]:sortedF){
      if(y<wall)v.wedge(k[z],growth(p.ang[3-x-y]));
      else v.cusp(k[x],k[y],k[z]);
    }
    return true;
  }
};
int main(int argc,char**argv){
   assert(argc>=2);
   ifstream infile(argv[1]);int n;
   vector<Core> cs;
   while(infile>>n){
      assert(n+3<=SZ);
      cs.emplace_back(n,infile); if(!cs.back().strip()){cerr<<"bad strip "<<cs.size()-1<<"\n";return 1;}
   }
   cerr<<"read cores "<<cs.size()<<"\n";
   string mode;D a,b,c;
   cout<<setprecision(16)<<"domain,a,b,c,n,n_cores,fail,max_gain_relative,prefix,core0,positive_cases\n";
   while(cin>>mode>>a>>b>>c>>n){
      Params p(mode,a,b,c);
      Pool g=p.greedy();
      vector<D> r(n),ss(n);D sum=0;
      for(int i=0;i<n;i++){r[i]=g.pop();sum+=r[i]*r[i];ss[i]=sum;}
      int fail=0,imax=-1,ic=-1,pos=0;D m=-2;
      for(size_t j=0;j<cs.size();j++){
        Pool v;
        if(!cs[j].build(p,v)){fail++;continue;}
        D df=0;
        bool win=false;
        for(int i=0;i<n;i++){
           D y=v.pop();
           df+=(y-r[i])*(y+r[i]);
           D gain=df/ss[i];
           if(gain>m){m=gain;ic=int(j);imax=i+1;}
           if(gain>0)win=true;
        }
        if(win)pos++;
      }
      cout<<mode<<","<<a<<","<<b<<","<<c<<","<<n<<","<<cs.size()<<","<<fail<<","<<m<<","<<imax<<","<<ic<<","<<pos<<"\n";
      if(fail||pos)cerr<<mode<<" "<<a<<" "<<b<<" "<<c<<" "<<n<<" failures "<<fail<<" positives "<<pos<<" best "<<m<<" N="<<imax<<" core="<<ic<<"\n";
   }
}
