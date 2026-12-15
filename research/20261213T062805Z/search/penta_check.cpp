// Independent finite part. 36 dyadic places, direct endpoint enclosures.
// Lengths scaled by 1 here. The unknown in the events is the squared threshold.
#include "../edge/dyadic.hpp"
#include <vector>
#include <utility>
#include <iostream>
using namespace std;
constexpr Z hi=S/16,lo=S/(192*192);
struct Cut{Z x,delta; bool operator<(const Cut&q)const{return x<q.x;}};
struct Expr{
    W c=0; Z d=0;
    vector<Cut> e;
    void right(Z x,Z z){ // z*max(u-x,0)
        if(x>=hi)return;
        if(x<=lo){d+=z;c-=W(z)*x;return;}
        e.push_back({x,z});
    }
    void left(Z x,Z z){
        if(x<=lo)return;
        d-=z;c+=W(z)*x;
        if(x<hi)e.push_back({x,z});
    }
    void tree(I a,I b,I f,I s,Z z){
       I g=a+b+f+2*s;
       if(g.a>192*S)return;
       I r=sq(inv(g));
       left(z<0?r.b:r.a,z);
       if(r.b<=lo)return;
       tree(a,b,g,s+a+b,z);
       tree(b,f,g,s+b+f,z);
       tree(a,f,g,s+a+f,z);
    }
    void face(I a,I b,I f,Z z){
       I s=root(a*b+b*f+f*a),A(0);
       for(I k:{a,b,f})if(k.b){
          I x=k/s;
          A=A+(x-angle(x))/sq(k);
       }
       A=A/pi;
       c+=W(z)*(z>0?A.a:A.b);
       d+=z/2;
       tree(a,b,f,s,-z);
    }
    bool test(){
       W t=c+W(lo)*d;
       if(t<=0)return false;
       sort(e.begin(),e.end());Z x=lo;
       for(auto v:e){
          t+=W(v.x-x)*d;
          if(t<=0)return false;
          x=v.x;d+=v.delta;
       }
       return t+W(hi-x)*d>0;
    }
};
Z valid=0,skip=0,nn=0,ev=0,depth=0;
using F=J<2>;
struct Invalid{};
struct Data{
 F r[4],t[3],w[3];
 Data(F x,F y){
   F v=(F(1)+x*y)*rat(1,2),d=v-x;
   F M=F(1)-sq(d),K=M+sq(v);
   if(M.r.a<=0||K.r.a<=0||(F(1)-d).r.a<=0)throw Invalid{};
   F P=v/(F(2)-v);
   r[0]=P*(F(1)+d)/(F(1)-d);r[1]=P*(F(1)-d)/(F(1)+d);
   r[2]=M/(v*(F(2)-v)*K);r[3]=P*M/K;
   F h=F(2)/((F(2)-v)*root(K));
   F l[3]={h*(v+d),h*x,h*(F(1)-v)};
   for(int i=0;i<3;i++){
      F e=F(1)-r[i],s=sq(e)+sq(l[i]);
      if(s.r.a<=0)throw Invalid{};
      F n=root(s);
      if((n+e).r.a<=0)throw Invalid{};
      t[i]=l[i]/(n+e);
      w[i]=(F(1)+r[i])*sq(n+e)/(F(4)*n);
   }
 }
};
bool box(I u,I j){
    I v=(1+u*j)*rat(1,2),d=v-u;
    if(d.b<0||d.a>S/2||(j-sq(1-v)*(v+d)).b<0){skip++;return true;}
    I r[4],k[4],t[3],w[3];
    Z price=0;
    Z ul=(u.a+u.b)/2,jl=(j.a+j.b)/2;
    I Uc(ul,ul),Jc(jl,jl);
    try{
       Data b(F(u,0),F(j,1)),a{F(Uc),F(Jc)};
       auto bound=[&](F c,F x){return c.r+x.d[0]*(u-Uc)+x.d[1]*(j-Jc);};
       for(int i=0;i<4;i++){
         I q=bound(a.r[i],b.r[i]);
         if(q.a>S||q.b<S/9){skip++;return true;}
         r[i]=I(max(q.a,S/9),min(q.b,S));k[i]=inv(r[i]);k[i]=I(k[i].b,k[i].b);
         Z cost=max(Z(0),sq(r[i]).b-hi);
         if(i<3){
            I z=bound(a.t[i],b.t[i]),W=bound(a.w[i],b.w[i]);
            if(W.a>S||z.a>S||W.b<0||z.b<0){skip++;return true;}
            t[i]=I(max(z.a,Z(0)),min(z.b,S));w[i]=I(max(W.a,Z(0)),min(W.b,S));
            cost=min(cost,((1-w[i])*rat(15,16)).b);
         }
         price+=cost;
       }
    }catch(Invalid&){return false;}
    if(price>S-hi)return false;
    Expr z;
    for(int i=0;i<2;i++){
       for(int f=2;f<=3;f++)z.face(I(0),k[i],k[f],2*S);
       z.face(k[i],k[2],k[3],2*S);
    }
    for(int i=0;i<4;i++){
        z.right(sq(r[i]).a,-2*S);
        if(i==3)break;
        if(t[i].b<=S/16){
            z.c-=W(2*w[i].b)*(4*sq(t[i])*t[i]).b;
        }else{
            I tau(t[i].b,t[i].b);
            z.face(I(0),I(1),inv(sq(tau)),-4*w[i].b);
            z.right(sq(sq(tau)).b,2*w[i].b);
        }
    }
    ev+=z.e.size();
    if(z.test()){valid++;return true;}
    return false;
}
void walk(I u,I j,Z d=0){
    nn++;depth=max(depth,d);
    if(box(u,j))return;
    if(d>60)throw runtime_error("depth");
    if(W(u.b-u.a)*S>W(j.b-j.a)*u.b){
        Z m=(u.a+u.b)/2;
        walk(I(u.a,m),j,d+1);walk(I(m,u.b),j,d+1);
    }else{
        Z m=(j.a+j.b)/2;
        walk(u,I(j.a,m),d+1);walk(u,I(m,j.b),d+1);
    }
}
int main(){
    for(Z k=S/1024;k<S;k*=2){
        walk(I(k,2*k),I(0,S));
        cout<<"ok u*1024<="<<k*2048/S<<" nodes "<<nn<<" valid "<<valid<<" skipped "<<skip<<" events "<<ev<<" depth "<<depth<<endl;
    }
    if(nn+10!=2*(skip+valid))throw runtime_error("count");
}
