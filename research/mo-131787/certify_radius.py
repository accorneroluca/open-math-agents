"""Verify the displayed decimal bracket with integer and rational arithmetic."""
from fractions import Fraction as Q
from tree_shapes import coefficients

D = 10**40
N, J = 140, 24
b, _, _ = coefficients(N)


def upward(q):
    return -((-q.numerator) // q.denominator)


def bound_remainder(x):
    low, high = 0, 0
    for j in range(2, J+1):
        y = x**j * D
        ylo, yhi = int(y), upward(y)
        p, q = 0, 0
        for coeff in reversed(b):
            p = coeff*D + p*ylo//D
            q = coeff*D + (q*yhi+D-1)//D
        low += p//j
        high += (q+j-1)//j
    k_tail = J*(16*x*x)**(N+1)/(1-16*x*x)
    j_tail = 16*x**(J+1)/((1-x)*(1-16*x**(J+1)))
    return Q(low,D), Q(high,D)+k_tail+j_tail


def bound_log(y):
    t=(y-1)/(y+1)
    low=2*sum(t**(2*i+1)/(2*i+1) for i in range(35))
    return low, low+2*t**71/(71*(1-t*t))


def delta(x):
    rl,rh=bound_remainder(x)
    ll,lh=bound_log(2-x)
    return rl+1/(2-x)-lh, rh+1/(2-x)-ll


if __name__ == "__main__":
    a,beta=Q("0.2062445503405"),Q("0.2062445503406")
    assert delta(a)[1] < 0 and delta(beta)[0] > 0
    print("0.2062445503405 < rho < 0.2062445503406", flush=True)
