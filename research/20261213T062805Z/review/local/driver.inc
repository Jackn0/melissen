// Every accepted primitive graph must pass both the large- and small-t checks.
#include <chrono>
int main(int argc,char**argv){
  assert(argc>=4);
  int m=atoi(argv[1]),first=atoi(argv[2]),last=atoi(argv[3]);
  int low=argc>4?atoi(argv[4]):10,high=argc>5?atoi(argv[5]):36;
  int nx=argc>6?atoi(argv[6]):4,ny=argc>7?atoi(argv[7]):3;
  assert(m>=3&&m<=12&&first>=0&&last>first&&0<low&&low<high&&high<KMAX);
  assert(nx>=1&&ny>=1&&nx<=8&&ny<=8);int L=1<<nx,H=1<<ny;
  int done=first;
  while(map0.read()){
    if(map0.m!=m||map0.idx<first||map0.idx>=last)continue;
    assert(map0.idx==done);done++;
    auto start=chrono::steady_clock::now();
    Test f;
    for(int i=0;i<32;i++)if(!f.rec(i*(U/32),(i+1)*(U/32),0,U,0))return 1;
    cout<<"LARGE "<<m<<' '<<map0.idx<<" ok="<<f.ok<<" attempts="<<f.attempts<<" events="<<f.events<<" depth="<<f.depth<<" margin-unit="<<f.margin<<endl;
    long count=0,boxes=0,sweeps=0,atoms=0,attempts=0;
    int depth=0,depth2=0;
    auto visit=[&](auto& self,I x,I X,I y,I Y,int n)->bool{
       auto r=new Rect{x,X,y,Y};r->lo=low;r->hi=high;
       bool ok=r->test(n<2?4:n<4?5:7);attempts++;
       boxes+=r->boxes;sweeps+=r->nsweeps;atoms+=r->atoms;
       if(ok){count++;depth=max(depth,n);depth2=max(depth2,r->maxdepth);}
       if(!ok&&n>=7){
           cerr<<"UNRESOLVED "<<x<<' '<<X<<' '<<y<<' '<<Y<<" err="<<r->err<<" cnt="<<r->cnt<<" par="<<r->parmax<<" asym="<<double(r->asym)/(double(U)*ONE)<<" maxdepth="<<r->maxdepth<<" boxes="<<r->boxes<<" sweeps="<<r->nsweeps<<endl;
           delete r;return false;
       }
       delete r;
       if(ok)return true;
       I a=(x+X)/2,b=(y+Y)/2;
       return self(self,x,a,y,b,n+1)&&self(self,x,a,b,Y,n+1)&&self(self,a,X,y,b,n+1)&&self(self,a,X,b,Y,n+1);
    };
    for(int i=0;i<L;i++)for(int j=0;j<H;j++)if(!visit(visit,i*(U/L),(i+1)*(U/L),j*(U/H),(j+1)*(U/H),0))return 2;
    assert(count*4==attempts*3+L*H);
    cout<<"SMALL "<<m<<' '<<map0.idx<<" low="<<low<<" high="<<high<<" n="<<map0.n<<" lam="<<map0.lam<<" ok="<<count<<" attempts="<<attempts<<" boxes="<<boxes<<" sweeps="<<sweeps<<" atoms="<<atoms<<" depth="<<depth<<" depth2="<<depth2<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  }
  assert(done==last);
  cout<<"PASSED "<<m<<' '<<first<<' '<<last<<endl;
}
