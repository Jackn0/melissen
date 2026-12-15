#define main preserved_mass_main
#include "mass.cpp"
#undef main
int count_disk=0;
void init_disks(Mat m,int last,int n=0){
 I x,y;
 for(int j=-1;j<=1;j++){
    C p=image(m,j?C(j,1):C(0));
    if(j<0){x=p.i;y=p.r+1;}
    else{x=lohi(x,p.i);y=lohi(y,p.r+1);}
 }
 if(std::max(x.b-x.a,y.b-y.a)<=rat(WIDTH,1000000).a)return;
 check(n<5000,"depth");
 C U=m.b*4+m.a*J*3,V=m.e*4+m.c*J*3;
 auto form=[](C u,C v){
    return halfval(u.r)*halfval(v.r)+halfval(u.i)*halfval(v.i);
 };
 Z W=form(V,V)-form(m.c,m.c);
 I h=rat(form(U,V)-form(m.a,m.c),W);
 I k=rat(form(U,J*V)-form(m.a,J*m.c),W);
 I r=rat(16,W);
 printf("%lld %lld %lld %lld %lld %lld\n",numlo(k.a),numhi(k.b),numlo(h.a+S),numhi(h.b+S),numlo(r.a),numhi(r.b));
 count_disk++;
 for(int j=-1;j<=1;j++)if(j!=last)init_disks(m*T(j),j,n+1);
 init_disks(m*T(last),last,n+1);
}
int main(){init_disks(Mat(),0);fprintf(stderr,"interior disks %d\n",count_disk);}
