"""Verify an exact positive definite Gram matrix for the pure-state upper bound."""

from fractions import Fraction as Q
from itertools import product
from math import lcm
from certify import BOUND, PAIRS, operator, quartic


RELATIONS = ((0,1,3,3), (0,2,4,4), (1,2,5,5), (0,5,3,4), (1,4,3,5), (2,3,4,5))
PARAMETERS = [Q(-3,64), Q(-3,8), Q(-21,64), Q(15,64), Q(5,32), Q(-3,64)]


def gram(parameters):
    h = operator()
    g = [[(BOUND if i < 3 and j < 3 else 0) - h[i][j] for j in range(6)] for i in range(6)]
    for (i,j,k,l), p in zip(RELATIONS, parameters):
        g[i][j] += p
        g[j][i] += p
        g[k][l] -= p
        g[l][k] -= p
    return g


def principal_minors(g):
    m = [row[:] for row in g]
    determinants = []
    prod = 1
    for i in range(6):
        if m[i][i] == 0:
            return []
        prod *= m[i][i]
        determinants.append(prod)
        for j in range(i+1, 6):
            ratio = m[j][i] / m[i][i]
            for k in range(i+1, 6):
                m[j][k] -= ratio * m[i][k]
    return determinants


if __name__ == "__main__":
    g = gram(PARAMETERS)
    dets = principal_minors(g)
    assert len(dets) == 6 and all(d > 0 for d in dets)
    scale = lcm(*(x.denominator for row in g for x in row))
    integer = [[int(scale*x) for x in row] for row in g]
    print("parameters", PARAMETERS)
    print("scale", scale)
    print("integer Gram")
    for r in integer:
        print(r)
    print("minors", [int(d * scale**(i+1)) for i,d in enumerate(dets)])
    poly = {}
    for i, j in product(range(6), repeat=2):
        e = tuple((PAIRS[i]+PAIRS[j]).count(k) for k in range(3))
        poly[e] = poly.get(e,0) + g[i][j]
    assert poly == quartic(operator())
