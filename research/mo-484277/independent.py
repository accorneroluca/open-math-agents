"""Second interval proof of the five-point disk upper bound.

Boundary coordinates use rational Taylor bounds. Cartesian cross products
discard cells outside the possible hull. Held--Karp dynamic programming
tests path lengths. Only Python's standard library is needed.
"""
from fractions import Fraction as F
from functools import cache
from math import isqrt
import sys

TURN = 8192
S = 2**20
TARGET = 2*S + 2*isqrt(2*S*S)


def atan_bounds(q):
    p = sum(F((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(24))
    return p, p+F(1,49*q**49)


a,b = atan_bounds(5)
c,d = atan_bounds(239)
PI_LO, PI_HI = 16*a-4*d, 16*b-4*c


def taylor(x, sine):
    p = x if sine else F(1)
    total = p
    for j in range(1,13):
        i = 2*j + int(sine)
        p *= -x*x/((i-1)*i)
        total += p
    i += 2
    return total-p*x*x/((i-1)*i), total


def floor(x):
    return x.numerator//x.denominator


def ceil(x):
    return -floor(-x)


@cache
def corner(t):
    """Enclose (cos(2pi*t/TURN),sin(2pi*t/TURN)) at scale S."""
    quarter = TURN//4
    quadrant,k = divmod(t%TURN,quarter)
    if k==0:
        xlo=xhi=S
        ylo=yhi=0
    else:
        x0=2*PI_LO*k/TURN
        x1=2*PI_HI*k/TURN
        xlo=floor(S*taylor(x1,False)[0])
        xhi=ceil(S*taylor(x0,False)[1])
        ylo=floor(S*taylor(x0,True)[0])
        yhi=ceil(S*taylor(x1,True)[1])
    for _ in range(quadrant):
        xlo,xhi,ylo,yhi=-yhi,-ylo,xlo,xhi
    return xlo,xhi,ylo,yhi


@cache
def arc(a,b):
    q=TURN//4
    points=[corner(a),corner(b)]
    points.extend(corner(j) for j in range(q,TURN+1,q) if a<j<b)
    return (min(z[0] for z in points),max(z[1] for z in points),
            min(z[2] for z in points),max(z[3] for z in points))


def ceil_sqrt(x):
    k=isqrt(x)
    return k+(k*k<x)


@cache
def boundary_distance(lo,hi):
    min_cos=arc(lo,hi)[0]
    return min(2*S,ceil_sqrt(2*S*S-2*S*min_cos))


def products(a,b,c,d):
    return a*c,a*d,b*c,b*d


def outside_edge(a,b,p):
    # det(a-p,b-p) must be nonnegative for a CCW hull edge.
    ap=(a[0]-p[1],a[1]-p[0],a[2]-p[3],a[3]-p[2])
    bp=(b[0]-p[1],b[1]-p[0],b[2]-p[3],b[3]-p[2])
    return max(products(*ap[:2],*bp[2:])) < min(products(*ap[2:],*bp[:2]))


plan=[]
for mask in range(1,32):
    if mask.bit_count()<2:
        continue
    for end in range(5):
        if mask>>end&1:
            prev=mask^(1<<end)
            plan.append((5*mask+end, [(5*prev+j,5*j+end) for j in range(5) if prev>>j&1]))


def shortest_upper(edges):
    dp=[0]*160
    for index,pred in plan:
        dp[index]=min(dp[i]+edges[j] for i,j in pred)
    return min(dp[155:])


def verify(k):
    if k==3:
        box=[(0,(TURN+2)//3),(TURN//2,(2*TURN+2)//3)]+[(-S,S)]*4
    elif k==4:
        box=[(0,TURN//2),(0,3*TURN//4),(TURN//2,3*TURN//4)]+[(-S,S)]*2
    else:
        raise ValueError(k)
    visits=local=0
    def rec():
        nonlocal visits,local
        visits+=1
        ang=[(0,0)]+box[:k-1]
        # All gaps are at most the last, and the first is at most the penultimate.
        if ang[1][0]>ang[-1][1]-ang[-2][0]:
            return
        if any(ang[i][0]>ang[j][1] for j in range(k) for i in range(j)):
            return
        if any(ang[i+1][0]-ang[i][1]>TURN-ang[-1][0] for i in range(k-1)):
            return
        pts=[arc(*iv) for iv in ang]
        for j in range(k-1,len(box),2):
            p=box[j]+box[j+1]
            close_x=max(0,p[0],-p[1])
            close_y=max(0,p[2],-p[3])
            if close_x**2+close_y**2>S*S:
                return
            if k==3 and len(pts)==4 and pts[3][0]>p[1]:
                return
            if any(outside_edge(pts[i],pts[(i+1)%k],p) for i in range(k)):
                return
            pts.append(p)
        if k==4 and all(max(abs(u-i*TURN//4) for u in iv)<=TURN//128
                for i,iv in enumerate(ang)) and max(map(abs,pts[4]))<=S//16:
            local+=1
            return
        edges=[0]*25
        for i in range(5):
            for j in range(i):
                a,b=pts[i],pts[j]
                dx=max(a[1]-b[0],b[1]-a[0])
                dy=max(a[3]-b[2],b[3]-a[2])
                D=min(2*S,ceil_sqrt(dx*dx+dy*dy))
                if i<k:
                    D=min(D,boundary_distance(max(0,ang[i][0]-ang[j][1]),ang[i][1]-ang[j][0]))
                edges[5*i+j]=edges[5*j+i]=D
        if shortest_upper(edges)<=TARGET:
            return
        def priority(j):
            a,b=box[j]
            return 0 if b-a<=1 else (b-a)*(5*S if j<k-1 else TURN)
        j=max(range(len(box)),key=priority)
        assert priority(j), ("Unresolved cell",box)
        a,b=box[j]
        mid=(a+b)//2
        box[j]=(a,mid)
        rec()
        box[j]=(mid,b)
        rec()
        box[j]=(a,b)
    rec()
    print(f"{k} hull vertices: {visits} boxes, {local} local boxes, all certified",flush=True)


if __name__=="__main__":
    for arg in sys.argv[1:] or ["3","4"]:
        verify(int(arg))
