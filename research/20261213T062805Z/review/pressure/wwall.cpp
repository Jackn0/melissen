// Two-wall wedge, opening the contact between root and a wall, t >= 1/128.
#define main old_entry
#include "finite.cpp"
#undef main
struct WallGap:Test{
  I h;
  Z bad=0;double deficit=0;
  void spine(){
    // Since t<=1/4, at least the first paired rung can contribute.
    I A=1+h,f=inv(sq(sq(A))),C=(1+b)*rat(1,2)/A;
    I base=2*mu-h*f/A-rat(1,4)*f;
    I slope=C-rat(1,4);
    Z hi=S/16;
    e.push_back({hi,(base-rat(1,16)*slope).a,slope.a});
    // Paired side addresses starting with the unpaired i=1.
    I coeff=(1+b)*A*rat(1,2)/(sq(A)+b)-rat(1,4);
    if(coeff.a<0)throw runtime_error("side coefficient");
    tree({0,0},{1,0},{sq(A),0},coeff,-1);
    tree({b,0},{1,0},{sq(A),0},coeff,-1);
  }
  void sideA(){
    // Normalize D1 and all homogeneous A-wedge descendants.
    if(b.b*KMAX<S)return;
    I B0=inv(h),K1=inv(b),nu=(1-sq(b))*rat(1,4)/b;
    Pair anchor{K1,-nu*K1};
    disk(anchor,-b*rat(1,2),1);
    if(sq(b).b*KMAX>=S){
      I k=sq(K1);
      tree({0,0},anchor,{k,-nu*k},-b,1);
      tree({0,0},anchor,{k,-nu*k},0,0); // same instantaneous term in the second family
    }
    Pair prev{0,0};
    for(int j=1;j*j<=KMAX;j++){
      I B=B0+(j-1),k=sq(B);
      if(k.a>KMAX*S)break;
      I q=sq(k)*rat(1,6)+(rat(1,3)-mu)*k+B0*(K1-1)*B*rat(1,12);
      Pair r{k,-q};
      if(j>1&&!disk(r))break;
      tree(prev,r,{1,mu});
      if(j>1)tree(prev,r,{0,0});
      prev=r;
    }
  }
  void sideB(){
    Pair prev{b,0};
    for(int j=1;j*j<=KMAX;j++){
      I B=h+j,k=sq(B);
      I q=sq(k)*rat(1,6)+(rat(1,3)-mu)*k-h*(1-b)*B*rat(1,12);
      Pair r{k,-q};
      if(j>1&&!disk(r))break;
      tree(prev,r,{1,mu});
      if(j>1)tree(prev,r,{0,0});
      prev=r;
    }
  }
  bool check(){
    if(b.b*KMAX>=S&&b.a<S/256)return false;
    e.clear();spine();sideA();sideB();
    Z hi=S/16;
    e.push_back({bottom,0,0});
    // The base term at t^2=1/16 is present even at the left endpoint.
    Event root=e[0];e[0]=Event{hi,0,0};
    sort(e.begin(),e.end());events+=e.size();
    W flat=W(root.j)*S+W(hi)*root.w,slope=root.w;
    Z margin=S;
    for(auto r:e){
        if(r.t<bottom)break;
        if(r.t<=hi){
            W p=flat-slope*r.t+W(min(0LL,r.j))*S;
            if(p<=0){bad=r.t;deficit=double(p)/S/S;return false;}
            margin=min(margin,checked(p>>B));
        }
        flat+=W(r.j)*S+W(r.w)*r.t;slope+=r.w;
    }
    mindiff=min(mindiff,margin);return true;
  }
  void run(I H,int level){
    h=H;b=sq(h);mu=(1+b)*rat(1,4);attempts++;
    if(check()){leaves++;depth=max(depth,level);return;}
    if(level>=23){
       cerr<<"unresolved h="<<h.mid()<<" t="<<sqrt(double(bad)/S)<<" deficit="<<deficit<<endl;
       throw runtime_error("precision");
    }
    Z m=(H.a+H.b)/2;
    run(I(H.a,m),level+1);run(I(m,H.b),level+1);
  }
};
int main(){
   WallGap t;
   for(int i=0;i<128;i++)t.run(I(S*i/128,S*(i+1)/128),0);
   assert(t.attempts==2*t.leaves-128);
   cout<<"PASS KMAX="<<KMAX<<" calls="<<t.attempts<<" leaves="<<t.leaves<<" depth="<<t.depth<<" eval="<<t.events<<" margin="<<t.mindiff<<endl;
}
