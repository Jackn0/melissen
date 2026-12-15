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
struct Small:Param{
   Z high=0;
   int depth=0;
   long long calls=0,ok=0,skip=0,first=0;
   bool check(){
      I main=I(100);
      bool use=false;
      if(x.a>S/16){
         main=2*mu*mass(a,b,1);use=true;
      }
      if(x.b<=S/2&&c.a>0){
         // u>=1. Use w=1/(1+u)=x/H to avoid division by zero.
         I v=x/H;
         I R=1+4*v/(1-sq(v)*rat(1,4));
         I score=D*rat(1,4)*(rat(1,800)*R+rat(10,7)*power_up(R,3,10)*(mass(a,c,1)+mass(b,c,1)));
         if(score.b<main.b){main=score;use=false;}
      }
      for(I t:{a,b}){
         I k1=1+3*(t+c)+2*s;
         I k2=t+4*D+4*(t+c+s);
         I v=D*(2*(t+c)+s);
         main=main+2*mu*mass(t,1,k1)+2*pos(mu-v)/(1+k1)*mass(1,k1,k2);
      }
      Z z=(main*3*root(D)*rat(1,2)).b;
      if(z>=rat(149,100).a)return false;
      if(use)first++;
      high=max(high,z);return true;
   }
   void visit(I X,I Z0,int level){
      calls++;
      if(!shape(X,Z0)){skip++;return;}
      if(check()){depth=max(depth,level);ok++;return;}
      if(level>=28){
        cerr<<"unresolved "<<X.mid()<<" "<<Z0.mid()<<endl;
        throw std::runtime_error("sign");
      }
      if(X.b-X.a>=((Z0.b-Z0.a)/2)){
         Z m=(X.a+X.b)/2;
         visit(I(X.a,m),Z0,level+1);visit(I(m,X.b),Z0,level+1);
      }else{
         Z m=(Z0.a+Z0.b)/2;
         visit(X,I(Z0.a,m),level+1);visit(X,I(m,Z0.b),level+1);
      }
   }
};
int main(){
   assert(power(rat(616,1000),10).a>rat(1,128).b);
   W c=1,b=1;for(int i=0;i<7;i++)c*=128;for(int i=0;i<5;i++)b*=800;
   assert(c>b);
   assert((rat(127,128)/rat(257,256)*rat(8,9)*rat(19,18)).a>(rat(149,100)*rat(616,1000)).b);
   Small t;
   for(int i=0;i<32;i++)for(int j=0;j<16;j++)t.visit(I(S*i/32,S*(i+1)/32),I(S*j/32,S*(j+1)/32),0);
   assert(t.calls==2*(t.ok+t.skip)-512);
   cout<<"PASS small calls="<<t.calls<<" first="<<t.first<<" second="<<t.ok-t.first<<" skip="<<t.skip<<" depth="<<t.depth<<" high="<<t.high<<"/"<<S<<endl;
}
