"""Rooted unordered LCA output shapes when the generating positions are forgotten."""
from decimal import Decimal as D, localcontext
from math import comb
from itertools import combinations


def product_insert(poly, size, count):
    """Multiply by (1-z^size)^(-count), truncated to the current degree."""
    earlier = poly.copy()
    for copies in range(1, (len(poly) - 1) // size + 1):
        coeff = comb(count + copies - 1, copies)
        offset = size * copies
        for i in range(len(poly) - offset):
            poly[i + offset] += coeff * earlier[i]


def coefficients(n):
    b = [0] * (n + 1)
    o = [0] * (n + 1)
    mb = [1] + [0] * n
    mo = mb.copy()
    a = [0] * (n + 1)
    for k in range(1, n + 1):
        b[k] = (k == 1) + b[k - 1] + mb[k]
        o[k] = mo[k - 1]
        a[k] = a[k - 1] + b[k] - o[k - 1]
        product_insert(mb, k, b[k])
        product_insert(mo, k, o[k])
    return b, o, a


def brute(kmax):
    """Independently build every unordered rooted shape up to the vertex bound."""
    trees_by_size = {1: [()]}
    results = [0] * (kmax + 1)
    def forests(n, smallest, start=()):
        if n == 0:
            yield start
            return
        for size in range(1, n + 1):
            for tree in trees_by_size.get(size, []):
                key = (size, tree)
                if key >= smallest:
                    yield from forests(n-size, key, start+(tree,))
    def compulsory(t):
        return int(len(t) <= 1) + sum(map(compulsory, t))
    def closure_sizes(t):
        parents = []
        def visit(node, parent):
            here = len(parents)
            parents.append(parent)
            for child in node:
                visit(child, here)
        visit(t, 0)
        vertices = range(len(parents))
        anc = []
        for i in vertices:
            path = {i}
            while i:
                i = parents[i]
                path.add(i)
            anc.append(path)
        lca = [[max(anc[i] & anc[j]) for j in vertices] for i in vertices]
        feasible = set()
        for k in range(1, min(5,len(parents))+1):
            for original in combinations(vertices,k):
                generated = set(original)
                while True:
                    old = tuple(generated)
                    generated.update(lca[i][j] for i,j in combinations(old,2))
                    if len(generated) == len(old):
                        break
                if len(generated) == len(parents):
                    feasible.add(k)
                    break
        return feasible
    for n in range(1, 2 * kmax):
        if n > 1:
            trees_by_size[n] = list(forests(n - 1, (0, ())))
        for t in trees_by_size[n]:
            essential = compulsory(t)
            if n <= 9:
                assert closure_sizes(t) == set(range(essential,min(5,n)+1))
            for k in range(essential, min(n, kmax) + 1):
                results[k] += 1
    return results


def approximations(b):
    with localcontext() as ctx:
        ctx.prec = 45
        def remainder(x):
            r = D(0)
            dr = D(0)
            for j in range(2, 45):
                y = x ** j
                p = D(0)
                dp = D(0)
                for coefficient in reversed(b[1:]):
                    dp = dp * y + p
                    p = p * y + coefficient
                r += y * p / j
                dr += (p + y * dp) * x ** (j-1)
            return r, dr
        lo, hi = D('0.12'), D('0.25')
        for _ in range(110):
            x = (lo + hi) / 2
            r, _ = remainder(x)
            if r + 1/(2-x) > (2-x).ln():
                hi = x
            else:
                lo = x
        x = (lo + hi)/2
        _, dr = remainder(x)
        tau = 1/(2-x)
        lam = (2*x*(dr+(tau+1)/(2-x))).sqrt()
        pi = D('3.1415926535897932384626433832795028841971694')
        return x, 1/x, lam/(2*pi.sqrt()*(1-x))


if __name__ == "__main__":
    b, o, a = coefficients(160)
    assert brute(7) == a[:8]
    print("B", b[1:16])
    print("Otter", o[1:16])
    print("Unmarked exact-k", a[1:16])
    print("radius, growth, leading factor", *approximations(b))
