// Prove local moment enclosures and the full support-mass table, integer arithmetic.
#include "fixed.hpp"
#include <vector>
#include <utility>
#include <cstdlib>
#include <cstring>
#include <string>
#include <iostream>
#ifndef ORDER
#define ORDER 16
#endif
#ifndef TERMS
#define TERMS 1024
#endif
#ifndef WIDTH
#define WIDTH 3900
#endif
constexpr int K=ORDER, N=TERMS, M=(K+1)*(K+2)/2;
constexpr Z P=1000000000000LL;
void check(bool b,const char *s){if(!b)throw std::runtime_error(s);}
const I d(rat(13056867280,10000000000LL).a,rat(13056867281,10000000000LL).b);
I lohi(I x,I y){return I(std::min(x.a,y.a),std::max(x.b,y.b));}
I absI(I x){return I(0,std::max(-x.a,x.b));}
I sym(I x){check(x.b>=0,"negative radius");return I(-x.b,x.b);}
I power(I x){ // x^d for 0<x<=8. y=8^-1*x <=1.
    check(x.a>0&&x.b<=8*S,"power domain");
    I y=x*rat(1,8);
    I p=y, q=y;
    for(int i=B-1;i>=0;--i){
        y=root(y);
        if(d.b>>i&1)p=p*y;
        if(d.a>>i&1)q=q*y;
    }
    static I mul=[](){
        I v=8,hi=8,low=8;
        for(int i=B-1;i>=0;--i){
            v=root(v);
            if(d.a>>i&1)low=low*v;
            if(d.b>>i&1)hi=hi*v;
        }
        return I(low.a,hi.b);
    }();
    return mul*I(p.a,q.b);
}
struct C{
 I r,i;
 C():r(0),i(0){}
 C(I x,I y):r(x),i(y){}
 C(int x):r(x),i(0){}
};
C operator-(C x){return C(-x.r,-x.i);}
C operator+(C x,C y){return C(x.r+y.r,x.i+y.i);}
C operator-(C x,C y){return x+(-y);}
C operator*(C x,C y){return C(x.r*y.r-x.i*y.i,x.r*y.i+x.i*y.r);}
C operator*(C x,I t){return C(x.r*t,x.i*t);}
C operator*(C x,int t){return C(x.r*t,x.i*t);}
I dot(C x,C y){return x.r*y.r+x.i*y.i;}
I mag2(C x){return sq(x.r)+sq(x.i);}
I mag(C x){return root(mag2(x));}
C inv(C x){return C(x.r,-x.i)*inv(mag2(x));}
const C J(0,1);
const I H=rat(1,2),U=rat(1,3);
struct Mat{
 C a,b,c,e;
 Mat():a(1),b(),c(),e(1){}
 Mat(C a,C b,C c,C e):a(a),b(b),c(c),e(e){}
};
Mat operator*(const Mat &x,const Mat &y){
 return Mat(x.a*y.a+x.b*y.c,x.a*y.b+x.b*y.e,x.c*y.a+x.e*y.c,x.c*y.b+x.e*y.e);
}
Mat R(int j){
 if(!j)return Mat();
 return Mat(J*j,C(j,1),C(-j,-1)*H,1);
}
Mat T(int j){
 if(!j)return Mat(1,0,-J,1);
 return Mat(C(1,-j)*H,J,C(-j,0)*H,C(3,j)*H);
}
int indexm(int p,int q){if(p<q)std::swap(p,q);return p*(p+1)/2+q;}
I moments[M], transfer[M][M], rhs[M];
C coef[K+1][K+1];
I majorant[K+1][K+1],total[K+1],partial[K+1];
void branch(int n){
 // Divide by n to keep the entries uniformly small.
 I v=rat(1,n);
 const Mat m=Mat(C(v,0),0,-J,C(v,0))*R(1);
 C a0=J*U, D=m.c*a0+m.e;
 C rec=inv(D), delta=J*(2*sq(v));
 C a=1+(J*3)*(m.a*a0+m.b)*rec;
 C b=delta*rec*rec,c=J*m.c*U*rec;
 I w=2*power(2*sq(v)/mag2(D));
 I A=mag(a),B0=mag(b),Q=mag(c), Y=inv(1-Q);
 I X=A+B0*Y;
 check(Q.b<S,"convergence");
 coef[0][0]=1;majorant[0][0]=1;
 for(int k=1;k<=K;k++){
    coef[0][k]=coef[0][k-1]*c*((k-1+d)*rat(1,k));
    majorant[0][k]=majorant[0][k-1]*Q*rat(k+1,k);
 }
 for(int p=1;p<=K;p++){
    coef[p][0]=coef[p-1][0]*a;
    C e=b-a*c;
    I sum=0;
    majorant[p][0]=majorant[p-1][0]*A;
    for(int k=1;k<=K;k++){
        coef[p][k]=a*coef[p-1][k]+e*coef[p-1][k-1]+c*coef[p][k-1];
        sum=Q*sum+B0*majorant[p-1][k-1];
        majorant[p][k]=A*majorant[p-1][k]+sum;
    }
 }
 for(int p=0;p<=K;p++){
    total[p]=p?total[p-1]*X:sq(Y);
    I sum=0;for(int k=0;k<=K;k++)sum=sum+majorant[p][k];
    partial[p]=sum;
 }
 I constant[M];
 for(int p=0;p<=K;p++){
    for(int q=0;q<=p;q++){
        int i=indexm(p,q);
        I err=total[p]*total[q]-partial[p]*partial[q];
        for(int k=0;k<=K;k++)for(int l=0;l<=k;l++){
            int j=indexm(k,l);
            I s=dot(coef[p][k],coef[q][l]);
            if(k!=l)s=s+dot(coef[p][l],coef[q][k]);
            if(!i)constant[j]=s;
            else transfer[i][j]=transfer[i][j]+w*(s-constant[j]);
        }
        rhs[i]=rhs[i]+w*err;
    }
 }
}
void solve(){
 for(int n=1;n<=N;n++)branch(n);
 // n>N, |T_0^n R(z)| <= 1/n and |(T_0^n R)'| <= 4/n^2.
 I tail=(6*N)*power(rat(4,Z(N)*N))/(2*d);
 moments[0]=1;
 for(int p=1;p<=K;p++)for(int q=0;q<=p;q++){
    int i=indexm(p,q);
    rhs[i]=1+transfer[i][0]+sym(rhs[i]+rhs[0]+tail*rat(p+q,N));
    moments[i]=I(-S,S);
 }
 for(int g=0;g<32;g++)for(int i=1;i<M;i++){
    I b=rhs[i];
    for(int j=1;j<M;j++)b=b+transfer[i][j]*moments[j];
    moments[i]=I(std::max(moments[i].a,b.a),std::min(moments[i].b,b.b));
 }
 for(int i=0;i<M;i++)if(i<10||i==M-1)fprintf(stderr,"moment %d [%lld,%lld] / %lld\n",i,moments[i].a,moments[i].b,S);
}
I projected(Mat m,int j){
 // determinant modulus is 1 (j=0), resp. 2, before rescaling
 I scale=1;
 while(std::max({absI(m.c.r).b,absI(m.c.i).b,absI(m.e.r).b,absI(m.e.i).b})>8*S){
    m.c=m.c*H;m.e=m.e*H;scale=scale*H;
 }
 const C E=m.c*J*U+m.e;
 const C c=J*m.c*U*inv(E);
 const I w=power(((j?2:1)*sq(scale))/mag2(E));
 const I q=mag(c);
 check(q.b<2*S/5,"large pole ratio");
 C v[K+1];v[0]=1;
 I t=1,s=1;
 for(int k=1;k<=K;k++){
    v[k]=v[k-1]*c*((k-1+d)*rat(1,k));
    t=t*q*rat(k+1,k);
    s=s+t;
 }
 I err=sq(sq(inv(1-q)))-sq(s);
 I value=1+sym(err);
 for(int k=1;k<=K;k++){
    for(int l=0;l<=k;l++){
        value=value+dot(v[k],v[l])*moments[indexm(k,l)]*(k==l?1:2);
    }
 }
 return value*w;
}
I mass(const Mat &m){
 I v=0;for(int j=-1;j<=1;j++)v=v+projected(m*R(j),j);
 return v;
}
// Radius coordinate enclosures with exact integer argument on half-integral coefficients
Z halfval(I x){check(x.a==x.b&&x.a%(S/2)==0,"half integral");return x.a/(S/2);}
C image(const Mat &m,C x){
 C u=m.a*x+m.b,v=m.c*x+m.e;
 Z a=halfval(u.r),b=halfval(u.i),p=halfval(v.r),q=halfval(v.i),r=p*p+q*q;
 return C(rat(a*p+b*q,r),rat(b*p-a*q,r));
}
Z numlo(Z a){if(a<0)a=0;return Z(W(a)*P/S);}
Z numhi(Z a){if(a<0)a=0;return Z((W(a)*P+S-1)/S);}
int lines=0,depth=0;
Z sumlo=0,sumhi=0;
I normalization;
void refine(const Mat &m,int last,I weight,int n=0){
 I x,y;
 for(int j=-1;j<=1;j++){
    C p=image(m,j?C(j,1):C(0));
    if(j<0){x=p.i;y=p.r+1;}
    else{x=lohi(x,p.i);y=lohi(y,p.r+1);}
 }
 if(std::max(x.b-x.a,y.b-y.a)<=rat(WIDTH,1000000).a){
    I t=weight/normalization;
    check(t.b>=0,"negative mass upper");
    Z u=numlo(t.a),v=numhi(t.b);
    printf("%lld %lld %lld %lld %lld %lld\n",numlo(x.a),numhi(x.b),numlo(y.a),numhi(y.b),u,v);
    sumlo+=u;sumhi+=v;lines++;depth=std::max(depth,n);
    return;
 }
 check(n<5000,"depth");
 for(int j=-1;j<=1;j++)if(j!=last){
    Mat b=m*T(j);
    I v=mass(b);
    weight=weight-v;
    refine(b,j,v,n+1);
 }
 refine(m*T(last),last,weight,n+1);
}
int main(){
 solve();
 normalization=mass(Mat());
 fprintf(stderr,"norm [%lld,%lld] / %lld\n",normalization.a,normalization.b,S);
 refine(Mat(),0,normalization);
 fprintf(stderr,"lines %d depth %d sum [%lld,%lld] / %lld\n",lines,depth,sumlo,sumhi,P);
 check(sumlo<=P&&sumhi>=P,"total");
 return 0;
}
