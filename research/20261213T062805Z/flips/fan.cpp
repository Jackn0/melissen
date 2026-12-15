// Six permutations. Rigorous proof for all triangle coefficients if complete.
#include "../edge/dyadic.hpp"
#include <ctime>
#include <cstdlib>
using namespace std;
using Box=array<I,6>;
Z calls=0,ok=0,out=0;
int depth=0;
I point(Z x){return I(x,x);}
I hi(I x){return point(x.b);}
I lo(I x){return point(x.a);}
I cosq(I a,I b,I c){
    return (root((a+b+a*b)*(b+c+b*c))-1)/(1+b);
}
bool outside(I a,I b,I c){
    if(a.a>c.b)return true;
    auto P=(1+hi(a))*(1+hi(c));
    if(P.b<2*S||P.b<S+b.a)return true;
    auto d=max(0LL,min(S,(P/(1+lo(b))-1).b));
    return (cosq(hi(a),hi(b),hi(c))+cosq(hi(a),point(d),hi(c))).b<0 ||
           (cosq(lo(a),lo(b),lo(c))+cosq(lo(a),0,lo(c))).a>0;
}
constexpr int prm[6][3]={{0,1,2},{1,0,2},{2,0,1},{0,2,1},{1,2,0},{2,1,0}};
// convex interpolation via partial boxes
I lerp(I a,I b,I x){
    Z l=lo(a).a, r=lo(b).a;
    Z L=a.b,R=b.b;
    return I(l+low(W(r-l)*(r>l?x.a:x.b)),L+high(W(R-L)*(R>L?x.b:x.a)));
}
bool verify(const Box&v){
    auto [a,b,c,x,y,z]=v;
    I g=a+b+c+2*root(a*b+b*c+a*c);
    Z A[12],B[24];
    int i=0,j=0;
    auto visit=[&](I p,I q,I r,bool pay){
        I t[3]={p,q,r};
        I m=(p+q+r)*rat(2,3);
        I s=root(p*q+q*r+r*p)*rat(11547,10000);
        for(auto &id:prm){
            auto u=t[id[0]],w=t[id[1]],h=t[id[2]];
            I K=lerp(lerp(w+h,lerp(h+(u+w)*rat(1,2),m,y),x),s,z);
            if(pay)A[i++]=K.b;
            else B[j++]=max(0LL,K.a);
        }
    };
    visit(a,b,1,true);visit(c,b,1,true);
    visit(a,b,c,false);visit(g,b,c,false);visit(a,g,c,false);visit(a,b,g,false);
    sort(A,A+12,greater<Z>());sort(B,B+24,greater<Z>());
    if(B[23]<S/128)return false;
    W sum=0;
    constexpr W S3=W(S)*S*S;
    for(int k=0;k<12;k++){
        auto q=[&](Z x){return S3/(W(x)*x);};
        sum+=2*q(A[k])-q(B[k*2])-q(B[2*k+1])-2;
        if(sum<0)return false;
    }
    return true;
}
void run(Box v,int dep=0){
    calls++;
    depth=max(dep,depth);
    auto [a,b,c,x,y,z]=v;
    if(outside(a,b,c)){out++;return;}
    if(verify(v)){ok++;return;}
    double s=0;
    const double pr[]={1.,.9,1.,.45*(1-z.mid()),.25*x.mid()*(1-z.mid()),.57};
    int k=-1;
    for(int i=0;i<6;i++){
        double w=pr[i]*(v[i].b-v[i].a);
        if(w>s){k=i;s=w;}
    }
    if(k<0||dep>=80||v[k].b-v[k].a<=1){
        printf("FAIL %lld %d",calls,dep);
        for(auto b:v)printf(" %.10f:%.10f",b.a*1./S,b.b*1./S);
        puts("");exit(1);
    }
    auto m=(v[k].a+v[k].b)/2;
    auto t=v;
    v[k].b=m;t[k].a=m;
    run(v,dep+1);run(t,dep+1);
}
int main(int argc,char**argv){
    Box v;
    for(auto&b:v)b=I(0,S);
    int n=argc>1?atoi(argv[1]):16;
    int beg=argc>2?atoi(argv[2]):0;
    int end=argc>3?atoi(argv[3]):n;
    if(n<1||beg<0||beg>=end||end>n||n>1000000)return 1;
    for(int i=beg;i<end;i++){
        v[0]=I(rat(i,n).a,rat(i+1,n).b);
        run(v);
        printf("ok %d/%d calls %lld pass %lld out %lld depth %d %.2f\n",i+1,n,calls,ok,out,depth,clock()*1./CLOCKS_PER_SEC);
        fflush(stdout);
    }
}
