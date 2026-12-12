"""Exact rational bounds for the parity transitions of the segment log kernel."""
from fractions import Fraction as Q
from math import ceil, floor
from sys import argv


def moment(n):
    return Q(0) if n % 2 else Q(1, 1 - n*n)


def solve(parity, n, z, sign, rhs):
    indices = list(range(1 if parity else 2, n+1, 2))
    a = [[sign*(moment(abs(i-j))+moment(i+j))/2
          + (z*i/2 if i == j else 0) for j in indices] for i in indices]
    b = rhs[:]
    # Positive pivots give a rational positive-definiteness certificate.
    for k in range(len(a)):
        if a[k][k] <= 0:
            return None
        for i in range(k+1,len(a)):
            ratio = a[i][k]/a[k][k]
            for j in range(k+1,len(a)):
                a[i][j] -= ratio*a[k][j]
            b[i] -= ratio*b[k]
    result = [Q(0)]*len(a)
    for i in reversed(range(len(a))):
        result[i] = (b[i]-sum(a[i][j]*result[j] for j in range(i+1,len(a))))/a[i][i]
    return result


def finite_threshold(n,z,sign):
    moments = [moment(i) for i in range(2,n+1,2)]
    coeff = solve(False,n,z,sign,moments)
    assert coeff is not None
    correction = sum(u*v for u,v in zip(moments,coeff))
    return z/(1-sign*correction)


def exp_bounds(t):
    if t<0:
        lo,hi = exp_bounds(-t)
        return 1/hi,1/lo
    assert t < 2
    total = term = Q(1)
    for j in range(1,25):
        term *= t/j
        total += term
    return total, total+(term*t/25)/(1-t/26)


def show(name,lo,hi):
    print(name, floor(10000*lo), ceil(10000*hi), 'in ten-thousandths')


n = int(argv[1]) if len(argv)>1 else 32
assert n >= 32 and n%2 == 0
error = Q(355, 226*(n+1))  # pi < 355/113
lo,hi = Q(2,3),Q(2)
for _ in range(13):
    mid = (lo+hi)/2
    if solve(True,n,mid,-1,[Q(0)]*(n//2)) is None:
        lo = mid
    else:
        hi = mid
hi += error
minus = (finite_threshold(n,lo-error,-1),finite_threshold(n,hi,-1))
plus = (finite_threshold(n,lo,1),finite_threshold(n,hi+error,1))
show('b',lo,hi)
show('F_minus',*minus)
show('F_plus',*plus)
# Round outwards before exponentiation to keep the arithmetic compact.
xl = (Q(floor(100000*minus[0]),100000), Q(ceil(100000*minus[1]),100000))
xr = (Q(floor(100000*plus[0]),100000), Q(ceil(100000*plus[1]),100000))
show('left transition',4*exp_bounds(-xl[1])[0],4*exp_bounds(-xl[0])[1])
show('right transition',4*exp_bounds(xr[0])[0],4*exp_bounds(xr[1])[1])
