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
struct SmallDisk {
   Z high=0;
   int depth=0;
   long long calls=0,ok=0;
   bool check(I h){
     I c=sq(h),D=1+c,mu=(1-c)*rat(1,2);
     I K1=sq(1+h),K2=4*(D+h),Q1=K1*h*(1+h)*rat(1,2);
     I A=8*power_up(h,9,5)/((3+c)*pi);
     I M=(2+pi)*h*rat(27,80)*power_up(c/K1,2,5)/pi;
     I W=2*M/(1+rat(2,5)*c);
     I side=2*mu*mass(0,1,K1)+2*pos(mu-Q1)/(1+K1)*mass(1,K1,K2);
     I bound=3*root(D)*rat(1,2)*(I(0,max(A.b,W.b))+2*side);
     if(bound.b>=rat(149,100).a)return false;
     high=max(high,bound.b);return true;
   }
   void visit(I h,int level){
     calls++;
     if(check(h)){depth=max(depth,level);ok++;return;}
     if(level>=26){
        cerr<<"unresolved "<<h.mid()<<endl;
        throw std::runtime_error("sign");
     }
     Z m=(h.a+h.b)/2;
     visit(I(h.a,m),level+1);visit(I(m,h.b),level+1);
   }
};
int main(){
   SmallDisk t;
   for(int i=0;i<64;i++)t.visit(I(S*i/64,S*(i+1)/64),0);
   assert(t.calls==2*t.ok-64);
   cout<<"PASS small calls="<<t.calls<<" leaves="<<t.ok<<" depth="<<t.depth<<" high="<<t.high<<"/"<<S<<endl;
}
