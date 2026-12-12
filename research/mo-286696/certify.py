"""Exact rational certificate for a three-dimensional mixed Lyapunov optimizer."""

from fractions import Fraction as Q
from math import comb, lcm
from itertools import product


A = ((-1, 5, 8), (-36, -1, 0), (0, 0, -2))
PAIRS = ((0, 0), (1, 1), (2, 2), (0, 1), (0, 2), (1, 2))
INDEX = {p: k for k, (i, j) in enumerate(PAIRS) for p in ((i, j), (j, i))}
WEIGHT = (1, 1, 1, 2, 2, 2)
BOUND = Q(19, 30)


def operator():
    """Return the symmetric matrix representing tr(P_X X) in upper-triangle coordinates."""
    m = [[Q(0)] * 12 for _ in PAIRS]
    for k, (i, j) in enumerate(PAIRS):
        m[k][k + 6] = 1
        for h in range(3):
            m[k][INDEX[h, j]] -= A[i][h]
            m[k][INDEX[i, h]] -= A[j][h]
    for i in range(6):
        p = next(j for j in range(i, 6) if m[j][i])
        m[i], m[p] = m[p], m[i]
        m[i] = [x / m[i][i] for x in m[i]]
        for j in range(6):
            if j != i:
                ratio = m[j][i]
                m[j] = [x - ratio * y for x, y in zip(m[j], m[i])]
    return [[(WEIGHT[i] * m[i][j + 6] + WEIGHT[j] * m[j][i + 6]) / 2
             for j in range(6)] for i in range(6)]


def projector(v):
    return [Q(v[i] * v[j], sum(x * x for x in v)) for i, j in PAIRS]


def quartic(h):
    """Return coefficients of BOUND*(x.x)^2 - F(xx^T)."""
    poly = {}
    for i, (a, b) in enumerate(PAIRS):
        for j, (c, d) in enumerate(PAIRS):
            exp = tuple((a, b, c, d).count(m) for m in range(3))
            poly[exp] = poly.get(exp, 0) - h[i][j] + (BOUND if i < 3 and j < 3 else 0)
    return poly


def chart(poly, fixed):
    """Change coordinates to (1,2u-1,2v-1), then convert to bidegree-(4,4) Bernstein."""
    i, j = (m for m in range(3) if m != fixed)
    powers = [[Q(0)] * 5 for _ in range(5)]
    for exp, val in poly.items():
        a, b = exp[i], exp[j]
        for p, q in product(range(a + 1), range(b + 1)):
            powers[p][q] += val * comb(a, p) * comb(b, q) * 2**(p + q) * (-1)**(a+b-p-q)
    bern = [[sum(powers[p][q] * Q(comb(a,p), comb(4,p)) * Q(comb(b,q), comb(4,q))
                 for p in range(a+1) for q in range(b+1))
             for b in range(5)] for a in range(5)]
    denominator = lcm(*(entry.denominator for row in bern for entry in row))
    return [[int(x * denominator) for x in row] for row in bern]


def halves(bern):
    """Bisect in the first coordinate, transposing both children for the next step."""
    left = [[0] * 5 for _ in range(5)]
    right = [[0] * 5 for _ in range(5)]
    for i, j in product(range(5), repeat=2):
        left[j][i] = 2**(4-i) * sum(comb(i,p)*bern[p][j] for p in range(i+1))
        right[j][i] = 2**i * sum(comb(4-i,p)*bern[i+p][j] for p in range(5-i))
    return left, right


def certify(bern, depth=0):
    if all(x > 0 for row in bern for x in row):
        return 1, depth
    assert depth < 40, "unresolved Bernstein box"
    children = [certify(child, depth + 1) for child in halves(bern)]
    return sum(c[0] for c in children), max(c[1] for c in children)


if __name__ == "__main__":
    h = operator()
    x = [Q(t,12) for t in (4,7,1,-1,1,2)]
    witness = sum(x[i]*h[i][j]*x[j] for i, j in product(range(6), repeat=2))
    print("mixed value", witness, float(witness))
    assert witness > BOUND
    poly = quartic(h)
    for fixed in range(3):
        print("chart", fixed, "leaves and maximum depth", certify(chart(poly, fixed)))
