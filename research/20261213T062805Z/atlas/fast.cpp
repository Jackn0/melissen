// Native bounded-integer implementation of the root proof. Floating point
// Newton solves and radical guesses are never used without integer checking.
#include "guess.cpp"
#include <array>
#include <vector>
#include <iostream>
#include <string>
#include <chrono>
#include <stdexcept>
using namespace std;
using Z=long long;
using W=__int128_t;
using UW=__uint128_t;
constexpr int K=16;
constexpr Z T=1LL<<26,Q=1LL<<34,U=1LL<<23;
static_assert((W(-1)>>25)==-1,"arithmetic shift");
inline void need(bool b){if(!b)throw runtime_error("range or syntax");}
inline Z divi(W a,W b,bool upper=false){
 need(a>=0&&b>0);
 W q=(a+(upper?b-1:0))/b;
 need(q>=0&&q<(W(1)<<61));return q;
}
inline Z rt(W x){
 need(x>=0&&x<(W(1)<<125));
 auto g=Z(sqrt(double(x)));
 while(W(g)*g>x)--g;
 while(W(g+1)*(g+1)<=x)++g;
 need(g>=0&&W(g)*g<=x&&W(g+1)*(g+1)>x);return g;
}
inline W up(W x,int k){return -((-x)>>k);}
inline W ab(W x){return x<0?-x:x;}
inline int shift(W mx){
 need(mx>=0);
 Z hi=Z(mx>>64);
 return hi?128-__builtin_clzll(hi)-48:
   (mx?max(0,64-__builtin_clzll((unsigned long long)mx)-48):0);
}
struct Complex{
 W a=1,b=1,c=0,d=0;
 inline void step(W x,W y,W z){
   // multiply by [x,y] + i*z. Downscale by common powers of two
   // with outward rounding, preserving the signs certified.
   W A=a*(a>=0?x:y)-d*z;
   W B=b*(b>=0?y:x)-c*z;
   W C=c*(c>=0?x:y)+a*z;
   W D=d*(d>=0?y:x)+b*z;
   int s=shift(max({ab(A),ab(B),ab(C),ab(D)}));
   a=A>>s;b=up(B,s);c=C>>s;d=up(D,s);
 }
};
inline Z ta(Z b,Z c,bool hi){return b+c==0?T:min(T,divi(T*T-b*c,b+c,hi));}
struct Face{int x,y,z;};
struct Witness{
 Z X[K];double values[K];bool ok=false,tried=false;
};
struct Pile{
 // bounded frontier. Only the small prefix matters.
 struct Node{Z r,x,y,z; bool operator<(const Node&v)const{return r<v.r;}};
 int top=0;Node q[4*K+8];Z t[3];bool high;
 inline void add(Z x,Z y,Z z){
   Z a=0;
   if(y<0)a=divi(W(z)*t[5+x+y]*t[5+x+y],T*T,high);
   else if(y&&z){
     if(x<0)a=divi(W(y)*z,y+z+2*(rt(W(y)*z)+!high),high);
     else if(x>0){
        W abc=W(x)*y*z;
        a=divi(abc,W(x)*y+W(y)*z+W(z)*x+2*(rt(abc*(x+y+z))+!high),high);
     }
   }
   need(a<=64*U&&top<4*K+8);
   q[top++]={a,x,y,z};
   push_heap(q,q+top);
 }
 inline Z pop(bool spawn){
   need(top>0);pop_heap(q,q+top);
   auto [r,a,b,c]=q[--top];
   if(spawn){add(a,b,r);add(a,c,r);add(b,c,r);}
   return r;
 }
};
int first,last,m,nf;
struct Bounds{
 Z b,B,c,C;
 Z radii[K+1]{},sum[K+1]{},t[3]{};
 int flag=0;
};
struct Tree{
 Bounds box;
 int left=-1,right=-1;
};
vector<Tree> tree;
Bounds evaluate(Z b,Z B,Z c,Z C){
 Bounds t{b,B,c,C};
 t.t[0]=ta(b,c,true);t.t[1]=B;t.t[2]=C;
 if(B<c||b>t.t[0]||T*T-B*C>T*(B+C)){t.flag=1;return t;}
 Pile g;g.high=false;
 g.t[0]=ta(B,C,false);g.t[1]=b;g.t[2]=c;
 g.add(-3,-2,U);g.add(-3,-1,U);g.add(-2,-1,U);
 t.radii[1]=U;t.sum[1]=U*U;
 for(int k=2;k<=last;k++){
   Z u=g.pop(k<last);
   t.radii[k]=u;t.sum[k]=t.sum[k-1]+u*u;
 }
 if(t.radii[last]*5>=U)t.flag=2;
 return t;
}
int newnode(Z b,Z B,Z c,Z C){
 int i=tree.size();need(i<2000000);tree.push_back({evaluate(b,B,c,C)});return i;
}
void split(int i){
 auto u=tree[i].box;
 int j,k;
 if(u.B-u.b>=u.C-u.c){
    Z t=(u.B+u.b)/2;need(t>u.b);
    j=newnode(u.b,t,u.c,u.C);k=newnode(t,u.B,u.c,u.C);
 }else{
    Z t=(u.C+u.c)/2;need(t>u.c);
    j=newnode(u.b,u.B,u.c,t);k=newnode(u.b,u.B,t,u.C);
 }
 tree[i].left=j;tree[i].right=k;
}
Z count1[10]={};int depth=0;
struct Graph{
 int flat[6*K+3];array<Face,2*K+1> face;int anchor,corner[3],degree[K];
 struct Term{int j,k;};Term terms[K][K+4];
 void read(const string&s){
    string::size_type p=0;
    for(int i=0;i<m;i++)degree[i]=0;
    for(auto &v:corner)v=-1;
    for(int i=0;i<nf;i++){
       int *t=flat+3*i;
       for(int j=0;j<3;j++){
          while(p<s.size()&&(s[p]<'0'||s[p]>'9'))++p;
          need(p<s.size());int a=0;
          while(p<s.size()&&s[p]>='0'&&s[p]<='9'){a=a*10+s[p++]-'0';need(a<m+3);}
          t[j]=a;
       }
       sort(t,t+3);
       int a=t[0]-3,b=t[1]-3,c=t[2]-3;
       need(a<b&&b<c&&c>=0);
       face[i]={a,b,c};
       if(b<0)corner[-3-b-a]=c;
       auto link=[&](int j,int u,int v){if(j>=0){need(degree[j]<K+4);terms[j][degree[j]++]={u,v};}};
       link(a,b,c);link(b,a,c);link(c,a,b);
    }
    need(s.find_first_of("0123456789",p)==string::npos);
    for(int v:corner)need(v>=0);
    anchor=corner[0];
 }
 bool valid(const Z *X,Z b,Z c,bool hi){
   Z t[3]={0,b,c};
   for(int i=0;i<m;i++)if(i!=anchor){
     Complex v;
     for(int e=0;e<degree[i];e++){
       auto [u,w]=terms[i][e];
       if(w<0){
          Z a=t[-3-w-u];v.step(T*T-a*a,T*T-a*a,2*T*a);
       }else if(u<0){
          v.step(X[i],X[i],X[w]);
       }else{
          Z h=rt(W(X[i])*X[i]+W(X[u])*X[u]+W(X[w])*X[w]);
          v.step(W(X[i])*h,W(X[i])*(h+1),W(X[u])*X[w]);
       }
       if(hi&&v.c<0)return false;
       if(!hi&&v.d<0)break;
     }
     if(hi?v.c<=0:v.d>=0)return false;
   }
   return true;
 }
 void prepare(Witness &v,Z b,Z c,bool hi,Witness* seed){
   if(v.tried)return;
   v.tried=true;
   int prior=seed&&seed->ok;
   if(guess(m,nf,flat,anchor,b/double(T),c/double(T),hi?1:-1,prior,prior?seed->values:nullptr,v.values))return;
   for(int i=0;i<m;i++){
     double x=v.values[i];
     if(!(x>0&&x<8.00001))return;
     v.X[i]=Z(round(x*Q));
     if(v.X[i]<1||v.X[i]>8*Q)return;
   }
   v.ok=v.X[anchor]==Q&&valid(v.X,b,c,hi);
 }
 Z scale(const Z*X,const Z*Y,const Z*t){
   Z R=U;
   Z lo[3]={},hi[3]={};
   for(int j=0;j<m;j++)R=max(R,divi(W(X[j])*X[j],W(Q)*Q/U));
   for(int j=0;j<nf;j++){
     auto [u,i,k]=face[j];
     if(u<0&&i>=0){
       lo[u+3]+=divi(W(X[i])*X[k],W(Q)*Q/U);
       hi[u+3]+=divi(W(Y[i])*Y[k],W(Q)*Q/U,true);
     }
   }
   for(int i=0;i<3;i++)if(t[i]){
      Z w=max(Z(0),lo[(i+2)%3]+lo[(i+1)%3]-hi[i]);
      Z base=divi(W(X[corner[i]])*X[corner[i]],W(Q)*Q/U);
      W z=(W(T)*T-t[i]*t[i])*w/(2*T*t[i]);
      if(z>=64*U)return 64*U;
      R=max(R,base+Z(z));
   }
   return min(R,64*U);
 }
 int test(const Bounds&u,Witness&x,Witness&y,Witness*seedx,Witness*seedy){
   if(u.flag)return u.flag;
   prepare(y,u.B,u.C,true,seedy);
   if(!y.ok)return 0;
   Z R=U,a[K],low=64*U;
   for(int j=0;j<m;j++){
      a[j]=divi(W(y.X[j])*y.X[j],W(Q)*Q/U,true);
      low=min(low,a[j]);
   }
   if(low<=u.radii[last])return 3;
   prepare(x,u.b,u.c,false,seedx);
   if(!x.ok)return 0;
   for(int j=0;j<m;j++)if(x.X[j]>y.X[j])return 0;
   R=scale(x.X,y.X,u.t);
   if(low*U<=R*u.radii[last])return 4;
   Pile f;
   if(m<last){
     f.high=true;copy(u.t,u.t+3,f.t);
     auto r=[&](int k)->Z{return k<0?-4-k:a[k];};
     for(int j=0;j<nf;j++){
        auto [i,k,l]=face[j];f.add(r(i),r(k),r(l));
     }
   }
   W total=0;
   for(int j=0;j<m;j++)total+=W(a[j])*a[j];
   for(int k=m;k<=last;k++){
      if(k>m){
        Z w=f.pop(k<last);low=min(low,w);total+=W(w)*w;
      }
      if(k>=first&&low*U>R*u.radii[k]&&total*U*U>=W(R)*R*u.sum[k])return 0;
   }
   return 5;
 }
 bool prove(int i,int h,Witness &x,Witness&y,Witness*seedx,Witness*seedy){
    depth=max(depth,h);
    int k=test(tree[i].box,x,y,seedx,seedy);
    if(k){count1[k]++;return true;}
    if(h>=40)return false;
    if(tree[i].left<0)split(i);
    Witness y1,x1;
    count1[0]++;
    return prove(tree[i].left,h+1,x,y1,seedx,&y)&&prove(tree[i].right,h+1,x1,y,&x,seedy);
 }
};
int main(int argc,char**argv){
 if(argc<4)return 2;
 m=atoi(argv[1]);first=atoi(argv[2]);last=atoi(argv[3]);
 int start=argc>=5?atoi(argv[4]):0,stop=argc>=6?atoi(argv[5]):2000000;
 need(3<=m&&m<=first&&first<=last&&last<=K&&0<=start&&start<stop);
 nf=2*m+1;
 tree.reserve(40000);newnode(T*2/5,T,0,T);
 auto t0=chrono::steady_clock::now();
 int k=0,n=0,fail=0;
 auto out=[&](const char *name){
    cout<<name<<" "<<m<<" "<<first<<" "<<last<<" "<<start<<" "<<k<<" "<<n<<" "<<fail;
    for(int j=0;j<6;j++)cout<<" "<<count1[j];
    cout<<" "<<tree.size()<<" "<<depth<<" "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
 };
 string s;
 while(k<stop&&getline(cin,s)){
   if(k++<start)continue;
   Graph p;p.read(s);
   Witness x,y;
   if(!p.prove(0,0,x,y,nullptr,nullptr)){
      fail++;cout<<"unresolved "<<k-1<<endl;
   }
   n++;
   if(k%1000==0)out("progress");
 }
 if(!fail)need(n+count1[0]==count1[1]+count1[2]+count1[3]+count1[4]+count1[5]);
 out("done");return fail?1:0;
}

