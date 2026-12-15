// Signed moments are split, as the horizontal coordinate varies within each bin.
constexpr Z P=1000000000000LL;
constexpr int bins=512;
struct Row {
 I xi,mass,plus[2],minus[2];
 I weight(int i,I f)const{return plus[i]*f-minus[i]*f;}
};
vector<Row> rows;
struct Tr {I c,p,s;};
Tr trig(I V);
I cosine(Z x){
 x%=2*P;
 if(x>P)x=2*P-x;
 return trig(sq(rat(x,P))).c;
}
I cosine(Z a,Z b){
 I s=ext(cosine(a),cosine(b));
 for(Z k=(a+P-1)/P;k<=b/P;k++) s=ext(s,k%2?-1:1);
 return cap(s,I(-S,S));
}
void load(const string& file){
 ifstream f(file);
 vector<Row> table(bins);
 vector<int> counts(bins);
 Z x0,x1,y0,y1,l,r;
 I total;
 long long count=0;
 while(f>>x0){
    demand(bool(f>>x1>>y0>>y1>>l>>r),"short row");
    demand(0<=x0&&x0<=x1&&x1<=P&&0<=y0&&y0<=y1&&y1<=2*P&&0<=l&&l<=r&&r<=P,"data");
    int ix=(int)min(Z(bins-1),(x0+x1)*bins/(2*P));
    Row& R=table[ix];
    I x=ext(rat(x0,P),rat(x1,P)),mass=ext(rat(l,P),rat(r,P));
    R.xi=counts[ix]++?ext(R.xi,x):x;
    total=total+mass;R.mass=R.mass+mass;
    for(int i=0;i<2;i++){
       I s=cosine((i+1)*y0,(i+1)*y1);
       R.plus[i]=R.plus[i]+mass*pos(s);
       R.minus[i]=R.minus[i]+mass*pos(-s);
    }
    count++;
 }
 demand(f.eof()&&total.a<=S&&total.b>=S,"mass total");
 for(int i=0;i<bins;i++)if(counts[i]){
    rows.push_back(table[i]);table[i].xi=-table[i].xi;rows.push_back(table[i]);
 }
 cout<<"cover "<<count<<" bins "<<rows.size()/2<<" total ["<<total.a<<","<<total.b<<"] / "<<S<<endl;
}
