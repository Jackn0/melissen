// The short-vector cone comparison.  Same inclusion conventions as proof.cpp.
#define main old_checker
#include "proof.cpp"
#undef main
I B1(I t){return (1+rat(25,26)*t)*negexp(pi*t);}
I maxval(I a,I b){return I(max(a.a,b.a),max(a.b,b.b));}
I drestrict(I j,I a){
    return (sq(j)-1)/a-maxval(rat(8,100),a*(j-1)/(j+1));
}
void leftside(){
    I a=rat(5,6);
    for(int i=0;i<3;i++){
        I beta=i==0?rat(1,3):rat(i==1?2:3,5),sum=rat(1,100000);
        for(int m=1;m<=12;m++) for(int n=1;n<=12;n++){
            I j=m+n*beta;
            I v=B1(drestrict(j,a));
            if(i==2)v=v*rat(101,100)*pi*3*j*n/a;
            else v=v/(i==0?rat(3,5):rat(2,5));
            sum=sum+v/a;
        }
        cout<<"left "<<i<<" integer upper x1e6 "<<(sum.b*1000000+S-1)/S<<endl;
        check(sum.b<rat(32,100).a,"left charge");
    }
}
void rightside(){
    I peak=2*root(pi)*(root(negexp(1)/2)+root(sq(rat(3,2))*rat(3,2)*negexp(3))/14);
    check((peak*rat(101,100)).b<rat(165,100).a,"peak estimate");
    I a=rat(5,6);
    I f=1+rat(165,100)*root(a),u=(1+rat(165,100)*root(rat(1,5)))*rat(10001,10000)/negexp(pi*rat(8,100));
    check(u.b<rat(227,100).a,"right row one");
    check((4*f*B1(3/a-a)).b<rat(3,100).a,"right row tail");
    check((8*B1(3/a)).b<rat(3,100).a,"positive shear");
    cout<<"PASS right"<<endl;
}
void balance(){
    I a=rat(5,6);
    check((B1(a/4)+rat(14,10)*a/4).b<S,"s=0");
    for(int i=0;i<3;i++){
        I k=i==0?rat(198,100):i==1?rat(229,100):rat(65,10);
        for(int j=0;j<2048;j++){
            I s=span(rat(j,8192),rat(j+1,8192));
            I lhs=k*(pi*E(pi*k*s)-rat(25,26)*negexp(pi*k*s));
            I rhs=2/(1+s)*(i==0?rat(17,10):i==1?rat(203,100)-2*s/(1+s):rat(23,10));
            check(lhs.a>rhs.b,"coupled loss");
        }
        cout<<"PASS balance "<<i<<endl;
    }
}
I weakrank(I a,int k){
    I c=rat(5,4);
    I tau=rat(9,16)/a-a/9;
    if(k==1)return lo(tau);
    Z l=tau.a,r=10*S;
    while(r-l>S/10000){
        Z m=(r+l)/2; I t(m,m);
        I V=c+(t-lo(tau))/(rat(5,2)/hi(a)-rat(2,5)*hi(a));
        I U=V+root(maxval(0,(t-rat(9,16)/hi(a))/lo(a)));
        I bound=1+c*(U-1)+(V-c)+(k==2?1:2)*(U-1)*(V-c);
        if(bound.b<k*S)l=m;
        else r=m;
    }
    return I(l,l);
}
bool weak(I a){
    I total=rat(1,100000);
    for(int k=1;k<=500;k++){
        I t=weakrank(a,k);
        if(t.a>=9*S)return (total+B1(lo(a)/2)).b<S;
        total=total+B1(t);
        if((total+B1(lo(a)/2)).b>=S)return false;
    }
    throw runtime_error("tail cutoff");
}
int leaves=0,dep=0;
void split(I a,int j){
    if(weak(a)){leaves++;dep=max(dep,j);return;}
    if(j>15){cerr<<a.mid()<<endl;throw runtime_error("weak rank");}
    Z m=(a.a+a.b)/2;
    split(I(a.a,m),j+1);
    split(I(m,a.b),j+1);
}
int main(){
    leftside();rightside();balance();
    I a=rat(1,5);
    check(((4+rat(15,10)/rat(217,100))*B1(rat(9,16)/a-rat(8,100))/root(a)).b<rat(1,100).a,"weak small");
    split(span(a,rat(5,6)),0);
    cout<<"PASS weak: leaves "<<leaves<<" depth "<<dep<<endl;
    return 0;
}
