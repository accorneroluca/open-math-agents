# Exact enumeration of the Leech deep-hole corrections

This certificate reproduces all 23 rows of the [Leech results table](Leech.md) with Python 3.9 or later and its standard library. Save the Python block below as `leech_certificate.py`. Download [Shimada's GAP-format data](https://home.hiroshima-u.ac.jp/ichiro-shimada/preprints/LeechHoles/newcompdataLeechHoles.txt) as `LeechHoles.txt`. Its SHA-256 is `92062a8375cb2fdc31c50af1207ac0b6fd58d434e3cb3f1ebf2efc9281a8dcfa`. The file is parsed as text. [Data description](https://www.math.sci.hiroshima-u.ac.jp/shimada/preprints/LeechHoles/LeechHolesnewcompdata.pdf)

```sh
python leech_certificate.py LeechHoles.txt
```

The columns printed are record number, type, denominator $h$, dimension of the quotient $H$, nearest-site count, total enumerated sites and diameter. The expected values appear in the [23-row table](Leech.md). For example, the first row is `1 D24 46 2 25 29 2/23`. The final row has 48 nearest sites, 101296 enumerated sites and diameter 2. Completion verifies all nearest-site sets against Shimada's records, verifies the search bound for each of the 23 records and checks uniqueness of the maximum.

## Why the enumeration suffices

In the recorded basis, write $G$ for the Gram matrix and $c=p/h$ for the center, with $p$ integral. The lattice is even and $G$ integral, so a site's excess $b^tGb-2c^tGb$ is a nonnegative multiple of $2/h$. The program searches all sites of excess at most $4/h$. Let $T$ be the integral lower-triangular factor of $8G=TT^t$, verified entry by entry. In row coordinates the search condition is

$$
\|(hb-p)T\|^2\le16h^2+32h.
$$

A descending recursion over basis coordinates enumerates every solution. Once $b_i$ are fixed for $i>j$, the $j$th component is $hT_{jj}b_j-c_j$ for a known integer $c_j$. If the remaining square budget is $L$, its absolute value is at most $\lfloor\sqrt L\rfloor$. Integer ceiling and floor give an exact interval of choices, and the next step subtracts that component's square. The recorded nearest points always include $0$, so no preliminary lattice translation is necessary.

Binary elimination on the nearest-site vectors computes their span $W$ in $\Lambda/2\Lambda$ and a projection onto $H=(\Lambda/2\Lambda)/W$. The program retains the least single-site weight in each quotient class. In characteristic two, using the same class twice can be removed at no larger cost. The subset-sum recurrence takes a minimum with and without each class, hence computes the unrestricted minimum among the enumerated sites. The largest resulting distance is checked to be at most $4/h$ in every row. An omitted single site already costs strictly more than that bound, so it cannot lower any answer. All weights and comparisons use integers with common denominator $8h^2$; the final display reduces rational numbers.

```python
"""Reproduce the 23 binary-syndrome diameters using Shimada's Leech hole data."""
from ast import literal_eval
from fractions import Fraction
from hashlib import sha256
from math import isqrt, lcm
from pathlib import Path
import re
import sys

raw = Path(sys.argv[1]).read_bytes()
assert sha256(raw).hexdigest() == "92062a8375cb2fdc31c50af1207ac0b6fd58d434e3cb3f1ebf2efc9281a8dcfa"
data = raw.decode("ascii")
dimension = 24
gram = literal_eval(re.search(r"GramLeech:=([\s\S]*?);", data)[1])
# T is an integral lower-triangular Cholesky factor of 8 * gram.
T = [[0] * dimension for _ in range(dimension)]
for i in range(dimension):
    for j in range(i + 1):
        residual = 8 * gram[i][j] - sum(a*b for a,b in zip(T[i], T[j]))
        T[i][j] = isqrt(residual) if i == j else residual // T[j][j]
        assert sum(a*b for a,b in zip(T[i], T[j])) == 8 * gram[i][j]
    assert T[i][i] > 0

def quotient(vertices):
    """Return rank and the images of the coordinate vectors in the binary quotient."""
    pivots = [0] * dimension
    def reduce_mask(mask):
        for i in reversed(range(dimension)):
            if mask & (1 << i):
                mask ^= pivots[i]
        return mask
    for v in vertices:
        mask = reduce_mask(sum((x % 2) << i for i,x in enumerate(v)))
        if mask:
            pivots[mask.bit_length() - 1] = mask
    free = [i for i in range(dimension) if not pivots[i]]
    def project(mask):
        r = reduce_mask(mask)
        return sum(((r >> i) & 1) << j for j,i in enumerate(free))
    return len(free), [project(1 << i) for i in range(dimension)]

def compute(record):
    nr = int(re.search(r"number:=(\d+)", record)[1])
    kinds = literal_eval(re.search(r"type:=(\[[^\]]*\])", record)[1])
    vertices = literal_eval(re.search(r"vertices:=(\[[\s\S]*?\]\s*\])", record)[1])
    center = [Fraction(x.strip()) for x in re.search(r"center:=\[([^\]]+)\]", record)[1].split(",")]
    assert [0] * dimension in vertices
    h = lcm(*(x.denominator for x in center))
    p = [int(x*h) for x in center]
    ct = [sum(p[i]*T[i][j] for i in range(dimension)) for j in range(dimension)]
    assert sum(x*x for x in ct) == 16*h*h
    rank, units = quotient(vertices)
    size = 1 << rank
    # Enumerate exactly through squared distance 2 + 4/h, in integral units.
    budget = 16*h*h + 32*h
    cap = 32*h
    single = [cap + 1] * size
    b = [0] * dimension
    near = set()
    sites = 0
    def visit(j, left, residue):
        nonlocal sites
        if j < 0:
            sites += 1
            penalty = cap - left
            assert penalty >= 0 and penalty % (16*h) == 0
            if penalty == 0:
                near.add(tuple(b))
            single[residue] = min(single[residue], penalty)
            return
        c = ct[j] - h * sum(b[i]*T[i][j] for i in range(j+1, dimension))
        radius = isqrt(left)
        step = h*T[j][j]
        lo = -((radius-c)//step)
        hi = (c+radius)//step
        for x in range(lo, hi+1):
            b[j] = x
            visit(j-1, left - (x*step-c)**2, residue ^ (units[j] if x % 2 else 0))
    visit(dimension-1, budget, 0)
    assert near == set(map(tuple, vertices))
    dist = [0] + [cap + 1] * (size-1)
    for s, weight in enumerate(single):
        if s and weight <= cap:
            # Within each pair, the two updates cannot improve the starting
            # value by using s twice, since its weight is nonnegative.
            for x in range(size):
                dist[x ^ s] = min(dist[x ^ s], dist[x] + weight)
    assert max(dist) <= cap
    diam = Fraction(max(dist), 8*h*h)
    print(nr, "+".join(kinds), h, rank, len(near), sites, diam, flush=True)
    return kinds, diam

records = [r for r in re.split(r"\brec\(", data) if 'depth:="deep"' in r]
assert len(records) == 23
answers = [compute(r) for r in records]
assert max(d for _,d in answers) == 2
assert [k for k,d in answers if d == 2] == [["A1"] * 24]
```
