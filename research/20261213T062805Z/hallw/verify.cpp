// Integer interval proof. Modes 0,1,2 wall links (ordinary, outer, terminal),
// 3,4 triangles (contains the outer disk, does not contain it).
#include "../edge/dyadic.hpp"
#include <iostream>
#include <queue>
#include <vector>
#include <stdexcept>
using namespace std;
using F=J<5>;
using Box=array<I,5>;
const F one(1),two(2),zero(0),half(rat(1,2)),quarter(rat(1,4)),lambda(rat(11,1000));
I dpi;
I hull(I a,I b){return I(min(a.a,b.a),max(a.b,b.b));}
F top(const F& a,const F& b){
 if(a.r.a>=b.r.b)return a;
 if(b.r.a>=a.r.b)return b;
 F z(I(max(a.r.a,b.r.a),max(a.r.b,b.r.b)));
 for(int i=0;i<5;i++)z.d[i]=hull(a.d[i],b.d[i]);
 return z;
}
const Z infinity=20*S;
struct Result{
 F f;
 bool absent=false;
};
F cap(F r,F s,F c,F t){
 return r+top(zero,((one-s)*t+c*root(sq(r)+r*t*2)-r)/(sq(c)*2));
}
Result formula(int mode,int part, const Box& box,bool prune){
 F t(box[0],0),s(box[1],1),a(box[2],2),b(box[3],3),z(box[4],4);
 F K=t*rat(1,5)+F(rat(1,100));
 if(mode>=3){
   if(prune&&(a.r.b<b.r.a||b.r.b<z.r.a||(a*b*z*4-sq(a+b-a*b)).r.a>0))return {F(0),true};
   F h=root(a*b*z/(a+b+z)),A=(a+b+z)*h;
   F result=A*(F(dpi)-K)+sq(t)*half+lambda*(b+z);
   for(auto r:{a,b,z})result=result-angle(h/r)*(sq(r)+lambda*r*4)*dpi;
   return {result,false};
 }
 F c=root(one-sq(s)),w=s/c,theta=angle(w);
 F alpha=(quarter*(one+sq(s))-s*theta*dpi)/c;
 F d=sq(c)*c/(sq(one+c)*16);
 F g=root(a*b),X;
 if(mode==0){
    F low=top(cap(a,s,c,t)-w*g,cap(b,s,c,t)+w*g);
    F upper=one-w*g;
    if(prune&&low.r.a>upper.r.b)return {F(0),true};
    if(part==0)X=low;
    else if(part==1)X=upper;
    else{
       X=t*(one+c)*2/sq(c);
       if(prune&&(X.r.a>upper.r.b||X.r.b<low.r.a))return {F(0),true};
    }
 }else if(mode==1){
    X=one-w*g;
    if(prune&&(cap(b,s,c,t)+w*g*2).r.a>S)return {F(0),true};
 }else{
    X=b+w*g;
    F D=b+w*g*2;
    if(prune&&(D.r.a>S||(D-cap(a,s,c,t)).r.b<0))return {F(0),true};
 }
 F G=(a+b)*g;
 F angleA=angle(g/a);
 F gap=(G-(sq(a)-sq(b))*angleA)*dpi-sq(b)*half;
 F radius=a*b/(a+b+g*2);
 F base=gap+sq(t)*half-top(zero,sq(radius)-sq(t))-G*K
            +lambda*(a-b)*(one-angleA*(4*dpi));
 F cost=(K-F(dpi)+alpha)*X-sq(t)/(c*X*4)-lambda*theta*w*(2*dpi);
 if(mode!=0||part!=2)cost=cost+top(zero,d*X*2-sq(t)/(c*X*2));
 return {base+g*cost*2,false};
}
struct Node{
 Box box;
 int part;
 int split;
 Z lower;
 int level;
 bool operator<(const Node&b)const{return lower>b.lower;}
};
using PQ=priority_queue<Node>;
Z calls=0;
int trimax=0;
Z nlim=2000;
void submit(PQ &nodes,int mode,int part,Box box,int level){
 calls++;
 trimax=max(trimax,level);
 if(mode>=3){
    if(box[2].b<box[3].a||box[3].b<box[4].a)return;
    box[3].b=min(box[3].b,box[2].b);
    box[4].b=min(box[4].b,box[3].b);
    if(box[4].a>box[4].b)return;
    box[3].a=max(box[3].a,box[4].a);
    box[2].a=max(box[2].a,box[3].a);
    if(box[3].a>box[3].b||box[2].a>box[2].b)return;
 }
 Result r=formula(mode,part,box,true);
 if(r.absent)return;
 F f=r.f;
 Box pt=box;
 I linear(0);
 int split=-1;
 double scale=0;
 for(int i=0;i<5;i++){
   I v=box[i],k=f.d[i];Z pos=k.a>=0?v.a:k.b<=0?v.b:(v.a+v.b)/2;
   pt[i]=I(pos,pos);
   linear=linear+k*(v-pt[i]);
   if(i>=2&&v.b-v.a>=2){
     double w=(v.b-v.a)*(.005+double(k.b-k.a)/S);
     if(w>scale){scale=w;split=i;}
   }
 }
 Z lower=max(f.r.a,(formula(mode,part,pt,false).f.r+linear).a);
 nodes.push({box,part,split,lower,level});
}
Z limit(PQ &q){return q.empty()?infinity:q.top().lower;}
Z down=0;
int attempted=0,accepted=0;
bool prove(I t,I s,int m){
 attempted++;
 I q=(1-s)/(1+s),M=sq(1-t*rat(1,2));
 I r(t.a,min(M.b,q.b)),a(t.a,q.b);
 PQ sets[5];
 for(int mode=0;mode<5;mode++){
    Box box={t,s,mode==1||mode==3?I(1):mode==4?a:r,mode==2?a:r,mode>=3?r:I(0)};
    for(int part=0;part<(mode==0?3:1);part++)submit(sets[mode],mode,part,box,0);
 }
 // atanh(s) <= s+s^3/[3(1-s^2)]
 Z loss=(rat(3,2)*sq(t)*(s+s*sq(s)/(3*(1-sq(s))))).b;
 for(int n=0;;n++){
    Z z[5];
    for(int i=0;i<5;i++)z[i]=limit(sets[i]);
    Z common=min({z[0],z[3],z[4]});
    Z total=2*(z[1]+z[2])+z[3]+z[4]+(2*m-6)*common-loss;
    if(common>=0&&total>=0){
       accepted++;
       cout<<"ok "<<t.a<<" "<<t.b<<" "<<s.a<<" "<<s.b<<" "<<m;
       for(auto v:z)cout<<" "<<v;
       cout<<" "<<total<<" "<<n<<endl;
       return true;
    }
    if(n>=nlim){
       if(t.b-t.a<500000&&s.b-s.a<1000000){
          cerr<<"slow "<<t.mid()<<" "<<s.mid()<<" bounds";
          for(auto v:z)cerr<<" "<<v*1./S;
          cerr<<" total "<<total*1./S<<endl;
       }
       return false;
    }
    int k=-1;
    if(common<0)k=common==z[0]?0:common==z[3]?3:4;
    else{
       double largest=-1;
       for(int i=0;i<5;i++)if(!sets[i].empty()){
          double sz=1;auto box=sets[i].top().box;
          for(int j=2;j<5;j++)if(box[j].a!=box[j].b)sz=min(sz,double(box[j].b-box[j].a)/S);
          if(i==0&&z[0]>min(z[3],z[4]))continue;
          if(sz>largest){largest=sz;k=i;}
       }
    }
    if(k<0||sets[k].empty())return false;
    Node x=sets[k].top();sets[k].pop();
    if(x.split<0)return false;
    int j=x.split;
    I y=x.box[j];Z mid=(y.a+y.b)/2;
    x.box[j].b=mid;submit(sets[k],k,x.part,x.box,x.level+1);
    x.box[j]=I(mid,y.b);submit(sets[k],k,x.part,x.box,x.level+1);
 }
}
void tile(I t,I s,int m,int depth){
 if(prove(t,s,m))return;
 down++;
 if(depth>23)throw runtime_error("incomplete");
 if((t.b-t.a)*2>=s.b-s.a){
    Z x=(t.a+t.b)/2;
    tile(I(t.a,x),s,m,depth+1);
    tile(I(x,t.b),s,m,depth+1);
 }else{
    Z x=(s.a+s.b)/2;
    tile(t,I(s.a,x),m,depth+1);
    tile(t,I(x,s.b),m,depth+1);
 }
}
I span(int a,int b){return I(rat(a,1000).a,rat(b,1000).b);}
int main(int argc,char**argv){
 dpi=inv(pi);
 if(argc>1)nlim=atoll(argv[1]);
 if(argc>5){
    tile(span(atoi(argv[2]),atoi(argv[3])),span(atoi(argv[4]),atoi(argv[5])),argc>6?atoi(argv[6]):4,0);
 }else{
    int cuts[]={0,135,160,200,240};
    for(int j=0;j<4;j++)tile(span(200,250),span(cuts[j],cuts[j+1]),4+j,0);
    if(accepted!=down+4)throw runtime_error("cover");
 }
 cout<<"done "<<accepted<<" "<<calls<<" "<<trimax<<endl;
}
