// Interval proof for one nonrecursive core decorated by recursive disks.
// Build: clang++ -std=c++17 -O3 decorations.cpp -o decorations
// Usage: ./decorations 8 [M|P|W|WC|WL|L|LA|LB]
// All proof comparisons use integers. See DECORATIONS.md.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <stdexcept>
#include <string>
#include <vector>
using U=std::uint64_t;
using B=unsigned __int128;
constexpr U S=U(1)<<36, INF=U(1)<<60;
constexpr B SS=B(S)*S;
U require(bool good,U x){ if(!good) throw std::runtime_error("range"); return x; }
U root(B n){
    // A heuristic seed only. Both characterizing inequalities are checked.
    U k=U(std::sqrt((long double)n));
    while(B(k)*k>n) --k;
    while(B(k+1)*(k+1)<=n) ++k;
    return require(B(k)*k<=n && B(k+1)*(k+1)>n,k);
}
U divr(B x,U y,bool up){
    if(!y) return INF;
    return U(std::min<B>(INF,(x+(up?y-1:0))/y));
}
struct I{
    U lo,hi;
    I(U a,U b):lo(a),hi(b){ require(a<=b && b<INF,0); }
    I(int x=0):I(x*S,x*S){}
};
I operator+(I x,I y){return {x.lo+y.lo,x.hi+y.hi};}
U minus0(U a,U b){return a>b?a-b:0;}
I operator-(I x,I y){return {minus0(x.lo,y.hi),minus0(x.hi,y.lo)};}
I operator*(I x,I y){return {divr(B(x.lo)*y.lo,S,false),divr(B(x.hi)*y.hi,S,true)};}
I operator/(I x,I y){return {divr(B(x.lo)*S,y.hi,false),divr(B(x.hi)*S,y.lo,true)};}
I unitratio(I x,I y){
    return {std::min(S,divr(B(x.lo)*S,y.hi,false)),std::min(S,divr(B(x.hi)*S,y.lo,true))};
}
I sq(I x){return x*x;}
I rt(I x){return {root(B(x.lo)*S),root(B(x.hi)*S)+1};}
bool disjoint(I x,I y){return x.lo>y.hi || y.lo>x.hi;}
using Tri=std::array<I,3>;
I one(1);
struct Gap{
    U k,a,b,c; // c==0 for wedges only when a special flag is set
    bool wedge;
    bool operator<(const Gap&o) const{return k>o.k;}
};
struct Fill{
    bool lower; // lower area uses upper curvature
    std::priority_queue<Gap> queue;
    std::vector<B> val;
    B sum=0;
    int used=0;
    Fill(bool low,int n):lower(low),val(n+1){}
    void disk(U k){
        require(k>=S,0);
        U r=divr(SS,k,!lower);
        if(k==INF && lower) r=0;
        sum+=B(r)*r;
        val.at(++used)=sum;
    }
    void W(U k,U t){ // t = parameter, not its square
        U tt=divr(B(t)*t,S,!lower);
        queue.push({divr(B(k)*S,tt,lower),k,t,0,true});
    }
    void C(U a,U b,U c){
        U k=a+b+c+2*(root(B(a)*b+B(b)*c+B(c)*a)+int(lower));
        queue.push({std::min(INF,k),a,b,c,false});
    }
    void run(int n){
        while(used<n){
            auto [k,a,b,c,isw]=queue.top();queue.pop();
            disk(k);
            if(used==n) break;
            if(isw){ W(k,b); C(0,a,k); C(0,a,k); }
            else { C(k,b,c); C(a,k,c); C(a,b,k); }
        }
    }
    void triangle(Tri t){
        disk(S);
        for(int i=0;i<3;i++) W(S,t[i].lo);
    }
    void angle(I t){
        disk(S);
        W(S,t.lo);
        C(0,sq(t).hi,S); C(0,sq(t).hi,S);
    }
    // A,B,C exterior with A a pole, and ring B-C-F-G-E.
    // Only possible wedge face (two straight walls) handled separately below.
    void P(U A,U B,U Cc,U D,U E,U F,U G,I t=I(0),int wedge=0){
        disk(D);disk(E);disk(F);disk(G);
        if(wedge==1) W(E,t.hi); else C(A,B,E);
        C(A,E,G); C(A,G,F); C(A,F,Cc);
        if(wedge==2) W(D,t.hi); else C(D,B,Cc);
        C(D,Cc,F); C(D,F,G); C(D,G,E); C(D,E,B);
    }
};
U bend(I r){return std::max(S,divr(SS,r.hi,false));}
struct Cover {
    int n;
    std::string type;
    U pass=0,outside=0;
    int maxdepth=0;
    std::vector<U> failed;
    Cover(int n_,std::string t):n(n_),type(t),failed(n_+1){}
    bool setup(I x,I y,Fill &l,Fill &u){
        if(type=="M"){
            I t=x,v=y,w=unitratio(1-t*v,t+v);
            if(t.hi<v.lo||v.hi<w.lo)return false;
            l.triangle({t,v,w});
            U a=bend((1+t)/((1+v)*(1+w)));
            U b=bend((1+v)/((1+t)*(1+w)));
            U c=bend((1+w)/((1+t)*(1+v)));
            u.disk(a);u.disk(b);u.disk(c);
            u.W(a,t.hi);u.W(b,v.hi);u.W(c,w.hi);
            u.C(0,a,b);u.C(0,b,c);u.C(0,c,a);u.C(a,b,c);
        }else if(type=="P"){
            I d=x,v=y,M=1-d*d,K=M+v*v,z=v/(2-v);
            if((d+v).lo>=S)return false;
            Tri r={z*(1+d)/(1-d),z*(1-d)/(1+d),M/(v*(2-v)*K)};
            I mid=z*M/K;
            Tri t,w={v+d,v-d,1-v};
            for(int i=0;i<3;i++){
                if(r[i].lo>=S)return false;
                I e=2*w[i]/((2-v)*rt(K)),h=1-r[i];
                t[i]=unitratio(e,h+rt(sq(e)+sq(h)));
            }
            l.triangle(t);
            U a=bend(r[0]),b=bend(r[1]),c=bend(r[2]),e=bend(mid);
            u.disk(a);u.disk(b);u.disk(c);u.disk(e);
            u.W(a,t[0].hi);u.W(b,t[1].hi);u.W(c,t[2].hi);
            u.C(0,a,e);u.C(0,e,b);u.C(0,b,c);u.C(0,c,a);
            u.C(a,c,e);u.C(b,c,e);
        }else if(type=="W"){
            I t=x,z=(1+t)/(1-t+rt(1+t*t));
            I den=1-t*t+t*z;
            if(den.lo==0) throw std::runtime_error("bisect W domain first");
            U a=bend(sq(z/den)),b=bend(sq(1/den)),c=sq(t).lo;
            l.angle(t);
            u.disk(a);u.disk(b);u.disk(b);
            u.W(a,t.hi);u.C(0,a,b);u.C(0,a,b);u.C(0,b,c);u.C(0,b,c);
            u.C(a,b,b);u.C(b,b,c);
        }else if(type=="WC"||type=="WL"){
            I t=x,r=y;
            I a=1-(1-t)*r,b=(1+t*r)/(1+t);
            l.angle(t);
            if(type=="WC"){
                I q=r*(1+a)/(1+t);
                if(disjoint(sq(b*a),sq(b*t*q)+q*(1+t*t*q)*(a*a+q)))return false;
                u.P(sq(t).lo,0,0,bend(sq(a)),bend(sq(b)),bend(sq(b)),bend(q),t,2);
            }else{
                I v=(1+t*a)/((1+t)*(1+t*t*r)),den=a*(1+t)+(1-t);
                den.lo=std::max(den.lo,(1+t*t).lo);
                I w=r*(1+t*a)/den;
                if(disjoint(4*sq(a*v*b),4*a*v*sq(b*w)+sq(sq(w))*sq(a+v)))return false;
                u.P(0,0,sq(t).lo,bend(sq(b)),bend(sq(a)),bend(sq(v)),bend(sq(w)),t,1);
            }
        }else if(type=="L"||type=="LA"||type=="LB"){
            if(type!="LB" && x.hi<y.lo)return false;
            I a=type=="LB"?x:1,b=type=="LB"?1:x,c=y;
            l.C(a.hi,b.hi,c.hi);
            I s=rt(a*b+b*c+c*a);
            if(type=="L"){
                I z=2*rt(2)*s;
                U A=(a+2*(b+c)+z).lo,B=(b+2*(c+a)+z).lo,C=(c+2*(a+b)+z).lo;
                u.disk(A);u.disk(B);u.disk(C);
                for(int i=1;i<8;i++)u.C(i&1?A:a.lo,i&2?B:b.lo,i&4?C:c.lo);
            }else{
                I k=rt(5)-1,r=k*k/8,g=(k-1)/2;
                U D=(a+k*k*(b+c)+2*k*s).lo;
                U E=(c+(a+b+k*s)/(2*r)).lo;
                U F=(b+(a+c+k*s)/(2*r)).lo;
                U G=((a+k*s+k*(b+c)/2)/(2*g)).lo;
                u.P(a.lo,b.lo,c.lo,D,E,F,G);
            }
        }else throw std::runtime_error("unknown type");
        return true;
    }
    void check(I x,I y,int depth){
        maxdepth=std::max(maxdepth,depth);
        Fill l(true,n),u(false,n);
        if(!setup(x,y,l,u)){outside++;return;}
        int start=u.used;
        l.run(n); u.run(n);
        int bad=0;
        for(int i=start;i<=n;i++)if(l.val[i]<=u.val[i]){bad=i;break;}
        if(!bad){pass++;return;}
        failed[bad]++;
        if((x.hi-x.lo>=y.hi-y.lo && x.hi-x.lo<2)||depth>=68){
            std::cerr<<"unresolved type "<<type<<" count "<<bad<<" box "
            <<x.lo<<" "<<x.hi<<" "<<y.lo<<" "<<y.hi<<std::endl;
            throw std::runtime_error("unresolved");
        }
        if(x.hi-x.lo>=y.hi-y.lo){
            U mid=(x.lo+x.hi)/2;
            check({x.lo,mid},y,depth+1);check({mid,x.hi},y,depth+1);
        }else{
            U mid=(y.lo+y.hi)/2;
            check(x,{y.lo,mid},depth+1);check(x,{mid,y.hi},depth+1);
        }
    }
    void run(){
        if(type=="M")check({S/2,S},{S/4,S},0);
        else if(type=="P")check({0,S/2},{S/2,S},0);
        else if(type=="W"){check({0,S/2},0,0);check({S/2,S},0,0);}
        else check({0,S},{0,S},0);
        std::cout<<type<<" N<="<<n<<" pass="<<pass<<" exterior="<<outside<<" depth="<<maxdepth<<" first_fail_counts=";
        for(int i=1;i<=n;i++)if(failed[i])std::cout<<i<<":"<<failed[i]<<",";
        std::cout<<std::endl;
    }
};
int main(int argc,char**argv){
    if(argc<2)return 1;
    int n=std::stoi(argv[1]); if(n<4||n>10000)return 2;
    if(argc==3)Cover(n,argv[2]).run();
    else for(auto t:{"M","P","W","WC","WL","L","LA","LB"})Cover(n,t).run();
    return 0;
}
