"""Exact rational-input constructor and verifier for one through six discs.
The independent verifier only checks incidence, positivity, and every prefix
against the closed maximum formula. It never reruns the placement routine.
"""
from field import Field,Q,Number
from pathlib import Path
import argparse,json,sys

def require(condition,message):
    if not condition:raise ValueError(message)

def plus(p,q):return (p[0]+q[0],p[1]+q[1])
def minus(p,q):return (p[0]-q[0],p[1]-q[1])
def scale(x,p):return (x*p[0],x*p[1])
def square(p):return p[0]**2+p[1]**2
def cross(p,q):return p[0]*q[1]-p[1]*q[0]

class Triangle:
    def __init__(self,sides):
        require(len(sides)==3 and all(type(x) in (Q,int,str) for x in sides),'请输入三个有理数')
        a,b,c=e=tuple(map(Q,sides))
        s=sum(e)/2
        require(all(0<x<s for x in e),'三边须为正并构成非退化三角形')
        h=[s-x for x in e]
        delta2=s*h[0]*h[1]*h[2]
        cs=[s*h[i]/(e[(i+1)%3]*e[(i+2)%3]) for i in range(3)]
        # sqrt(cs_i)=cos(angle_i/2), 2 sin(angle_i/2)cos(angle_i/2)=2*area/(bc).
        F=Field(cs+[delta2])
        delta=F.sqrt(delta2)
        self.R=delta/s
        self.field=F
        self.sides=e
        self.V=((F(0),F(0)),(F(c),F(0)),(F((b*b+c*c-a*a)/(2*c)),2*delta/c))
        self.I=(F(h[0]),self.R)
        self.t=[]
        self.sines=[]
        for i in range(3):
            cos=F.sqrt(cs[i])
            sin=delta/(cos*e[(i+1)%3]*e[(i+2)%3])
            require(sin**2+cos**2==1 and 0<sin<1,'半角计算失败')
            self.t.append(cos/(1+sin))
            self.sines.append(sin)
        require(sum(self.t[j]*self.t[(j+1)%3] for j in range(3))==1,'三角形形状恒等式失败')
    def normal(self,i):
        dx,dy=minus(self.V[(i+2)%3],self.V[(i+1)%3])
        return (dy/self.sides[i],-dx/self.sides[i])

def construct(T,n):
    """Return actual (x,y,r) triples. Ties go to chains, then to lower indices."""
    require(type(n) is int and 1<=n<=6,'圆数须为 1 到 6 的整数')
    t,I,R,V=T.t,T.I,T.R,T.V
    choices=[(*I,R)]
    head=[u*u for u in t]
    j=t.index(max(t))
    g=(t[j]/(1+t[j]))**2
    used=0
    while len(choices)<n:
        i=head.index(max(head))
        if len(choices)>=4 and used<2 and g>head[i]:
            norm=T.normal((j+1+used)%3)
            p=plus(plus(I,scale(1-t[j],minus(V[j],I))),scale((t[j]-g)*R,norm))
            choices.append((*p,R*g))
            used+=1
        else:
            p=plus(V[i],scale(head[i],minus(I,V[i])))
            choices.append((*p,R*head[i]))
            head[i]=head[i]*(t[i]**2)
    return choices

def prefix_values(T,n):
    # Independent of geometric construction and the choice of a largest head.
    # (1-sin(A/2))/(1+sin(A/2)) = tan((pi-A)/4)^2.
    q=[(1-s)/(1+s) for s in T.sines]
    gap=max((1/(1+1/t))**4 for t in T.t)
    chains=[]
    for x in q:
        row=[T.field(0)]
        for j in range(n-1):row.append((1+row[-1])*(x*x))
        chains.append(row)
    best=[T.field(0)]
    for k in range(1,n+1):
        base=1+max(chains[0][i]+chains[1][j]+chains[2][k-1-i-j]
                   for i in range(k) for j in range(k-i))
        val=base if k<=4 else max(base,best[-1]+gap)
        best.append(val)
    return [T.R**2*a for a in best]

def verify(T,discs):
    n=len(discs)
    require(1<=n<=6,'圆数超出已证明范围')
    goals=prefix_values(T,n)
    value=T.field(0)
    for i,(x,y,r) in enumerate(discs):
        require(r>0,f'圆 {i+1} 半径非正')
        for j in range(3):
            a,b=T.V[(j+1)%3],T.V[(j+2)%3]
            require(cross(minus(b,a),minus((x,y),a))>=r*T.sides[j],f'圆 {i+1} 超出第 {j+1} 条边')
        for j,(u,v,s) in enumerate(discs[:i]):
            require(square((x-u,y-v))>=(r+s)**2,f'圆 {i+1} 和圆 {j+1} 内部相交')
        value=value+r*r
        require(value==goals[i+1],f'前 {i+1} 圆未达到面积公式')
    return value

def describe(T,discs):
    value=verify(T,discs)
    return dict(format='triangle-discs-v1',sides=list(map(str,T.sides)),n=len(discs),
                radicands=list(map(str,T.field.base)),
                discs=[dict(x=x.coords(),y=y.coords(),r=r.coords()) for x,y,r in discs],
                area_over_pi=value.coords())

def read(data):
    require(set(data)=={'format','sides','n','radicands','discs','area_over_pi'} and data['format']=='triangle-discs-v1','格式不符')
    require(type(data['sides']) is list and all(type(s) is str for s in data['sides']),'边长格式不符')
    T=Triangle(data['sides'])
    require(list(map(str,T.field.base))==data['radicands'],'根式基底不匹配')
    require(type(data['n']) is int and type(data['discs']) is list and 1<=data['n']==len(data['discs'])<=6,'圆个数有误')
    points=[]
    for obj in data['discs']:
        require(type(obj) is dict and set(obj)=={'x','y','r'},'圆盘格式不符')
        points.append(tuple(T.field.decode(obj[k]) for k in ('x','y','r')))
    value=verify(T,points)
    require(value==T.field.decode(data['area_over_pi']),'面积和不符合半径平方和')
    return T,points,value

def main():
    p=argparse.ArgumentParser(description='有理数边长的一至六圆精确构造与验证')
    p.add_argument('inputs',metavar='ARG',nargs='*',help='三个边长和圆数，例如 3 4 5 6')
    p.add_argument('--output',type=Path,help='输出精确数据，使用尚不存在的 JSON 文件名')
    p.add_argument('--check',type=Path,help='复查给定 JSON 内的每个前缀')
    args=p.parse_args()
    try:
        if args.check:
            require(not args.inputs and not args.output,'检查模式仅接受 --check')
            T,discs,value=read(json.loads(args.check.read_text()))
        else:
            require(len(args.inputs)==4,'请依次输入边长 a b c 和圆数 n')
            T=Triangle(args.inputs[:3]);n=int(args.inputs[3])
            discs=construct(T,n)
            data=describe(T,discs)
            value=T.field.decode(data['area_over_pi'])
            if args.output:
                with args.output.open('x') as f:json.dump(data,f,indent=2)
    except (ArithmeticError,KeyError,IndexError,TypeError,ValueError,OSError) as ex:
        p.error(str(ex))
    print('三边',' '.join(map(str,T.sides)),'圆数',len(discs))
    for i,(x,y,r) in enumerate(discs,1):print(f'{i}   ({x}, {y})   r = {r}')
    print(f'总面积 = π * ({value})')
    print('PASS  所有圆在三角形内、半径为正、内部互不相交且各前缀面积精确匹配。')

if __name__=='__main__':main()
