#define main hidden_main
#include "../20261213T062805Z/four/decorations.cpp"
#undef main
#include <fstream>
// Triangular greedy-address bends are positive linear combinations of x,1,y,sqrt(xy+x+y).
using Vec=std::array<U,4>;
constexpr U bound=U(1)<<24;
struct Linear{
 Vec c;
 Linear(int j):c{0,0,0,0}{if(j>=0)c[j]=1;}
 Linear operator+(const Linear&other)const{
    Linear out(-1);
    for(int i=0;i<4;i++)out.c[i]=require(c[i]+other.c[i]<bound,c[i]+other.c[i]);
    return out;
 }
 U at(const Vec&q)const{
    B v=0;
    for(int i=0;i<4;i++)v+=B(c[i])*q[i];
    return require(v<INF,U(v));
 }
};
struct State{
 Linear a,b,c,s,k;
 U key;
 State(Linear A,Linear B0,Linear C,Linear H,const Vec&q):a(A),b(B0),c(C),s(H),k(a+b+c+s+s),key(k.at(q)){}
 bool operator<(const State&o) const{return key>o.key;}
};
struct Solver{
 int m,K;
 std::vector<std::array<int,3>> F;
 std::vector<Vec> data;
 U good=0,pruned=0,md=0,nmax=0;
 Solver(int m0,int k):m(m0),K(k),F(2*m+1),data(m){}
 void load(std::istream&in){
   for(auto&f:F)for(int&i:f){in>>i;require(i>=0&&i<m+3,0);}
   for(auto&v:data)for(U&w:v){in>>w;require(w<INF/(8*K),0);}
   require(bool(in),0);
 }
 int upper(U x,U y,Fill&u,int n){
   U s=root(B(x)*y+B(S)*(x+y));
   std::vector<U> r={x,S,y};
   for(auto [a,b,c,d]:data){
        U z=b+U((B(a)*x+B(c)*y+B(d)*s)/S);
        if(n==0&&z>=K*S)return -1;
        r.push_back(std::max(S,z));
   }
   for(int i=0;i<m;i++)u.disk(r[i+3]);
   for(auto [i,j,k]:F)u.C(r[i],r[j],r[k]);
   if(n>0) u.run(n);
   else while(u.queue.top().k<K*S){
        auto [k,a,b,c,w]=u.queue.top();u.queue.pop();
        u.disk(k);
        u.C(a,b,k);u.C(b,c,k);u.C(c,a,k);
   }
   return u.used;
 }
 bool test(I x,I y){
    std::array<Fill,4> u={Fill(false,512),Fill(false,512),Fill(false,512),Fill(false,512)};
    int n=upper(x.lo,y.lo,u[0],0);
    if(n<0){pruned++;return true;}
    U X=(x.lo+x.hi)/2,Y=(y.lo+y.hi)/2;
    U s=root(B(X)*Y+B(S)*(X+Y));
    Vec mid={X,S,Y,s};
    std::priority_queue<State> q;
    q.emplace(0,1,2,3,mid);
    std::array<Vec,4> pts;
    for(int j=0;j<4;j++){
       U a=j&1?x.hi:x.lo,b=j&2?y.hi:y.lo;
       U h=divr(B(a)*(Y+S)+B(b)*(X+S)+B(S)*(X+Y),2*s,true);
       require(h<INF,0);
       pts[j]={a,S,b,h};
    }
    B sum=0;
    B sub[4]={};
    for(int i=1;i<=n;i++){
       auto [a,b,c,h,k,d]=q.top();q.pop();
       require(d>=S,0);
       U lo=divr(SS,d,false),hi=divr(SS,d,true);
       U cube=U((B(hi)*hi*hi+SS-1)/SS);
       sum+=3*B(lo)*lo;
       for(int j=0;j<4;j++){
          sub[j]+=2*B(cube)*k.at(pts[j]);
          if(i<m)continue;
          if(j&&u[j].used==0) upper(pts[j][0],pts[j][2],u[j],n);
          if(sum<=sub[j]+u[j].val[i])return false;
       }
       if(i<n){
         q.emplace(a,b,k,h+a+b,mid);
         q.emplace(a,c,k,h+a+c,mid);
         q.emplace(b,c,k,h+b+c,mid);
       }
    }
    good++;nmax=std::max(nmax,U(n));return true;
 }
 void verify(I x,I y,int dep){
    md=std::max(md,U(dep));
    if(test(x,y))return;
    require(dep<75,0);
    if(B(x.hi-x.lo)*(S+y.lo)>=B(y.hi-y.lo)*(S+x.lo)){
        U m=(x.hi+x.lo)/2;require(x.lo<m&&m<x.hi,0);
        verify({x.lo,m},y,dep+1);verify({m,x.hi},y,dep+1);
    }else{
        U m=(y.hi+y.lo)/2;require(y.lo<m&&m<y.hi,0);
        verify(x,{y.lo,m},dep+1);verify(x,{m,y.hi},dep+1);
    }
 }
};
int main(int argc,char**argv){
 if(argc<3)return 1;
 int K=std::stoi(argv[1]); require(K>1&&K<=192,0);
 for(int j=2;j<argc;j++){
    std::ifstream in(argv[j]);
    int m,n;in>>m>>n;require(bool(in)&&n>0&&m>=3&&m<=16,0);
    Solver s(m,K);
    for(int i=0;i<n;i++){
       s.load(in);
       s.verify({0,S},{S,K*S},0);
    }
    std::string other;require(!(in>>other),0);
    std::cout<<"OK K="<<K<<" m="<<m<<" graphs="<<n<<" leaves="<<s.good<<" pruned="<<s.pruned<<" depth="<<s.md<<" largest_count="<<s.nmax<<std::endl;
 }
}
