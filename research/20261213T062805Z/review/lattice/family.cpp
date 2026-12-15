// Extends the determinant bound from squared length >=1 to >=5/6.
#define main base_checker
#include "proof.cpp"
#undef main
I arcs(I z){
  return angle(inv(root(z-1)));
}
void pinned(I lower,I upper,initializer_list<int> cuts){
    I e=negexp(I(1));
    I total=negexp(I(10))*(I(19)/(1-e)+2*e/sq(1-e));
    total=total+phi(lower)+2*phi(rat(16,10));
    int k=4;
    for(int j:cuts){
        I z=rat(j,1000);
        check((2*arcs(upper*z)+(k-2)*arcs(sq(z))).a>pi.b,"pin rank");
        total=total+phi(z);k++;
    }
    check(k==10&&(rat(1003,1000)*total).b<S/2,"pin score");
}
int main(){
   check((rat(124,100)*4*negexp(3*pi*rat(5,6))*rat(1001,1000)).b<rat(3,1000).a,"factor");
   pinned(rat(5,6),rat(85,100),{1748,2130,2515,2899,3281,3661});
   pinned(rat(85,100),rat(90,100),{1699,2081,2466,2849,3230,3609});
   pinned(rat(90,100),1,{1618,1999,2382,2764,3142,3518});
   cout<<"PASS pinned rank estimates"<<endl;
   Count c;
   solve({span(rat(5,6),1),span(1,rat(16,10)),span(I(0),rat(95,100))},0,3,c);
   cout<<"PASS derivative leaves "<<c.pass<<" splits "<<c.split<<" depth "<<c.depth<<endl;
}
