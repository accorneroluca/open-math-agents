"""Exact affine and squared-distance tests on connected quartic plane candidates."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sys


def graph(line):
    order, bits = line.split()
    n = int(order)
    edges = [e for e, b in zip(combinations(range(n), 2), bits, strict=True) if b == "1"]
    adj = [{v for e in edges if i in e for v in e if v != i} for i in range(n)]
    assert all(len(s) == 4 for s in adj)
    return n, edges, adj


def eliminate(rows, n):
    """Solve the integer-coefficient affine equations, returning expressions in free variables."""
    pivots = {}
    for row in rows:
        r = list(map(F, row))
        for i in sorted(pivots):
            if r[i]:
                a = r[i]
                r = [x - a*y for x,y in zip(r, pivots[i])]
        p = next((i for i in range(n) if r[i]), None)
        if p is None:
            if r[-1]:
                return None
            continue
        a = r[p]
        pivots[p] = [x / a for x in r]
    free = [i for i in range(n) if i not in pivots]
    expr = [[F(int(j == i)) for j in free]+[F(0)] for i in range(n)]
    for i, row in sorted(pivots.items(), reverse=True):
        x = [F(0)]*len(free)+[row[-1]]
        for j in range(i+1, n):
            if row[j]:
                x = [a-row[j]*b for a,b in zip(x,expr[j])]
        expr[i] = x
    return expr


def subtract(x, y):
    return [a-b for a,b in zip(x,y)]


def square(v):
    return [v[i]*v[j]*(1 if i == j else 2) for j in range(len(v)) for i in range(j+1)]


def solve(g):
    n, edges, adj = g
    equations = [[1]+[0]*n]
    for a,c in combinations(range(n),2):
        common = adj[a] & adj[c]
        if len(common)>2:
            return "three common neighbors"
        if len(common)==2:
            b,d = common
            row = [0]*(n+1)
            row[a] = row[c] = 1
            row[b] = row[d] = -1
            equations.append(row)
    coords = [c[:-1] for c in eliminate(equations,n)]
    for a,b in combinations(coords,2):
        if a==b:
            return "rhombus collision"
    for a,b,c in combinations(coords,3):
        u,v=subtract(a,b),subtract(a,c)
        i=next(i for i in range(len(u)) if u[i])
        if all(x*v[i]==y*u[i] for x,y in zip(u,v)):
            return "rhombus collinearity"
    forms=[square(subtract(coords[a],coords[b]))+[1] for a,b in edges]
    gram=eliminate(forms,len(forms[0])-1)
    if gram is None:
        return "inconsistent edge norms"
    return "remaining"


if __name__ == "__main__":
    path = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name("dataset.txt")
    lines=path.read_text().splitlines()
    assert len(lines)==len(set(lines))==265
    stats=Counter()
    for i,line in enumerate(lines,1):
        result=solve(graph(line))
        stats[result]+=1
        if result=="remaining":
            raise ValueError(f"unexcluded graph {i}")
    print(stats)
    assert stats == {"three common neighbors":232, "rhombus collision":31,
                     "rhombus collinearity":1, "inconsistent edge norms":1}
