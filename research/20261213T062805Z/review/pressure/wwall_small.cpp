// Small-threshold sign via an elementary estimate for each omitted tree.
#define main old_entry
#include "finite.cpp"
#undef main
I power(I x,int n){
  I out(1);
  while(n--)out=out*x;
  return out;
}
I power_up(I x,int n,int d){
  assert(x.a>=0&&x.b<=4*S);
  Z a=0,b=2*S;
  I y=power(I(x.b,x.b),n);
  assert(power(I(2),d).a>=y.b);
  while(b-a>2){
     Z j=(a+b)/2;
     if(power(I(j,j),d).a>=y.b)b=j;
     else a=j;
  }
  return I(0,b);
}
I G(I t){
   if(t.a<=0)return I(1);
   I p(t.a,t.a);
   return I(0,min(S,(angle(p)/p).b));
}
I mass(I a,I b,I c){
   I s=root(a*b+a*c+b*c);
   I P=2*(G(a/s)+G(b/s)+G(c/s))/s;
   return rat(27,80)*P*power_up(inv(a+b+c+2*s),2,5)/pi;
}
struct SmallWall{
  Z hi=0,lo=0;
  int depth=0;
  long long calls=0,ok=0;
  bool check(I h){
     I b=sq(h),mu=(1+b)*rat(1,4),k=sq(1+h);
     I C=2*mu-rat(1,4)/sq(k);
     I pair=C*(rat(1,800)+rat(10,7)*(mass(0,1,k)+mass(b,1,k)));
     I B=2*mu*mass(b,1,k);
     I A;
     if(h.b<=S/2){
       A=2*mu*(2+pi)*h*rat(27,80)*power_up(b/k,2,5)/pi;
     }else{
       I K1=inv(b),K2=sq(1+inv(h)),Q1=(sq(K1)-1)*rat(1,4);
       A=2*mu*mass(0,1,K1)+2*pos(mu-Q1)/(1+K1)*mass(1,K1,K2);
     }
     I z=A+B+pair;
     bool dual=h.a>=S/8;
     if((z*rat(616,1000)*3).b>=(rat(127,128)*rat(11,12)*rat(25,24)*(dual?2:1)).a){
         if(h.b-h.a<S/100000){cerr<<"failed h="<<h.mid()<<" loss="<<double(z.b)/S<<" A="<<double(A.b)/S<<" B="<<double(B.b)/S<<" pair="<<double(pair.b)/S<<endl;}
         return false;
     }
     if(dual)hi=max(hi,z.b);
     else lo=max(lo,z.b);
     return true;
  }
  void run(I h,int level){
     calls++;
     if(check(h)){depth=max(depth,level);ok++;return;}
     if(level>=20)throw runtime_error("sign");
     Z m=(h.a+h.b)/2;
     run(I(h.a,m),level+1);run(I(m,h.b),level+1);
  }
};
int main(){
   SmallWall t;
   for(int i=0;i<64;i++)t.run(I(S*i/64,S*(i+1)/64),0);
   assert(t.calls==2*t.ok-64);
   cout<<"PASS small calls="<<t.calls<<" leaves="<<t.ok<<" depth="<<t.depth<<" one="<<t.lo<<"/"<<S<<" two="<<t.hi<<"/"<<S<<endl;
}
