// Normalize q=1/x+T at a short vector of squared length x.
// Rank comparison, and stationarity of the second-closest vector.
#define main old_checker
#include "proof.cpp"
#undef main
int leaves=0;int depth=0;
I rankbound(I x,int k){
    // (k−2) asin(x/(1+x T)) <= 2 atan sqrt(x T).
    if(k==2)return 0;
    Z a=0,b=10*S;
    while(b-a>S/100000){
        Z m=(a+b)/2;I T(m,m);
        I z=x/(1+x*T);
        if((k-2)*angle(z/root(1-sq(z))).a>2*angle(root(x*T)).b)a=m;
        else b=m;
    }
    return I(a,a);
}
I normalized(I x,I t,bool diff){
    I w=1+x*t;
    if(diff)return w*(w-3*x/(2*pi))*negexp(pi*t);
    return (w-x/(2*pi))*negexp(pi*t);
}
bool prove(I x,I t){
    I score=rat(1,100000),deriv=rat(1,100000);
    I lowT=lo(t),highT=hi(t);
    for(int k=2;k<=180;k++){
        I y=rankbound(x,k);
        I cut=y.a>lowT.a?y:lowT;
        score=score+normalized(x,cut,false)*rat(10001,10000);
        if(k==2)continue;
        I cost(1);
        if(y.a>highT.a){
            I z=normalized(x,y,true)*rat(1001,1000)/normalized(x,highT,true);
            if(z.b<S)cost=z;
        }
        deriv=deriv+cost;
        if(y.a>9*S)break; // remainder is in the T>9 tail
    }
    return (score*root(x)).b<S&&(x*deriv).b<2*S;
}
I limit(I x,int region){
    if(region==0)return sq(root(x)+rat(24,100));
    if(region==1)return rat(9,10)*x;
    if(region==2)return rat(55,100)*x;
    return rat(46,100)*x;
}
void verify(I x,int r,int dep){
    if(prove(x,limit(x,r))){leaves++;depth=max(depth,dep);return;}
    if(dep>=22)throw runtime_error("unproved short vector");
    Z m=(x.a+x.b)/2;
    verify(I(x.a,m),r,dep+1);
    verify(I(m,x.b),r,dep+1);
}
int main(){
    I pts[]={rat(1,400),rat(1,5),rat(1,2),rat(3,4),rat(5,6)};
    for(int r=0;r<4;r++){
        verify(span(pts[r],pts[r+1]),r,0);
        cout<<"PASS short branch "<<r<<" leaves "<<leaves<<" depth "<<depth<<endl;
    }
    return 0;
}
