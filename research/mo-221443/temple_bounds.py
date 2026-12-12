"""Certify the three transition constants with rational polynomial trial vectors."""
from fractions import Fraction as Q
from functools import cache
from math import floor, ceil
from sys import argv


@cache
def moment(n):
    return Q(0) if n % 2 else Q(1, 1 - n*n)


@cache
def gram(i, j):
    return (moment(abs(i-j)) + moment(i+j))/2


def inner(left, right):
    return sum(a * sum(b*gram(i,j) for j,b in right.items() if b)
               for i,a in left.items() if a)


def trial(parity, sign, q, degree):
    indices = list(range(parity,degree+1,2))
    f = [float(i == parity) for i in indices]
    matrix = [[float(gram(i,j)) * (2*sign/i if i else float(q))
               for j in indices] for i in indices]
    for _ in range(72):
        v = [sum(a*b for a,b in zip(row,f)) for row in matrix]
        scale = max(map(abs,v))
        f = [a/scale for a in v]
    return {i:round(a*10**10) for i,a in zip(indices,f)}


def estimate(parity, sign, q, degree=24, cutoff=120):
    assert cutoff >= 2*degree+2
    f = trial(parity,sign,q,degree)
    norm = inner(f,f)
    mass = sum(map(abs,f.values()))
    transform = {i: sum(v*gram(i,j) for j,v in f.items())
                 for i in range(parity,cutoff+1,2)}
    op = {i: (Q(2*sign,i) if i else q)*v for i,v in transform.items()}
    ray = sum(a*transform[i] for i,a in op.items())/norm
    ray_error = Q(8*mass**2,cutoff**4)/norm
    low, high = (ray,ray+ray_error) if sign>0 else (ray-ray_error,ray)

    shift = Q(round(ray*10**10),10**10)
    residual = op.copy()
    for j,v in f.items():
        residual[j] -= shift*v
    tiny = Q(16*355*mass**2,113*5*cutoff**5)
    var = 2*(inner(residual,residual)+tiny)/norm
    second = Q(355,678) if parity else (Q(355,904)+Q(7,30) if sign>0 else 0)
    assert low > second
    return low, high+var/(low-second)


def fmt(interval):
    return [floor(interval[0]*10**7), ceil(interval[1]*10**7)]


def suggest(sign, degree=28):
    indices = list(range(0,degree+1,2))
    target = .78300265
    low, high = .3, 1.2
    for _ in range(25):
        middle = (low+high)/2
        f = trial(0,sign,middle,degree)
        # With this normalization the constant coefficient is nonzero.
        eigenvalue = middle*sum(v*float(moment(i)) for i,v in f.items())/f[0]
        if eigenvalue > target:
            high = middle
        else:
            low = middle
    return (low+high)/2


if __name__ == '__main__':
    if len(argv) == 1:
        odd = estimate(1,1,Q(0))
        assert Q('0.7830025') <= odd[0] <= odd[1] <= Q('0.7830028')
        print('b in units of 1e-7', fmt(odd))
        for sign, lower, upper in [(1,'.57273','.57276'),(-1,'.86670','.86672')]:
            assert estimate(0,sign,Q(lower))[1] < odd[0]
            assert estimate(0,sign,Q(upper))[0] > odd[1]
            print('threshold bracket verified',sign,lower,upper)
        from math import factorial
        def exp_pair(t):
            # Positive t<1; bound the remainder of the Taylor series.
            a = sum(t**j/factorial(j) for j in range(25))
            return a, a+t**25/factorial(25)/(1-t/26)
        assert 4/exp_pair(Q('.57276'))[1] > Q('2.25586')
        assert 4/exp_pair(Q('.57273'))[0] < Q('2.25594')
        assert 4*exp_pair(Q('.86670'))[0] > Q('9.51618')
        assert 4*exp_pair(Q('.86672'))[1] < Q('9.51638')
    elif argv[1] == 'suggest':
        for sign in [1,-1]:
            print(sign,suggest(sign))
    else:
        sign = int(argv[1])
        for value in argv[2:]:
            print(value, 'extreme eigenvalue in units of 1e-7', fmt(estimate(0,sign,Q(value))))
