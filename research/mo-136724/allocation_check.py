"""Exact interval checks for the regular polygon allocation examples.

All interval endpoints are integers in units of 10^-32. No numerical library is
required. The final printed decimal approximations are for readability only.
"""

from dataclasses import dataclass
from math import isqrt


SCALE = 10**32


def ceildiv(a, b):
    return -((-a) // b)


@dataclass(frozen=True)
class Interval:
    lo: int
    hi: int

    def __post_init__(self):
        assert self.lo <= self.hi

    def __add__(self, value):
        other = lift(value)
        return Interval(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, value):
        return self + (-lift(value))

    def __rsub__(self, value):
        return lift(value) + (-self)

    def __mul__(self, value):
        other = lift(value)
        p = [a*b for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(p)//SCALE, ceildiv(max(p), SCALE))

    __rmul__ = __mul__

    def reciprocal(self):
        assert self.lo > 0
        return Interval(SCALE**2 // self.hi, ceildiv(SCALE**2, self.lo))

    def __truediv__(self, value):
        return self * lift(value).reciprocal()

    def __pow__(self, n):
        assert n >= 0
        value = lift(1)
        for _ in range(n):
            value = value * self
        return value

    def sqrt(self):
        assert self.lo >= 0
        lo = isqrt(self.lo * SCALE)
        hi = isqrt(self.hi * SCALE)
        return Interval(lo, hi + (hi*hi != self.hi*SCALE))


def lift(value):
    if isinstance(value, Interval):
        return value
    assert isinstance(value, int)
    return Interval(value*SCALE, value*SCALE)


def rational(a, b):
    return Interval(a*SCALE//b, ceildiv(a*SCALE, b))


def atan_reciprocal(q):
    """Alternating series for arctan(1/q)."""
    total = lift(0)
    for j in range(52):
        term = rational((-1)**j, (2*j+1)*q**(2*j+1))
        total += term
    following = rational(1, 105*q**105)
    return Interval(total.lo, total.hi + following.hi)


PI = 16*atan_reciprocal(5) - 4*atan_reciprocal(239)
SQRT3 = lift(3).sqrt()


def sin_cos_small(x):
    """Taylor polynomials with an absolute remainder; 0 <= x <= 1.6."""
    assert 0 <= x.lo and x.hi <= 16*SCALE//10
    sine, cosine = lift(0), lift(0)
    term = lift(1)
    for k in range(43):
        if k % 2:
            sine += (-1)**((k-1)//2)*term
        else:
            cosine += (-1)**(k//2)*term
        term = term*x/(k+1)
    return (Interval(sine.lo-term.hi, sine.hi+term.hi),
            Interval(cosine.lo-term.hi, cosine.hi+term.hi))


def cos_angle(q):
    return sin_cos_small(PI/q)[1]


COS7 = cos_angle(7)
T7 = COS7**2
T6 = rational(3, 4)


def angle_multiple(c, s, n):
    cn, sn = lift(1), lift(0)
    for _ in range(n):
        cn, sn = cn*c-sn*s, sn*c+cn*s
    return cn, sn


def difference(t):
    """Numerator of f7'^2-f6'^2 and its derivative in phi, t=tan(phi/2)."""
    den = 1+t*t
    c, s = (1-t*t)/den, 2*t/den
    c1, s1 = angle_multiple(c, s, 6)
    c7, s7 = angle_multiple(c, s, 7)
    c2, s2 = (-c7+SQRT3*s7)/2, (SQRT3*c7+s7)/2
    w, v = c1*c1, c2*c2
    dw, dv = -12*c1*s1, 14*c2*s2
    l, r = (1-w)*v*(T6-v), (1-v)*w*(T7-w)
    dl = -dw*v*(T6-v) + (1-w)*dv*(T6-2*v)
    dr = -dv*w*(T7-w) + (1-v)*dw*(T7-2*w)
    return T7*l-T6*r, T7*dl-T6*dr


def certify_sign(x, component, sign, depth=0):
    value = difference(x)[component]*sign
    if value.lo > 0:
        return 1
    assert depth < 45, (x, component, sign)
    mid = (x.lo+x.hi)//2
    return (certify_sign(Interval(x.lo, mid), component, sign, depth+1)
            + certify_sign(Interval(mid, x.hi), component, sign, depth+1))


def exp_half_per_side(m, angle):
    ratio = cos_angle(m)/sin_cos_small(angle)[1]
    return ratio+(ratio**2-1).sqrt()


def mixed():
    # p1=(a1+2pi)/14=6phi, p2=(a2+2pi)/12=2pi/3-7phi.
    # Include the exact lower endpoint, where both derivative denominators vanish.
    grid = [37000, 37400, 37500, 81700, 81720, 111400, 111550, 113000]
    grid = [rational(v, 10**6).lo for v in grid]
    regions = [Interval(a,b) for a,b in zip(grid,grid[1:])]
    # On alternate regions certify D itself, then its monotonicity on each root box.
    signs = [1,-1,-1,1,1,-1,-1]
    checks = sum(certify_sign(x, i%2, signs[i]) for i,x in enumerate(regions))
    for i in [1,3,5]:
        for end, sign in [(grid[i], -signs[i]), (grid[i+1], signs[i])]:
            assert (difference(Interval(end,end))[0]*sign).lo > 0
    for denominator, lower, upper in [(84, grid[1], grid[2]), (28, grid[6], grid[7])]:
        s, c = sin_cos_small(PI/denominator)
        tangent = s/c
        assert lower < tangent.lo <= tangent.hi < upper
    # At t=tan(pi/84) both w=t7 and v=0, so that first root is the endpoint.
    # The upper endpoint is the singleton heptagon. An equal split beats it.
    split = exp_half_per_side(7, 2*PI/7)**7 * exp_half_per_side(6, PI/3)**6
    single = exp_half_per_side(7, 3*PI/7)**7
    assert split.hi < single.lo
    print("Unique mixed minimum: 0.081700 < tan(phi/2) < 0.081720.")
    print("Certified derivative and sign boxes:", checks)


def cosh_multiple(x, k):
    previous, current = lift(1), x
    for _ in range(1, k):
        previous, current = current, 2*x*current-previous
    return current


def score(m,k):
    # cosh(k*f_m(4pi/k)/(2m))
    assert k*(m-2)>4
    angle = (k+2)*PI/(k*m)
    return cosh_multiple(cos_angle(m)/sin_cos_small(angle)[1], k)


def homogeneous():
    # Strictly unimodal k-costs: adjacent strict comparisons suffice.
    for m, k in [(3,7),(4,4),(5,3),(6,2),(7,2),(9,1),(10,1),(12,1)]:
        neighbors = [j for j in (k-1,k+1) if j>=1 and j*(m-2)>4]
        assert all(score(m,k).hi < score(m,j).lo for j in neighbors)
        print(f"Genus two, {m} sides: unique unrestricted optimum k={k}.")
    # The equality k=1,2 at m=8 is exact by the double-angle identity in the paper.
    assert score(8,2).hi < score(8,3).lo


if __name__ == "__main__":
    homogeneous()
    mixed()
