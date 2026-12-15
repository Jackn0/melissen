constexpr Z PREC=1000000000000LL;
struct Row {
 I xi,mass,plus[2],minus[2];
 I weight(int i,I f)const{return plus[i]*f-minus[i]*f;}
};
vector<Row> rows;
struct Tr {I c,p,s;};
I total,second;
void load(const string& in,const string& file){
 ifstream f(file),s(in);
 Z s0,s1,a,b;
 demand(bool(s>>s0>>s1>>a>>b),"header");
 demand(1305686728000<=s0&&s0<=s1&&s1<=2*PREC&&0<=a&&a<=b,"parameters");
 D=ext(rat(s0,PREC),rat(s1,PREC)); h=D-rat(1,2);o=D-1;
 alpha=ext(rat(a,PREC),rat(b,PREC));
 Z x0,x1;
 while(f>>x0){
    demand(bool(f>>x1),"short row");
    demand(0<=x0&&x0<=x1&&x1<=PREC,"data");
    Row R;
    R.xi=ext(rat(x0,PREC),rat(x1,PREC));
    auto getweight=[&](){
       Z l,r;
       demand(bool(f>>l>>r)&&0<=l&&l<=r,"weight");
       return ext(rat(l,PREC),rat(r,PREC));
    };
    R.mass=getweight();
    total=total+R.mass;
    second=second+R.mass*sq(R.xi);
    for(int i=0;i<2;i++){R.plus[i]=getweight();R.minus[i]=getweight();}
    rows.push_back(R);R.xi=-R.xi;rows.push_back(R);
 }
 demand(f.eof()&&total.a>0,"mass total");
 cout<<"s "<<D.mid()<<" alpha "<<alpha.mid()<<" bins "<<rows.size()/2<<" total ["<<total.a*1./S<<","<<total.b*1./S<<"] second "<<second.mid()<<endl;
}
