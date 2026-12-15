// Small-threshold comparison for the same T pressure.
#define main check_finite
#include "tsign.cpp"
#undef main
I power(I x,int n){
 I u(1);for(int j=0;j<n;j++)u=u*x;
 return u;
}
I two_fifths(I x){
 if(x.a<0||x.b>S)throw logic_error("power");
 Z a=0,b=S;
 while(b-a>1){
    Z t=(a+b)/2;
    if(power(point(t),5).a>=sq(x).b)b=t;else a=t;
 }
 return I(0,b);
}
I arc_upper(I r){
 if(r.a<=0)return I(1);
 return I(0,min(S,(angle(point(r.a))/point(r.a)).b));
}
I mass(I a,I b,I c){
 I h=root(a*b+b*c+c*a);
 I p=(arc_upper(a/h)+arc_upper(b/h)+arc_upper(c/h))*2/h;
 return rat(27,80)*p/pi*two_fifths(inv(a+b+c+2*h));
}
I gamma_bound(int a,int b,int c,int h){
 if(a*b+b*c+c*a!=h*h)throw logic_error("radical");
 int k=a+b+c+2*h;
 I v=mass(a,b,c)*rat(10,7);
 if(k>N)return v;
 return mincap(v,rat(228,1000000)+gamma_bound(a,b,k,h+a+b)+gamma_bound(a,c,k,h+a+c)+gamma_bound(b,c,k,h+b+c));
}
struct Small:Param{
 Z visited=0,md=0,outside=0,passed=0,margin=S;
 I coeff(I x){
    I y=sq(x);
    return nonneg(y*(1+y)*rat(1,4)-mu*sq(y))*(1+3*y)/power(1+y,3);
 }
 I side(I x){
    I m=rat(27,80)*(2+pi)*x/pi*two_fifths(sq(x/(1+x)));
    I h=2*mu*m;
    if(x.b>S/2){
       I k=inv(sq(x)),q=nonneg((k+1)*rat(1,4)-mu)*k;
       h=h+2*nonneg(mu-q)/(1+k)*mass(1,k,sq(1+inv(x)));
    }
    return h;
 }
 bool test(){
    I sum=D*rat(456,1000000)+(D+coeff(u)+coeff(v))*rat(1328,1000)+side(u)+side(v);
    Z target=rat(u.a>=S/16?116:58,100).a;
    if(sum.b>=target)return false;
    margin=min(margin,target-sum.b);return true;
 }
 void visit(I U,I ZZ,int lev=0){
    visited++;md=max(md,Z(lev));
    if(!valid(U,ZZ)){outside++;return;}
    if(test()){passed++;return;}
    if(lev>40){cerr<<"deep "<<u.mid()<<" "<<v.mid()<<endl;throw logic_error("unresolved");}
    if((U.b-U.a)*2>=ZZ.b-ZZ.a){
       Z m=(U.a+U.b)/2;
       visit(I(U.a,m),ZZ,lev+1);visit(I(m,U.b),ZZ,lev+1);
    }else{
       Z m=(ZZ.a+ZZ.b)/2;
       visit(U,I(ZZ.a,m),lev+1);visit(U,I(m,ZZ.b),lev+1);
    }
 }
};
int main(){
 // 1/N^(7/5) < .000228, 1/N^(.1) < .55.
 W u=1,v=1;
 for(int j=0;j<7;j++)u*=N;
 for(int j=0;j<5;j++){u*=228;v*=1000000;}
 assert(u>v);
 assert(power(rat(55,100),10).a>rat(1,N).b);
 assert((rat(399,400)*rat(20,21)*rat(43,42)*rat(1,3)).a>(rat(58,100)*rat(55,100)).b);
 I C=gamma_bound(0,1,1,1);
 assert(C.b<rat(332,1000).a);
 cout<<"cost coefficient upper "<<C.b<<"/"<<S<<endl;
 Small t;
 for(Z i=0;i<32;i++)for(Z j=0;j<32;j++)t.visit(I(S*i/32,S*(i+1)/32),I(S*j/16,S*(j+1)/16));
 if(t.visited+1024!=2*(t.outside+t.passed))throw logic_error("count");
 cout<<"PASS small calls="<<t.visited<<" positive="<<t.passed<<" exterior="<<t.outside<<" depth="<<t.md<<" margin_units="<<t.margin<<endl;
}
