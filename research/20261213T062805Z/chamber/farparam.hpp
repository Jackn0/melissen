// Infinite end, with t=1/sqrt(x^2+z^2), v=-x t. Account for q^{-h} after pulling out r^{-2h}.
long long farbox=0;
void far(I t,I v,int dep){
    ++farbox;
    I sum=0;
    auto Q=[&](I x){return cap(1+2*v*t*x+sq(t*x),ext(rat(25,36),rat(49,36)));};
    auto weight=[&](I q){return ex(-h*ext(lg(I(q.a,q.a)),lg(I(q.b,q.b))));};
    for(auto &row:rows){
       I x=row.xi,q=Q(x),j=-(v+t*x)*t/q;
       I A=o*(o-1)+4*h*o*x*j+2*h*(1-sq(x))*(sq(t)/q-2*(h+1)*sq(j));
       // w>=pi*(6^2+12v x+x^2)^{1/2}. The r derivative at fixed v is positive.
       I w=pi*root(cap(36+12*v*x+sq(x),I(25*S,49*S)));
       w=I(w.a,w.a);
       I tail=rat(46,100)*C0*ex(o*lg(w)-w)*sq(w)*sq(w);
       sum=sum+row.mass*weight(q)*(A+tail);
    }
    I integral=0;
    constexpr int m=64;
    for(int k=0;k<m;k++){
       I x=I(-S+k*(2*S/m),-S+(k+1)*(2*S/m));
       integral=integral+weight(Q(x));
    }
    sum=sum+2*alpha*((3-D)*divi(integral,m/2)-2*(weight(Q(-1))+weight(Q(1))));
    if(sum.b<0)return;
    if(dep>=18){
       cerr<<"FAR UNRESOLVED "<<t.mid()<<" "<<v.mid()<<" upper "<<sum.b*1./S<<endl;throw logic_error("far");
    }
    if(7*(t.b-t.a)>v.b-v.a){
       Z c=(t.a+t.b)/2;far(I(t.a,c),v,dep+1);far(I(c,t.b),v,dep+1);
    }else{
       Z c=(v.a+v.b)/2;far(t,I(v.a,c),dep+1);far(t,I(c,v.b),dep+1);
    }
}
