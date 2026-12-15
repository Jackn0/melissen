"""Independent cover and final sum checks for hallw/FIFTH.md."""
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
U=1<<36
def check(ok):
    if not ok:raise ValueError("inequality")


def run():
    s=F(24,100)
    c2=1-s*s
    check(F(97,100)**2<c2<F(971,1000)**2)
    check(s*s<F(248,1000)**2*c2)
    check(F(6,5)**2-F(4,5)**2/F(97,100)**2>F(86,100)**2)
    area=25*(F(971,1000)/(s*F(314,100))-F(1,2)+F(248,1000)/F(314,100)-sum(F(19,31)**(2*i)-F(1,25) for i in range(1,4)))
    check(area<F(21,2))
    print('angular exclusion at .24',area)
    for p,k in [(135,6),(160,5),(200,4)]:
        q=F(1000-p,1000+p)
        check(q<F(4,5) and q**k<F(1,5))
        print('s',p,'/1000 q^',k,'=',q**k)
    rows=(ROOT/'hallw'/'all.log').read_text().splitlines()
    check(rows[-1]=='done 626 20518220 106' and len(rows)==627)
    boxes=defaultdict(list)
    margins=[]
    for line in rows[:-1]:
        fields=line.split()
        check(fields[0]=='ok')
        t,T,s,S,m,a,b,c,d,e,margin,calls=map(int,fields[1:])
        check(m in range(4,8) and T>t and S>s and 0<=calls<=12500)
        common=min(a,d,e)
        check(common>=0)
        y=F(S,U)
        upper=F(3,2)*F(T,U)**2*(y+y**3/(3*(1-y*y)))
        actual=(2*b+2*c+d+e+(2*m-6)*common)-U*upper
        check(actual>=margin>=0)
        margins.append(margin)
        boxes[m].append((t,T,s,S))
    cut=[0,135,160,200,240]
    for m in range(4,8):
        rect=boxes[m]
        t=U//5;T=U//4;s=cut[m-4]*U//1000;S=(cut[m-3]*U+999)//1000
        check(sum((b-a)*(d-c) for a,b,c,d in rect)==(T-t)*(S-s))
        for i,(a,b,c,d) in enumerate(rect):
            check(t<=a<b<=T and s<=c<d<=S)
            for A,B,C,D in rect[:i]:check(b<=A or B<=a or d<=C or D<=c)
        print('root floor',m,'covered leaves',len(rect))
    print('PASS',len(margins),'rectangles minimum integer margin',min(margins))
if __name__=='__main__':run()
