"""Rational comparisons for the radial-excursion interior bounds."""
from fractions import Fraction as F
from math import isqrt

def roots(lo,hi):
    S=10**12
    a=isqrt((lo*S*S).numerator//(lo*S*S).denominator)
    b=isqrt((hi*S*S).numerator//(hi*S*S).denominator)+1
    return F(a,S),F(b,S)

r2lo,r2hi=roots(F(2),F(2))
alo,ahi=roots((2-r2hi)/4,(2-r2lo)/4)  # sin(pi/8)
_,chi=roots((2+r2lo)/4,(2+r2hi)/4)    # cos(pi/8)
for l,r,tlo,thi,upper in [(4,F(7,18),r2lo/2,r2hi/2,F(3,2)),
                           (8,F(49,100),alo,ahi,F(5,2))]:
    assert 1+r*r-2*r*chi>(ahi+r*thi)**2
    assert r*thi<alo and r*(1-tlo)<alo and ahi+r*(1-tlo)<1
    lower=14*alo+2*(l-1)*r*tlo+2*r
    assert lower>2*F(355,113)+upper
    print(9+l, (lower*10**6).__floor__(), "millionths")
