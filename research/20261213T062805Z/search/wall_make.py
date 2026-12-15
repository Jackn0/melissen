from pathlib import Path
def patch(src,dst,ops):
 s=Path(src).read_text()
 for a,b in ops:
    if a not in s: raise ValueError(a)
    s=s.replace(a,b)
 Path(dst).write_text(s)
patch("../edge/dyadic.hpp","wall_dyadic.hpp",[("B=36","B=41")])
patch("../radial/verify.cpp","wall_replay.cpp",[
 ("../edge/dyadic.hpp","wall_dyadic.hpp"),("t>=26*S","t>=30*S"),
 ("(z.a+z.b)/2","z.a+(z.b-z.a)*33/64"),
 ("(u.a+u.b)/2","u.a+(u.b-u.a)*33/64"),
 ("if(u.a>S/8)","if(u.a>S/16)"),
 ("phi(inv(lo(c)))","phi(inv(c))"),("phi(2/lo(u))","phi(2/u)"),
 ("if(c.a>S/8)","if(c.a>S/16)")])
patch("../radial/univariate.py","wall_independent.py",[
 ("m=1<<80","m=1<<96"),
 ("print('integral support boxes',verify(Q(0),Q(1),0))","print('integral support boxes',sum(verify(Q(i,96),Q(i+1,96),0) for i in range(96)))")])
