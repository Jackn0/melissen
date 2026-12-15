// Entire cusp cone after three rigorously enclosed strip normalizations.
#define main decorations_main
#include "decorations.cpp"
#undef main
#include <fstream>

struct Scan{
    int m,n;
    std::vector<std::array<int,3>> f;
    std::vector<std::array<U,4>> rows;
    U leaves=0,depth=0;
    Scan(int k,int top):m(k),n(top),f(2*m+1),rows(m){}
    void load(std::istream &in){
        for(auto& face:f)for(auto&i:face){in>>i;require(i>=0&&i<m+3,0);}
        for(auto& row:rows)for(auto&x:row){in>>x;require(x<INF/10,0);}
        require(bool(in),0);
    }
    void test(I x,I y,int level){
        if(x.hi<y.lo)return;
        I b=sq(x),c=sq(y),s=rt(b+c+b*c);
        Fill l(true,n),u(false,n);
        l.C(S,b.hi,c.hi);l.run(n);
        std::vector<U> r(m+3);
        r[0]=S;r[1]=b.lo;r[2]=c.lo;
        for(int i=0;i<m;i++){
            auto [a0,a1,a2,a3]=rows[i];
            U k=a0+U((B(a1)*b.lo+B(a2)*c.lo+B(a3)*s.lo)/S);
            r[3+i]=std::max(k,S);
            u.disk(r[3+i]);
        }
        if(n>m){
            for(auto [i,j,k]:f)u.C(r[i],r[j],r[k]);
            u.run(n);
        }
        bool good=true;
        for(int i=m;i<=n;i++){
            if(l.val[i]<=u.val[i]){good=false;break;}
        }
        if(good){leaves++;depth=std::max(depth,U(level));return;}
        if(level>65)throw std::runtime_error("unresolved");
        if(x.hi-x.lo>=y.hi-y.lo){
            U mid=(x.lo+x.hi)/2;
            test({x.lo,mid},y,level+1);test({mid,x.hi},y,level+1);
        }else{
            U mid=(y.lo+y.hi)/2;
            test(x,{y.lo,mid},level+1);test(x,{mid,y.hi},level+1);
        }
    }
};
int main(int argc,char**argv){
    if(argc<3)return 1;
    int n=std::stoi(argv[1]);
    require(n>0&&n<1000,0);
    for(int k=2;k<argc;k++){
        std::ifstream f(argv[k]);
        int m,count;f>>m>>count;require(bool(f)&&m>=3&&m<=n&&count>=1,0);
        Scan s(m,n);
        for(int i=0;i<count;i++){
            s.load(f);
            s.test({0,S},{0,S},0);
        }
        std::string extra;
        require(!(f>>extra),0);
        std::cout<<"Core "<<m<<", up to "<<n<<", graphs "<<count<<", leaves "<<s.leaves<<", depth "<<s.depth<<std::endl;
    }
    return 0;
}
