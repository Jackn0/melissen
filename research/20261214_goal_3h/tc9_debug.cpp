// Triangular small-root comparison, threshold squared in [1/81,1/64].
// The integer angle checker and floating proposal generator come from atlas.
#define main atlas_main
#include "../20261213T062805Z/atlas/fast.cpp"
#undef main
constexpr Z V0=T,D0=V0*V0,base_lo=D0/81,base_hi=D0/64;
constexpr W den0=W(Q)*Q/V0;
struct Small:Graph{
 struct Angle{Z a,g,H;int count;Z power[K];};
 struct Event{
   Z x,w;
   bool operator<(const Event&v)const{return x>v.x;}
 };
 int bound(Z b,Z B,Z c,Z C,Witness&X,Witness&Y,Witness*seedX,Witness*seedY){
   Z low[3]={ta(B,C,false),b,c},high[3]={ta(b,c,true),B,C};
   if(B<c||b>high[0]||T*T-B*C>T*(B+C))return 1;
   if(!low[0])return 0;
   prepare(Y,B,C,true,seedY);
   if(!Y.ok)return 0;
   Z r[K],l[K],R=V0;
   for(int i=0;i<m;i++){
      r[i]=divi(W(Y.X[i])*Y.X[i],den0,true);
      if(r[i]*9<=V0)return 2;
   }
   prepare(X,b,c,false,seedX);
   if(!X.ok)return 0;
   for(int i=0;i<m;i++){
      if(X.X[i]>Y.X[i])return 0;
      l[i]=divi(W(X.X[i])*X.X[i],den0);
      R=max(R,l[i]);
   }
   Z L[3]={},H[3]={},u[3];
   for(int j=0;j<nf;j++){
      auto [w,i,k]=face[j];
      if(w>=0||i<0)continue;
      L[w+3]+=divi(W(X.X[i])*X.X[k],den0);
      H[w+3]+=divi(W(Y.X[i])*Y.X[k],den0,true);
   }
   for(int i=0;i<3;i++){
      u[i]=max(Z(0),L[(i+1)%3]+L[(i+2)%3]-H[i]);
      Z z=high[i];
      if(z){
         W inc=W(D0-z*z)*u[i]/(2*T*z);
         if(inc>=9*V0)return 3;
         R=max(R,l[corner[i]]+Z(inc));
      }
   }
   Z a0=low[0];
   Z RR=V0+divi(W(D0-a0*a0)*max(Z(0),H[1]+H[2]-L[0]),2*T*a0,true);
   if(R>RR)return 3;
   W base=D0;Z top=base_hi;
   for(int i=0;i<m;i++){
      if(r[i]*9<=R)return 3;
      r[i]=min(V0,divi(W(r[i])*V0,R,true));
      base-=r[i]*r[i];
      top=min(top,r[i]*r[i]);
   }
   if(top<=base_lo)return 3;
   Z roots[2*K+1];int nroot=0;
   for(int j=0;j<nf;j++){
      auto [w,i,k]=face[j];
      if(w>=0){
         W abc=W(r[w])*r[i]*r[k];
         W den=W(r[i])*r[k]+W(r[w])*(r[i]+r[k])+2*rt(abc*(r[w]+r[i]+r[k]));
         Z v=divi(abc,den,true);
         if(v*v>base_lo)roots[nroot++]=v*v;
         continue;
      }
      if(i<0)continue;
      Z ab=r[i]*r[k];
      if(!ab)continue;
      Z v=divi(ab,r[i]+r[k]+2*rt(ab),true);
      if(v*v>base_lo)roots[nroot++]=v*v;
   }
   Angle angles[3];int nangle=0;
   for(int i=0;i<3;i++){
      Z x=low[i],z=high[i],g=x*x/T,G=divi(z*z,T,true);
      if(g*g<=base_lo)continue;
      int k=corner[i];Z a=r[k]*r[k];
      Z u0=divi(W(u[i])*V0,RR);
      Z r0=divi(W(l[k])*V0,RR);
      need(r0<=V0);
      Z M=max(divi(W(V0)*(D0-a),D0-g*g),divi(W(u0)*(V0+r0)*T,2*z*(V0+G)));
      auto&v=angles[nangle++];
      v.g=g;v.a=a;v.H=divi(W(V0)*x*x,W(T+x)*(T+x));v.count=0;
      Z P=V0;
      while(v.count<m&&M>0){
         v.power[v.count++]=min(V0,divi(W(M)*V0,P));
         M-=P;P=divi(W(P)*G*G,D0,true);
      }
   }
   for(int extra:{0,2,8}){
      Event events[512];int n=0;
      auto add=[&](Z z,Z w){need(n<512);events[n++]={z,w};};
      for(int i=0;i<nroot;i++)add(roots[i],-V0);
      for(int i=0;i<nangle;i++){
         auto &v=angles[i];
         for(int w:{1,2}){
            Z q=w==1?v.g:v.H;
            for(int j=0;j<extra&&q*q>base_lo;j++){
               Z z=q*q;
               add(z,w*V0);
               Z t=divi(W(z)*v.a,D0,true);
               if(t>base_lo)add(t,-w*V0);
               q=q*v.g/V0;
            }
            for(int j=0;j<v.count&&q*q>base_lo;j++){
               add(q*q,w*v.power[j]);q=q*v.g/V0;
            }
         }
      }
      add(top,0);add(base_lo,0);
      sort(events,events+n);
      W A=base*V0,S0=(m-1)*V0;
      bool ok=true;
      for(int j=0;j<n;j++){
         auto [z,w]=events[j];
         if(z<=top&&A+S0*z<=0){ok=false;break;}
         A+=W(w)*z;S0-=w;
      }
      if(ok)return extra==0?4:extra==2?5:6;
   }
   return 0;
 }
 bool certify(Z b,Z B,Z c,Z C,int dep,Witness&X,Witness&Y,Witness*seedX,Witness*seedY){
    depth=max(depth,dep);
    int p=bound(b,B,c,C,X,Y,seedX,seedY);
    if(p){count1[p]++;return true;}
    if(dep>=44){cerr<<b<<" "<<B<<" "<<c<<" "<<C<<" "<<T<<endl;return false;}
    Witness x,y;
    count1[0]++;
    if(B-b>=C-c){
       Z mid=(b+B)/2;need(mid>b);
       return certify(b,mid,c,C,dep+1,X,y,seedX,&Y)&&certify(mid,B,c,C,dep+1,x,Y,&X,seedY);
    }else{
       Z mid=(c+C)/2;need(mid>c);
       return certify(b,B,c,mid,dep+1,X,y,seedX,&Y)&&certify(b,B,mid,C,dep+1,x,Y,&X,seedY);
    }
 }
};
int main(int argc,char**argv){
 if(argc!=3)return 2;
 m=atoi(argv[1]);nf=2*m+1;
 int expected=atoi(argv[2]);need(3<=m&&m<=K&&expected>0);
 auto start=chrono::steady_clock::now();string s;
 int done=0;
 auto out=[&](const char*tag){
    cout<<tag<<" m="<<m<<" n="<<done;
    for(int i=0;i<=6;i++)cout<<" "<<count1[i];
    cout<<" depth="<<depth<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 };
 while(getline(cin,s)){
    Small g;g.read(s);
    Witness X,Y;
    if(!g.certify(T*2/5,T,0,T,0,X,Y,nullptr,nullptr)){out("FAIL");return 1;}
    done++;if(done%500==0)out("progress");
 }
 need(done==expected);
 Z sum=0;for(int i=1;i<=6;i++)sum+=count1[i];
 need(count1[0]+done==sum);
 out("PASS");
}
