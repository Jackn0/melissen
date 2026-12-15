"""Independent six-integer exact formulas for a greedy contact sequence.

For a line branch, the larger original corner disk has unit radius and
the x-axis points along the wall toward the vertex. Each row encodes
  D = A+B*lambda+C*lambda**2, z = (M+N*lambda+i*H)/D, radius = 1/D.
The geometry proof and the conversion to world coordinates are in ALGORITHM.md.
"""
from fractions import Fraction as F
from math import isqrt

LINE = (0,0,0,0,0,-1)
LARGE = (1,0,0,0,0,1)
SMALL = (0,0,1,0,2,1)
FIRST = (1,2,1,2,2,1)


def formulas(rows):
    """Reconstruct integer descriptors without the priority or center code."""
    gaps = {(-3,-2,-1):(None,0,None,None,None)}
    out = []
    for ix, row in enumerate(rows):
        face = tuple(row["contacts"])
        v, k, side, circle, fixed = gaps.pop(face)
        if v is None:
            out.append({"kind":"incircle"})
        elif side is None:
            out.append({"kind":"corner","vertex":v,"k":k})
        else:
            out.append({"kind":"branch","vertex":v,"side":side,"k":k,
                        "coefficients":list(circle)})
        if ix+1 == len(rows):
            break
        for j in range(3):
            child = face[:j]+face[j+1:]+(ix,)
            if v is None:
                gaps[child] = (-1-face[j],1,None,None,None)
            elif side is None:
                if j == 2:
                    gaps[child] = (v,k+1,None,None,None)
                else:
                    gaps[child] = (v,k-1,-1-child[0],FIRST,(LINE,LARGE,SMALL))
            else:
                kept = fixed[:j]+fixed[j+1:]+(circle,)
                other = tuple(2*sum(t)-b for t,b in zip(zip(*kept),fixed[j]))
                gaps[child] = (v,k,side,other,kept)
    return out


class Interval:
    """Signed enclosing integer endpoints, with positive common denominator u."""
    __slots__ = ("l","h","u")

    def __init__(self, l, h, u):
        self.l, self.h, self.u = l, h, u

    def __add__(self, q):
        if isinstance(q,int):
            return Interval(self.l+q*self.u, self.h+q*self.u, self.u)
        return Interval(self.l+q.l, self.h+q.h, self.u)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.h, -self.l, self.u)

    def __sub__(self, q):
        return self + -q

    def __mul__(self, q):
        if isinstance(q,int):
            a,b = self.l*q,self.h*q
            return Interval(min(a,b),max(a,b),self.u)
        p = self.l*q.l, self.l*q.h, self.h*q.l, self.h*q.h
        return Interval(min(p)//self.u, -((-max(p))//self.u), self.u)

    __rmul__ = __mul__

    def __truediv__(self, q):
        if q.l <= 0:
            raise ArithmeticError("Symbolic denominator too small for the verifier grid")
        a = q.h if self.l >= 0 else q.l
        b = q.l if self.h >= 0 else q.h
        return Interval(self.l*self.u//a, -((-self.h*self.u)//b), self.u)

    def sqrt(self):
        if self.h < 0:
            raise ArithmeticError("Negative square root interval")
        return Interval(isqrt(max(0,self.l)*self.u), isqrt(self.h*self.u)+1, self.u)

    def contains_within(self, center, tolerance):
        return (self.l >= (center-tolerance)*self.u and
                self.h <= (center+tolerance)*self.u)


def verify_coordinates(data, expressions, edge2, parts, R2):
    """Verify componentwise error <= 10^(3-digits) times the printed radius.

    Local coordinates relative to A and a power-of-two radius scale avoid loss
    when translating a tiny triangle by a large vector.
    """
    scale = F(2)**((R2[0].numerator.bit_length()-R2[0].denominator.bit_length())//2)
    aspect2 = max(edge2)/(scale*scale)
    guard = max(0,(aspect2.numerator.bit_length()-aspect2.denominator.bit_length()+1)//6)
    unit = 10**(data["digits"]+28+2*guard+len(str(data["n"])))
    eps = F(1,10**(data["digits"]-3))

    def number(x):
        y = x*unit
        return Interval(y.__floor__(), y.__ceil__(), unit)

    source = data["input"]
    if "sides" in source:
        a, b, c = map(F,source["sides"])
        x = (b*b+c*c-a*a)/(2*c)
        V = [(number(0),number(0)),(number(c/scale),number(0)),
             (number(x/scale),number((b*b-x*x)/(scale*scale)).sqrt())]
        anchor, orientation = (0,0), 1
    else:
        z = list(map(F,source["vertices"]))
        anchor = z[0],z[1]
        orientation = 1 if (z[2]-z[0])*(z[5]-z[1]) > (z[4]-z[0])*(z[3]-z[1]) else -1
        V = [(number((z[2*i]-anchor[0])/scale),number((z[2*i+1]-anchor[1])/scale))
             for i in range(3)]
    lengths = [number(q/(scale*scale)).sqrt() for q in edge2]
    I = [sum(v[j]*s for v,s in zip(V,lengths))/sum(lengths) for j in range(2)]
    R = Interval(number(R2[0]/(scale*scale)).l,number(R2[1]/(scale*scale)).h,unit).sqrt()
    lambdas, powers = [], []
    for a,b in parts:
        t = number(a)+number(b).sqrt()
        lam = t+(number(1)+t*t).sqrt()
        lambdas.append(lam)
        powers.append([number(1)])
    for i,(row,expr) in enumerate(zip(data["disks"],expressions)):
        if expr["kind"] == "incircle":
            c, r = I,R
        else:
            v = expr["vertex"]
            k = expr["k"]
            lam, seq = lambdas[v],powers[v]
            while len(seq) <= k:
                seq.append(seq[-1]/(lam*lam))
            c = [V[v][j]+seq[k]*(I[j]-V[v][j]) for j in range(2)]
            r = R*seq[k]
            if expr["kind"] == "branch":
                side = expr["side"]
                a,b,d,m,n,h = expr["coefficients"]
                bend = a+(b+d*lam)*lam
                r = r/bend
                delta = [(V[side-1][j]-V[side-2][j])/lengths[side] for j in range(2)]
                toward = 1 if v == (side-1)%3 else -1
                normal = [-orientation*delta[1], orientation*delta[0]]
                c = [c[j]+r*((m+n*lam)*toward*delta[j]+(number(h)-bend)*normal[j])
                     for j in range(2)]
        printed = F(row["r"])/scale
        tolerance = eps*printed
        for j,label in enumerate(("x","y")):
            q = (F(row[label])-anchor[j])/scale
            if not c[j].contains_within(q,tolerance):
                raise ArithmeticError(f"Coordinate {label} of disk {i} outside verified tolerance")
        if not r.contains_within(printed,tolerance):
            raise ArithmeticError(f"Radius of disk {i} outside verified tolerance")
    return {"origin":"vertex A","vertex_ids":"0=A, 1=B, 2=C",
            "side_ids":"0=BC, 1=CA, 2=AB",
            "coefficient_order":["A","B","C","M","N","H"],
            "expression_reference":"ALGORITHM.md",
            "max_abs_error_per_xy_or_r_in_units_of_printed_radius":str(eps),
            "formulas":expressions}

