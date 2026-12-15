// Inhomogeneous renewal inside the central chamber.
#ifndef ORDER
#define ORDER 13
#endif
#ifndef TERMS
#define TERMS 640
#endif
#define main preserved_mass_main
#include "mass.cpp"
#undef main

I s,t,alpha;
I Zeta[M], Unit[M];
I A2[M][M],As[M][M],Ad[M][M];
I E2[M],Es[M],Ed[M];
I arc(I x){
 I r=x,sum=x,q=sq(x);
 for(int k=3;k<=63;k+=2){
  r=-r*q;sum=sum+r*rat(1,k);
 }
 return sum+I(-1,1);
}
const I PI=4*(arc(rat(1,2))+arc(rat(1,3)));
I l0(I x){
 I y=(x-1)/(x+1);
 check(absI(y).b<=rat(34,100).b,"log");
 I h=sq(y),f=0;
 for(int k=17;k>=0;k--)f=rat(1,2*k+1)+h*f;
 return 2*y*f+I(-1,1);
}
I ln(I x){
 int e=0;
 check(x.a>0,"positive log");
 while(x.b<S){x=x*2;e--;}
 while(x.b>2*S){x=x*H;e++;}
 static I l2=l0(2);
 return l0(x)+l2*e;
}
std::pair<I,I> exp_rel(I x){ // exp(x), (exp(x)-1)/x
 x=x*rat(1,64);
 check(absI(x).b<=S/2,"exp");
 I g=1;
 for(int j=16;j>=2;j--)g=1+x*g*rat(1,j);
 g=g+I(-1,1);I f=1+x*g;
 for(int j=0;j<6;j++){g=g*(1+f)*H;f=sq(f);}
 return {f,g};
}
I at(Z e){return I(e,e);}
std::pair<I,I> pw(I b){ // b^s and (b^s-b^2)/(2-s)
 I l=ln(b);
 auto w=(s-1)*l;
 I u=b*lohi(exp_rel(at(w.a)).first,exp_rel(at(w.b)).first);
 w=t*l;
 I x=lohi(exp_rel(at(w.a)).second,exp_rel(at(w.b)).second);
 return {u,-l*u*x};
}
struct Blocks{
 C orig[K+1][K+1],end[K+1][K+1],div[K+1][K+1];
 I positive[K+1][K+1],sum[K+1],all[K+1],dsum[K+1],dall[K+1];
 I ws,w2,wd;
 void form(I b0,C c,C a,C b,int kmax){
  auto y=pw(b0);
  ws=y.first;wd=y.second;w2=sq(b0);
  I Q=mag(c), A=mag(a), B0=mag(b),Y=inv(1-Q), X=A+B0*Y;
  check(Q.b<S,"pole");
  orig[0][0]=end[0][0]=1;div[0][0]=0;
  positive[0][0]=1;
  const C e=b-a*c;
  for(int k=1;k<=K;k++){
    orig[0][k]=orig[0][k-1]*c*((k-1+s)*rat(1,k));
    end[0][k]=end[0][k-1]*c*rat(k+1,k);
    div[0][k]=(div[0][k-1]*(s+k-1)-end[0][k-1])*c*rat(1,k);
    positive[0][k]=positive[0][k-1]*Q*rat(k+1,k);
  }
  for(int p=1;p<=kmax;p++){
    auto gen=[&](C (&z)[K+1][K+1]){
     z[p][0]=a*z[p-1][0];
     for(int k=1;k<=K;k++)z[p][k]=a*z[p-1][k]+e*z[p-1][k-1]+c*z[p][k-1];
    };
    gen(orig);gen(end);gen(div);
    I h=0;positive[p][0]=A*positive[p-1][0];
    for(int k=1;k<=K;k++){
     h=Q*h+B0*positive[p-1][k-1];
     positive[p][k]=A*positive[p-1][k]+h;
    }
  }
  for(int p=0;p<=kmax;p++){
    sum[p]=dsum[p]=0;
    I h=0;
    for(int k=0;k<=K;k++){sum[p]=sum[p]+positive[p][k];dsum[p]=dsum[p]+h;h=Q*(h+positive[p][k]);}
    all[p]=p?all[p-1]*X:sq(Y);
    dall[p]=all[p]*Q*Y;
  }
 }
 I error(int p,int q){return all[p]*all[q]-sum[p]*sum[q];}
 I derror(int p,int q){
  I u=dall[p]*all[q]+all[p]*dall[q]-dsum[p]*sum[q]-sum[p]*dsum[q];
  return absI(wd)*error(p,q)+w2*u;
 }
 void coeffs(int p,int q,int k,int l,I &xx,I &yy,I &zz){
  auto dotpair=[&](C (&a)[K+1][K+1],C (&b)[K+1][K+1])->I{
   I r=dot(a[p][k],b[q][l]);
   if(k!=l)r=r+dot(a[p][l],b[q][k]);
   return r;
  };
  xx=dotpair(orig,orig);yy=dotpair(end,end);
  zz=dotpair(div,orig)+dotpair(end,div);
 }
} F;
void accumulate(int n){
 I v=rat(1,n);
 const Mat m=Mat(C(v,0),0,-J,C(v,0))*R(1);
 C a0=J*U,D=m.c*a0+m.e,rec=inv(D),delta=J*(2*sq(v));
 C a=1+(J*3)*(m.a*a0+m.b)*rec;
 C b=delta*rec*rec,c=J*m.c*U*rec;
 F.form(2*sq(v)/mag2(D),c,a,b,K);
 for(int p=0;p<=K;p++)for(int q=0;q<=p;q++){
    int i=indexm(p,q);
    for(int k=0;k<=K;k++)for(int l=0;l<=k;l++){
        int j=indexm(k,l);I x,y,z;F.coeffs(p,q,k,l,x,y,z);
        As[i][j]=As[i][j]+2*F.ws*x;
        A2[i][j]=A2[i][j]+2*F.w2*y;
        Ad[i][j]=Ad[i][j]+2*(F.wd*x+F.w2*z);
    }
    I err=2*F.error(p,q);
    Es[i]=Es[i]+F.ws*err;
    E2[i]=E2[i]+F.w2*err;
    Ed[i]=Ed[i]+2*F.derror(p,q);
 }
}
I disk2[M],diskd[M];
void disk(int n){
 I r=rat(1,2*Z(n+1)*(n+2));
 I center=1-(6*n+9)*r;
 I pot[2*K+1],size[K+1],ds[K+1];
 pot[0]=1;for(int j=1;j<=2*K;j++)pot[j]=pot[j-1]*center;
 auto v=pw(r);
 size[0]=PI*sq(r);
 ds[0]=PI*(v.second+sq(r))/(s-1);
 for(int j=1;j<=K;j++){
    I w=9*j*sq(r);
    ds[j]=w*(ds[j-1]+size[j-1]*rat(1,j+1))/(s+j-1);
    size[j]=w*size[j-1]*rat(1,j+1);
 }
 for(int p=0;p<=K;p++)for(int q=0;q<=p;q++){
    int i=indexm(p,q),a=1,b=1;
    for(int k=0;k<=q;k++){
        I u=pot[p+q-2*k];
        disk2[i]=disk2[i]+size[k]*a*b*u;
        diskd[i]=diskd[i]+ds[k]*a*b*u;
        a=a*(p-k)/(k+1);b=b*(q-k)/(k+1);
    }
 }
}
I intersect(I x,I y){
 return I(std::max(x.a,y.a),std::min(x.b,y.b));
}
I dotrow(I m[][M],int i,I x[]){
 I v=0;for(int j=0;j<M;j++)v=v+m[i][j]*x[j];return v;
}
void printI(const char* tag,I x){
 fprintf(stderr,"%s [%lld,%lld] / %lld\n",tag,x.a,x.b,S);
}
void solve_s(){
 for(int n=1;n<=N;n++){accumulate(n);disk(n);}
 // F branch: 2 sum(4/n^2)^s and log correction times <= 2 log(4n)
 // disk branch: r<=1/n^2, r>=1/(18*n^2)
 I r=rat(1,Z(N)*N),L0=ln(N);
 I t2=2*N*sq(4*r)*rat(1,3);
 I ts=2*N*pw(4*r).first/(2*s-1);
 I td=ts*(2*L0+3+2/(2*s-1));
 I d2=N*PI*sq(r)*rat(1,3);
 I dd=N*PI*pw(r).first/((s-1)*(2*s-1))*(2*L0+3+2/(2*s-1)+1/(s-1));
 for(int i=0;i<M;i++)Unit[i]=I(-S,S);
 for(int g=0;g<40;g++)for(int i=0;i<M;i++){
    I h=dotrow(A2,i,Unit)+disk2[i]+sym(d2+(E2[i]+t2)*absI(Unit[0]));
    Unit[i]=intersect(Unit[i],h);
 }
 printI("area",Unit[0]);
 for(int i=0;i<M;i++){
    rhs[i]=diskd[i]+dotrow(Ad,i,Unit)+sym(dd+(Ed[i]+td)*absI(Unit[0]));
    Zeta[i]=I(-S,S);
 }
 printI("source",rhs[0]);
 Zeta[0]=1;alpha=I(0,100*S);
 for(int g=0;g<64;g++){
    alpha=intersect(alpha,(1-dotrow(As,0,Zeta)+sym(Es[0]+ts))/rhs[0]);
    for(int i=1;i<M;i++){
        I h=dotrow(As,i,Zeta)+alpha*rhs[i]+sym(Es[i]+ts);
        Zeta[i]=intersect(Zeta[i],h);
    }
 }
 printI("alpha",alpha);printI("Zeta1",Zeta[1]);printI("Zeta2",Zeta[2]);
}
I piece(Mat m,int j){
 I scale=1;
 while(std::max({absI(m.c.r).b,absI(m.c.i).b,absI(m.e.r).b,absI(m.e.i).b})>8*S){
    m.c=m.c*H;m.e=m.e*H;scale=scale*H;
 }
 const C E=m.c*J*U+m.e;
 const C c=J*m.c*U*inv(E);
 F.form(((j?2:1)*sq(scale))/mag2(E),c,0,0,0);
 I ss=0,dd=0,du=0;
 for(int k=0;k<=K;k++)for(int l=0;l<=k;l++){
   I x,y,z;F.coeffs(0,0,k,l,x,y,z);int i=indexm(k,l);
   ss=ss+x*Zeta[i]; dd=dd+x*Unit[i];du=du+z*Unit[i];
 }
 return F.ws*(ss+sym(F.error(0,0)))+alpha*(F.wd*dd+F.w2*du+sym(F.derror(0,0))*Unit[0]);
}
I remove_disk(Mat m);
I measure(Mat m){
 I v=0;for(int j=-1;j<=1;j++)v=v+piece(m*R(j),j);
 return v+remove_disk(m);
}
I remove_disk(Mat m){
 const C D=m.e+m.c*J*rat(3,4);
 I scale=1;
 C z=D,h=m.c*rat(1,4);
 while(std::max({absI(z.r).b,absI(z.i).b,absI(h.r).b,absI(h.i).b})>8*S){
    z=z*H;h=h*H;scale=scale*H;
 }
 I r=sq(scale)*rat(1,4)/(mag2(z)-mag2(h));
 return alpha*PI*(pw(r).second+sq(r))/(s-1);
}
I disk_total;
void subdivide(const Mat &m,int last,I weight,int n=0){
 I x,y;
 for(int j=-1;j<=1;j++){
    C p=image(m,j?C(j,1):C(0));
    if(j<0){x=p.i;y=p.r+1;}
    else{x=lohi(x,p.i);y=lohi(y,p.r+1);}
 }
 if(std::max(x.b-x.a,y.b-y.a)<=rat(WIDTH,1000000).a){
    check(weight.b>=0,"negative mass upper");
    Z u=numlo(weight.a),v=numhi(weight.b);
    printf("%lld %lld %lld %lld %lld %lld\n",numlo(x.a),numhi(x.b),numlo(y.a),numhi(y.b),u,v);
    sumlo+=u;sumhi+=v;lines++;depth=std::max(depth,n);
    return;
 }
 check(n<5000,"depth");
 I dw=remove_disk(m);weight=weight-dw;disk_total=disk_total+dw;
 for(int j=-1;j<=1;j++)if(j!=last){
    Mat b=m*T(j);
    I v=measure(b);
    weight=weight-v;
    subdivide(b,j,v,n+1);
 }
 subdivide(m*T(last),last,weight,n+1);
}
int main(int argc,char**argv){
 check(argc==3,"args");
 Z a=atoll(argv[1]),b=atoll(argv[2]);
 check(a>=1305686728000LL&&b<=2*P&&a<=b,"s");
 s=I(rat(a,P).a,rat(b,P).b);t=2-s;
 solve_s();
 printf("%lld %lld %lld %lld\n",a,b,numlo(alpha.a),numhi(alpha.b));
 I norm=measure(Mat());
 printI("full",norm);
 subdivide(Mat(),0,norm);
 printI("disk mass",disk_total);
 fprintf(stderr,"lines %d depth %d sum [%lld,%lld] / %lld\n",lines,depth,sumlo,sumhi,P);
 check(sumlo<=numhi(norm.b-disk_total.a)&&sumhi>=numlo(norm.a-disk_total.b),"total");
}
