// Finite threshold verifier, unscaled t >= 1/(48*d), all outer shapes.
#define OMIT_PROJECTED_MAIN
#include "octa_project.cpp"
struct Z {
  I lo,hi;
  Z(I a=0):lo(a),hi(a){}
  Z(I a,I b):lo(a),hi(b){assert(a<=b);}
};
Z operator+(Z a,Z b){return {a.lo+b.lo,a.hi+b.hi};}
Z operator-(Z a,Z b){return {a.lo-b.hi,a.hi-b.lo};}
Z signedV(V u){return {u.a,u.b};}
V pos(Z u){return {max(I(0),u.lo),u.hi};}
Z alt(V x,int n=0){ // atan x if n=0, (x-atan x)/x^2 if n=1
 assert(x.b<=U/2);
 V y=x,t=x*x;Z out;
 for(int j=0;j<=16;j++){
   Z term=signedV(y/(2*(j+n)+1));
   out=(j%2==0)?out+term:out-term;
   y=y*t;
 }
 return {out.lo-(y/(2*(17+n)+1)).b,out.hi};
}
const Z pi4=[](){
  Z a=alt(V(1)/5),b=alt(V(1)/239);
  return a+a+a+a-b;
}();
const V pi=pos(pi4+pi4+pi4+pi4);
V gterm(I k){
 V v=fix(k);
 if(k<=U/2)return pos(alt(v,1));
 assert(k<=3*U);
 Z u=k>=U?pi4+alt(fix(k-U)/(v+1)):pi4-alt(fix(U-k)/(v+1));
 return pos(signedV(v)-u)/sq(v);
}
V gterm(V k){
 // |((x-atan x)/x^2)'|<=1/3 via integral x*y^2/(1+x^2*y^2).
 V v=gterm(k.a);
 I e=(k.b-k.a+2)/3;
 return V(max(I(0),v.a-e),v.b+e);
}
V area(Tri f){
   return (gterm(f.a/f.s)+gterm(f.b/f.s)+gterm(f.c/f.s))/(sq(f.s)*pi);
}
struct Event{
 I point,coeff;
 bool operator<(const Event&e)const{return point<e.point;}
};
struct Test{
 long long attempts=0,ok=0,events=0;
 int depth=0;
 I margin=I(1)<<60;
 vector<Event> vec;
 V den;
 W flat,slope;
 I bottom;
 void expand(Tri t,I coeff){
    V d=t.k();
    if(d.a>den.b*KMAX)return;
    V r2=sq(V(1)/d);
    I point=coeff>0?r2.a:r2.b;
    if(point>bottom){
       flat+=W(coeff)*point;slope-=coeff;
       vec.push_back({point,coeff});
       for(int j=0;j<3;j++)expand(t.child(j),coeff);
    }
 }
 bool cell(I x,I X,I y,I Y){
   attempts++;
   V a=fix(x)*fix(x),b=fix(X)*fix(X);
   auto G=start(a*fix(y),a,1,root(a*a*fix(y)+a+a*fix(y)));
   V s=root(b*b*fix(Y)+b+b*fix(Y));
   auto A=start(b*fix(Y),b,1,s);
   den=1+b+b*fix(Y)+2*s;
   I w=weight(X,Y);
   bottom=sq(V(1)/(den*KMAX)).a;
   flat=0;slope=2*(2*U-w);
   vec.clear();
   for(int j=0;j<10;j++){
      Tri t=j<4?G[j]:A[j];
      I fact=2*(j<2?U:j<4?w:-U);
      V ar=area(t);
      flat-=W(fact)*(fact>0?ar.b:ar.a);
      expand(t,fact);
   }
   events+=vec.size();
   W cur=flat+slope*bottom;
   if(cur<=0)return false;
   sort(vec.begin(),vec.end());
   for(auto v:vec){
      cur=min(cur,flat+slope*v.point);
      if(cur<=0)return false;
      flat-=W(v.point)*v.coeff;
      slope+=v.coeff;
   }
   assert(slope>0);
   margin=min(margin,narrow(cur/U));
   return true;
 }
 bool rec(I x,I X,I y,I Y,int n){
   if(cell(x,X,y,Y)){ok++;depth=max(depth,n);return true;}
   if(n>=18){fprintf(stderr,"failed at [%lld,%lld] x [%lld,%lld] / %lld\n",(long long)x,(long long)X,(long long)y,(long long)Y,(long long)U);return false;}
   I a=(x+X)/2,b=(y+Y)/2;
   return rec(x,a,y,b,n+1)&&rec(x,a,b,Y,n+1)&&rec(a,X,y,b,n+1)&&rec(a,X,b,Y,n+1);
 }
};
int main(){
 Test t;
 printf("pi enclosure [%lld,%lld] / %lld\n",(long long)pi.a,(long long)pi.b,(long long)U);
 for(int i=0;i<32;i++){
    if(!t.rec(i*(U/32),(i+1)*(U/32),0,U,0))return 1;
    printf("%d ok=%lld trials=%lld events=%lld depth=%d margin-unit=%lld\n",i,t.ok,t.attempts,t.events,t.depth,(long long)t.margin);fflush(stdout);
 }
 puts("PASSED every compact octahedral shape for t*d >= 1/48.");
}
