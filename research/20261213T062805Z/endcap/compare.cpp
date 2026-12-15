// Remaining shape comparison for QUARTER.md, using outward dyadic first derivatives.
#include "../edge/dyadic.hpp"
using F=J<4>;
using Box=std::array<I,4>;
const F one(1),two(2),half(rat(1,2)),quarter(rat(1,4)),tau(rat(1,16));
F upper(F h){return one-sq(h)*rat(1,6)+sq(sq(h))*rat(3,40);}
F phase(F h){return h*upper(h)*rat(1,2);}
F eta(F h,F x,bool neg=false){
 F z=h*x;
 // L(z) = log(1+z)/z; partial sum through term -z^7/8
 F t(rat(1,8));
 for(int i=7;i>=1;i--)t=F(rat(1,i))-z*t;
 if(neg)t=t+sq(sq(sq(z)))/(one+z)*rat(1,9);
 return x*t*rat(1,4)/(neg?one-sq(h)*rat(1,6):upper(h));
}
F sine(F h){return h/root(one+sq(h));}
F alpha(F h){return (quarter+sq(h)*half)/root(one+sq(h)) - h*angle(h)/F(pi);}
F corr(F h,F x,F y,F k,F coeff){
 return (alpha(h)-k)*(x+h*sq(x)*rat(1,2))
       +sine(h)*coeff*(sq(y)-sq(one+h*x));
}
F tangent_cap(F H){return H*rat(1,2)-quarter+F(rat(1,32))/H;}
struct Case{
 int sign;   // 0 one angle, -1 or +1 split
 bool cross; // negative three-disk charge possible
 I penalty;
};
struct Answer{
 bool out=false;
 F diff[2],slack;
};
Answer eval(const Box& box,const Case& tag,bool prune){
 F w(box[0],0),d(box[1],1),z(box[2],2),r(box[3],3);
 F e=(w+d)/(one-w*d),H=two/(one-w*d),C=angle(e)/F(pi);
 Answer res;
 auto reject=[&](){res.out=true;return res;};
 if(prune&&((w-d).r.a>0||(d*e).r.a>S||(z-tangent_cap(H)).r.a>0))return reject();
 if(tag.sign){
   F k(rat(254,1000)),coeff(rat(14,1000)),x=r*I(tag.sign);
   F v=e*(one-z),D=(d-w)*(one-z)/(one-w*d),Y=H-(H-one)*z;
   F actual=(Y-z+sq(x-D)/(Y+z))*rat(1,2);
   F bound[2]={one-(tag.sign<0?w:d)*r,actual};
   F other=one-(tag.sign<0?d:w)*r;
   if(prune)for(F y:bound){
     if((sq(r)-y*other).r.a>0||y.r.b<(tag.cross?rat(805,1000).a:quarter.r.a))return reject();
   }
   F delta=eta(w,x,tag.sign<0)+eta(d,-x,tag.sign>0)+eta(w,v)+eta(d,v);
   F losses=phase(w)+phase(d);
   res.slack=losses-delta-half;
   F base=(k*e-C)*(one-sq(z))+corr(w,v,z,k,coeff)+corr(d,v,z,k,coeff)
      +tau*(losses-delta)+F(tag.penalty);
   for(int j=0;j<2;j++)res.diff[j]=base+corr(w,x,bound[j],k,coeff)+corr(d,-x,bound[j],k,coeff);
 }else{
   F k(rat(255,1000)),coeff(rat(8,1000)),b=one/d,y=r;
   F x=b*(one-y),v=e*(one-z),length=x+v;
   if(prune&&(sq(length)-y*z*4).r.b<0)return reject();
   F beta=angle(b)/F(pi);
   F a=(k*e-C)*(one-sq(z))+(k*b-beta)*(one-sq(y))
         +corr(w,x,y,k,coeff)+corr(w,v,z,k,coeff)
         +tau*(phase(w)-eta(w,x)-eta(w,v))
         -(k-F(rat(15,64)))*length+F(tag.penalty);
   F q=sq(root(one+sq(d))-d);
   res.diff[0]=a;res.diff[1]=a+tau-sq(q);
   res.slack=F(-1);
 }
 return res;
}
bool negative(const F& f,const F& mid,const Box& box,const Box& ctr){
 if(f.r.b<=0)return true;
 I val=mid.r;
 for(int i=0;i<4;i++)val=val+f.d[i]*(box[i]-ctr[i]);
 return val.b<=0;
}
Z splits=0,leaves=0,depth=0;
void run(Box box,Case tag,int level=0){
 depth=std::max(depth,Z(level));
 Answer a=eval(box,tag,true);
 if(a.out||(a.slack.r.b<=0&&(a.diff[0].r.b<=0||a.diff[1].r.b<=0))){leaves++;return;}
 Box ctr=box;
 for(I& v:ctr){Z m=(v.a+v.b)/2;v=I(m,m);}
 Answer c=eval(ctr,tag,false);
 if(negative(a.slack,c.slack,box,ctr)&&(negative(a.diff[0],c.diff[0],box,ctr)||negative(a.diff[1],c.diff[1],box,ctr))){
   leaves++;return;
 }
 int j=0;
 if(level>108){
   for(auto v:box)std::printf("[%.11f,%.11f] ",v.a*1./S,v.b*1./S);
   std::printf("center %.10f %.10f %.10f\n",c.slack.r.mid(),c.diff[0].r.mid(),c.diff[1].r.mid());
   std::fflush(stdout);throw std::runtime_error("unresolved");
 }
 for(int i=1;i<4;i++)if(box[i].b-box[i].a>box[j].b-box[j].a)j=i;
 if(box[j].b-box[j].a<=1)throw std::runtime_error("precision");
 ++splits;
 I saved=box[j];
 box[j].b=ctr[j].a;
 run(box,tag,level+1);
 box[j]=I(ctr[j].a,saved.b);
 run(box,tag,level+1);
}
I span(int a,int b){return I(rat(a,10000).a,rat(b,10000).b);}
void check(int sign,bool cross,int l,int h,int w,int cost){
 Box box={span(0,w),span(l,h),span(2500,cross?6500:(sign?8050:8350)),span(sign?0:2500,10000)};
 splits=depth=leaves=0;
 run(box,{sign,cross,rat(cross?cost:0,10000)});
 if(splits+1!=leaves)throw std::runtime_error("incomplete");
 std::printf("%2d %d d %4d..%5d w<=%4d  leaves %lld depth %lld\n",sign,int(cross),l,h,w,leaves,depth);
 std::fflush(stdout);
}
int main(){
 for(bool cross:{false,true}){
   check(0,cross,4600,7500,772,30);
   check(0,cross,7500,10000,694,30); // d=0.75 is already covered by the preceding row
   for(int side:{-1,1}){
     check(side,cross,400,800,800,19);
     check(side,cross,800,1400,1400,28);
     check(side,cross,1400,1750,1160,28);
     check(side,cross,1750,2340,1000,28);
     check(side,cross,2340,3540,870,28);
     check(side,cross,3540,4600,772,28);
   }
 }
}
