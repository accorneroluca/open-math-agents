"""Independent direct search. Axis edges are determined by the closing equations."""
from functools import cmp_to_key
from math import gcd, isqrt
import sys


def determinant(u, v):
    return u[0]*v[1] - u[1]*v[0]


def direct(n):
    r = isqrt(n)
    slopes = []
    for x in range(-r, r+1):
        for y in range(1, r+1):
            if x == 0 or gcd(x, y) != 1 or x*x+y*y > n:
                continue
            slopes.append((x, y, isqrt(n//(x*x+y*y))))
    # Slopes with y>0; x-axis first, including its negative orientation in
    # the second half of the full angle order.
    slopes.sort(key=cmp_to_key(lambda u, v: -determinant(u, v)))
    selected = [0]*len(slopes)
    best = 0
    closed = 0

    def visit(i, sx, sy):
        nonlocal best, closed
        if i < len(slopes):
            x, y, m = slopes[i]
            for k in range(-m, m+1):
                selected[i] = k
                visit(i+1, sx+k*x, sy+k*y)
            return
        if abs(sx) > r or abs(sy) > r:
            return
        closed += 1
        vectors = [((1, 0), -sx), ((0, 1), -sy)]
        vectors.extend(((x, y), k) for (x,y,_),k in zip(slopes, selected) if k)
        vectors.sort(key=cmp_to_key(lambda a,b: -determinant(a[0], b[0])))
        x = y = twice = 0
        for positive in (True, False):
            for (dx,dy), k in vectors:
                if (k > 0) != positive or not k:
                    continue
                dx,dy = k*dx,k*dy
                twice += x*dy-y*dx
                x += dx
                y += dy
        assert x == y == 0
        best = max(best, twice)

    visit(0,0,0)
    return n, best, closed


if __name__ == '__main__':
    for arg in sys.argv[1:]:
        print(*direct(int(arg)), flush=True)
