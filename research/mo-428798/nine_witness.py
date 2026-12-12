"""Verify a nine-point no-three-collinear configuration with sixteen unit distances."""

from fractions import Fraction as F
from itertools import combinations
from math import isqrt


class K(tuple):
    """a + b sqrt(3), with rational coefficients."""
    def __new__(cls, a=0, b=0):
        return tuple.__new__(cls, (F(a), F(b)))

    def __add__(x,y):
        return K(x[0]+y[0],x[1]+y[1])

    def __sub__(x,y):
        return K(x[0]-y[0],x[1]-y[1])

    def __mul__(x,y):
        return K(x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0])

    def norm(x):
        return x[0]**2-3*x[1]**2

    def __truediv__(x,y):
        return x*K(y[0]/y.norm(),-y[1]/y.norm())

    def positive(x):
        a,b = x
        if a>=0 and b>=0:
            return bool(a or b)
        if a<=0 and b<=0:
            return False
        return a*a>3*b*b if a>0 else 3*b*b>a*a


def diff(x,y):
    return x[0]-y[0],x[1]-y[1]


def length2(x,y):
    u,v = diff(x,y)
    return u*u+v*v


def twice_area(x,y,z):
    u,v = diff(y,x)
    s,t = diff(z,x)
    return u*t-v*s


if __name__=="__main__":
    A=[(K(),K()),(K(1),K()),(K(F(1,2)),K(0,F(1,2))),
       (K(F(1,2)),K(0,F(-1,2)))]
    P=A+[(x+K(F(3,5)),y+K(F(4,5))) for x,y in A]
    assert all(twice_area(*triple)!=K() for triple in combinations(P,3))
    assert sum(length2(*pair)==K(1) for pair in combinations(P,2))==14
    c,d=P[2],P[7]
    t=length2(c,d)
    assert t.positive() and (K(4)-t).positive()
    rad=(K(4)-t)/(K(4)*t)
    norm=rad.norm()
    assert norm<0 or (isqrt(norm.numerator)**2!=norm.numerator or
                      isqrt(norm.denominator)**2!=norm.denominator)
    axis=[i for i,p in enumerate(P) if length2(c,p)==length2(d,p)]
    assert len(axis)<2
    print("squared distance",t,"radicand",rad,"norm",norm,"points on bisector",axis)
