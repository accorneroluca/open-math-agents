"""Directed rational checks used in the two-ring and three-interior proofs."""
from fractions import Fraction as F
from independent import PI_LO, PI_HI, taylor


def sin_pi(x):
    if x==F(1,2):
        return F(1),F(1)
    assert 0<=x and x*PI_HI<PI_LO/2
    return taylor(x*PI_LO,True)[0],taylor(x*PI_HI,True)[1]


def cos_pi(x):
    if x==F(1,2):
        return F(0),F(0)
    assert 0<=x and x*PI_HI<PI_LO/2
    return taylor(x*PI_HI,False)[0],taylor(x*PI_LO,False)[1]


def packing(k,l,r):
    A=sin_pi(F(1,k))
    t=sin_pi(F(1,l))
    c=cos_pi(F(1,k))
    # Squared distance across the rings, minus squared sum of the weights.
    low=1+r*r-2*r*c[1]-(A[1]+r*t[1])**2
    high=1+r*r-2*r*c[0]-(A[0]+r*t[0])**2
    return low,high


for k,l,lo,hi in [(6,3,".29717",".29718"),(8,2,".32663",".32665"),(8,4,".38895",".38896")]:
    lo,hi=F(lo),F(hi)
    assert packing(k,l,lo)[0]>0>packing(k,l,hi)[1]
    assert hi*sin_pi(F(1,l))[1]<sin_pi(F(1,k))[0]


for k,l,r,threshold in [(7,7,F(".4471"),F("8.4286")),(10,5,F(".45"),F("8.57"))]:
    A=sin_pi(F(1,k))
    b0,b1=sin_pi(F(1,l))
    assert packing(k,l,r)[0]>0
    assert r*b1<A[0] and r*(1-b0)<A[0] and A[1]+r*(1-b0)<1
    lower=2*(k-1)*A[0]+2*(l-1)*r*b0+2*r
    assert lower>threshold


def boundary(d):
    return 2*sin_pi(F(d,360))[1]+20*sin_pi(F(360-d,3600))[1]


def inside(d):
    return 2*cos_pi(F(d,360))[1]+sin_pi(F(d,360))[1]


sqrt5_hi=F("2.236068")
assert sqrt5_hi**2>5
assert 2*PI_HI+sqrt5_hi<F("8.57")
assert 2*PI_HI*(1-F(44,360))<6
assert cos_pi(F(49,360))[0]**2>F(4,5)
checks=[22*sin_pi(F(1,11))[1]+inside(44),boundary(44)+inside(46),
        boundary(46)+inside(49),boundary(49)+sqrt5_hi]
assert all(z<F("8.4282") for z in checks)
print("All directed comparisons verified.")
