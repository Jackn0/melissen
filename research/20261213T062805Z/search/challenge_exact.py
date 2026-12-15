"""Exact external checks of validation/challenge.py on rational half-angle triangles."""
from fractions import Fraction as Q
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from validation.challenge import setup,sum_squares,sqrt_ge

def check(ok,*args):
    if not ok:raise ValueError(args)

def exact(cosines,sines,radius,orders):
    # All cosines and sines refer to half-angles. Work in exact curvatures.
    # Structures are (inside curvature, previous cap curvature, sqrt(q))
    # or (inside curvature, three exterior curvatures).
    k0=1/radius
    live=[]
    for c,s in zip(cosines,sines):
        h=c/(1+s)
        live.append((k0/(h*h),k0,h))
    sums={1:radius*radius}
    acc=sums[1]
    for j in range(2,max(orders)+1):
        f=live.pop(min(range(len(live)),key=lambda i:live[i][0]))
        k=f[0]
        acc+=1/(k*k)
        if j in orders:
            sums[j]=acc
        if len(f)==3:
            old,h=f[1:]
            live.append((k/(h*h),k,h))
            live.extend([(old+k+2*old/h,Q(0),old,k)]*2)
        else:
            for i in range(1,4):
                outside=f[:i]+f[i+1:]
                # Exchange the opposite circle by the Descartes reflection.
                live.append((2*sum(outside)-f[i],*outside))
    return sums

def main():
    for b in range(-8,9):
        for k in range(-9,10):
            for j in range(1,10):
                check(sqrt_ge(Q(k,3),Q(j*j,25),Q(b,4))==(Q(k*j,15)>=Q(b,4)),b,k,j)
    orders=(1,2,7,24,67,107)
    values=[Q(1,10**8),Q(1,20),Q(1,8),Q(1,4),Q(1,3),Q(2,5),Q(5,8),Q(4,5)]
    def half(u):
        return (1-u*u)/(1+u*u),2*u/(1+u*u)
    shapes=checks=0
    for u in values:
        for v in values:
            c,s=half(u)
            C,S=half(v)
            cc=s*C+c*S
            ss=c*C-s*S
            if ss<=0:
                continue
            shapes+=1
            radius=Q(5+shapes,7)
            a,b,d=(radius*r/t for r,t in [(c,s),(C,S),(cc,ss)])
            x=(a+d)*(c*c-s*s)
            y=(a+d)*(2*c*s)
            A=[Q(0),Q(0)]
            B=[a+b,Q(0)]
            E=[x,y]
            check(x*x+y*y==(a+d)**2 and (x-a-b)**2+y*y==(b+d)**2)
            sums=exact((c,C,cc),(s,S,ss),radius,orders)
            inputs=[{"sides":list(map(str,[b+d,a+d,a+b]))},
                    {"vertices":list(map(str,A+B+E))},{"vertices":list(map(str,E+B+A))}]
            for source in inputs:
                for digits in (1,4,19):
                    unit=10**digits
                    inside,R,ratios=setup(source,unit)
                    check(inside(a,radius,radius) and not inside(a,radius,radius+Q(1,10**60)))
                    check(R[0]<=radius**2<=R[1])
                    for n in orders:
                        low=R[0]*sum_squares(n,unit,ratios,False)/unit**2
                        high=R[1]*sum_squares(n,unit,ratios,True)/unit**2
                        check(low<=sums[n]<=high,source,digits,n)
                        checks+=1
    print("Signed square-root comparisons",17*19*9)
    print("Exact half-angle cases",shapes,"input formats",3,"digits",1,4,19,"orders",orders)
    print("PASS exact greedy sums enclosed",checks)

if __name__=="__main__":
    main()
