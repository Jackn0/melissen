// Opening between the root disk and the external disk in the two-wall wedge.
#define main old_entry
#include "finite.cpp"
#undef main
struct DiskGap:Test{
  I h;
  Z hwm=0;
  void root(){
    // X itself is accounted for explicitly, then periodic positive mass by a hinge lower bound.
    if(c.b*KMAX<S)return;
    I R=inv(c);
    I w=inv(D);
    disk({R,0},w,-1);
    tree({0,0},{1,0},{R,0},w*2,-1);
  }
  void cusp(){
    I w=-sq(1+h)*rat(1,4);
    Pair prev{};
    for(int i=1;i<=n+1;i++){
      Pair r{sq(1+h*i),2*w*h*(1+h*i)};
      I tail=i==n+1?w:I(0);
      int mode=i==n+1?1:0;
      if(!disk(r,tail,mode))break;
      if(i>1){tree(prev,r,{0,0},tail,mode);tree(prev,r,{c,0},tail,mode);}
      prev=r;
    }
  }
  void side(){
    cusp();
    Pair prev{0,0};
    I v=h*sq(1+h)*(1+h)*rat(1,2);
    for(int j=1;j*j<=KMAX;j++){
       I k=D*(j*j)+2*j*h;
       I q=sq(D)*(j*j*(j*j-1))*rat(1,6)+2*D*h*(j*(j*j-1))*rat(1,3)
           +(sq(c)+3*c)*(j*(j-1))*rat(1,2)+j*v;
       Pair r{k,-q};
       if(j>1&&!disk(r))break;
       tree(prev,r,{1,mu});
       if(j>1)tree(prev,r,{c,0});
       prev=r;
    }
  }
  bool check(){
    if(c.b*KMAX>=S&&c.a==0)return false;
    e.clear();root();side();side();
    Z hi=sq(inv(sq(1+h))).b;
    e.push_back({hi,0,0});e.push_back({bottom,0,0});
    sort(e.begin(),e.end());events+=e.size();
    W flat=W(2*mu.a)*S,slope=0;Z margin=S;
    for(auto r:e){
        if(r.t<bottom)break;
        if(r.t<=hi){
            W p=flat-slope*r.t+W(min(0LL,r.j))*S;
            if(p<=0){hwm=r.t;return false;}
            margin=min(margin,checked(p>>B));
        }
        flat+=W(r.j)*S+W(r.w)*r.t;slope+=r.w;
    }
    mindiff=min(mindiff,margin);return true;
  }
  void run(I H,int level){
    h=H;c=sq(h);D=1+c;mu=(1-c)*rat(1,2);attempts++;
    if(check()){leaves++;depth=max(depth,level);return;}
    if(level>=26){
       cerr<<"unresolved h="<<h.mid()<<" t="<<sqrt(double(hwm)/S)<<endl;
       throw runtime_error("precision");
    }
    Z m=(H.a+H.b)/2;
    run(I(H.a,m),level+1);run(I(m,H.b),level+1);
  }
};
int main(int argc,char**argv){
   DiskGap t;
   if(argc>1)t.n=atoi(argv[1]);
   assert(t.n>=1&&t.n<=64);
   for(int i=0;i<64;i++)t.run(I(S*i/64,S*(i+1)/64),0);
   assert(t.attempts==2*t.leaves-64);
   cout<<"PASS KMAX="<<KMAX<<" n="<<t.n<<" calls="<<t.attempts<<" leaves="<<t.leaves<<" depth="<<t.depth<<" eval="<<t.events<<" margin="<<t.mindiff<<endl;
}
