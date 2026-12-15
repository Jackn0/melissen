#define main hidden_main
#include "../four/decorations.cpp"
#undef main
#include <fstream>

struct Solver{
 int m,K;
 std::vector<std::array<int,3>> F;
 std::vector<std::array<U,4>> B0;
 U good=0,pruned=0,md=0,nmax=0;
 Solver(int m0,int k):m(m0),K(k),F(2*m+1),B0(m){}
 void load(std::istream&in){
   for(auto&f:F)for(int&i:f){in>>i;require(i>=0&&i<m+3,0);}
   for(auto&v:B0)for(U&w:v){in>>w;require(w<INF/(8*K),0);}
   require(bool(in),0);
 }
 void verify(I x,I y,int dep){
    md=std::max(md,U(dep));
    I s=rt(x+y+x*y);
    U lim=K*S;
    std::vector<U> r={x.lo,S,y.lo};
    for(auto [a,b,c,d]:B0){
        U z=b+U((B(a)*x.lo+B(c)*y.lo+B(d)*s.lo)/S);
        if(z>=lim){pruned++;return;}
        r.push_back(std::max(S,z));
    }
    Fill u(false,512);
    for(int i=0;i<m;i++)u.disk(r[i+3]);
    for(auto [i,j,k]:F)u.C(r[i],r[j],r[k]);
    while(u.queue.top().k<lim){
        auto [k,a,b,c,w]=u.queue.top();u.queue.pop();
        u.disk(k);
        u.C(a,b,k);u.C(b,c,k);u.C(c,a,k);
    }
    int n=u.used;
    Fill l(true,n);
    l.C(x.hi,S,y.hi);l.run(n);
    bool ok=true;
    for(int j=m;j<=n;j++)if(l.val[j]<=u.val[j]){ok=false;break;}
    if(ok){good++;nmax=std::max(nmax,U(n));return;}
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
 int K=std::stoi(argv[1]); require(K>1&&K<=128,0);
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
