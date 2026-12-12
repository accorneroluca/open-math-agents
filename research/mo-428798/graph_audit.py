"""Verify the quartic catalogue, extremal graph codes and point-set exclusions."""

from collections import Counter
from functools import cache
from itertools import combinations
from math import comb, factorial, gcd
from pathlib import Path
import sys


def load_graph(n, edges):
    a = [set() for _ in range(n)]
    for i, j in edges:
        a[i].add(j)
        a[j].add(i)
    return a


def canonical(a):
    """Canonical code and automorphism count by equitable refinement/individualization."""
    n = len(a)

    def label(cells):
        while True:
            fields = []
            for cell in cells:
                bins = {}
                for i in cell:
                    sig = tuple(len(a[i].intersection(C)) for C in cells)
                    bins.setdefault(sig, []).append(i)
                fields.extend(bins[s] for s in sorted(bins))
            if len(fields) == len(cells):
                break
            cells = fields
        if len(cells) == n:
            vertices = [C[0] for C in cells]
            return bytes(v in a[w] for v, w in combinations(vertices, 2)), 1
        j = next(j for j, C in enumerate(cells) if len(C) > 1)
        C = cells[j]
        best, count = None, 0
        for i in C:
            tail = [v for v in C if v != i]
            code, num = label(cells[:j] + [[i], tail] + cells[j+1:])
            if best is None or code < best:
                best, count = code, num
            elif code == best:
                count += num
        return best, count
    return label([list(range(n))])


@cache
def labelled(degrees):
    if not degrees:
        return 1
    d, *tail = degrees
    if d < 0 or d > len(tail) or min(degrees) < 0 or sum(degrees) % 2:
        return 0
    total = 0
    for subset in combinations(range(len(tail)), d):
        if all(tail[j] for j in subset):
            reduced = tail.copy()
            for j in subset:
                reduced[j] -= 1
            total += labelled(tuple(sorted(reduced, reverse=True)))
    return total


def graph6(code):
    n = ord(code[0]) - 63
    bits = ''.join(format(ord(c)-63, '06b') for c in code[1:])
    edges = [(i,j) for j in range(n) for i in range(j)]
    return load_graph(n, [edge for edge,b in zip(edges,bits) if b == '1'])


def extend(basis, vector):
    """Fraction-free row reduction. The last coordinate may be an affine constant."""
    r = list(vector)
    for j in sorted(basis):
        if r[j]:
            p = basis[j]
            a, b = p[j], r[j]
            r = [a*v-b*w for v,w in zip(r,p)]
            factor = gcd(*r)
            if factor > 1:
                r = [z//factor for z in r]
    i = next((i for i, v in enumerate(r) if v), None)
    if i is not None:
        basis[i] = r
    return i


def obstruction(a):
    n = len(a)
    rels = []
    for p,q in combinations(range(n),2):
        common = list(a[p] & a[q])
        if len(common) >= 3:
            return 'circles'
        if len(common) == 2:
            rels.append([int(i in (p,q))-int(i in common) for i in range(n)])
    base = {}
    for row in rels:
        extend(base,row)
    def diff(p,q):
        return [int(i==p)-int(i==q) for i in range(n)]
    for p,q in combinations(range(n),2):
        if extend(base.copy(),diff(p,q)) is None:
            return 'coincidence'
    for p,q,r in combinations(range(n),3):
        augmented = base.copy()
        extend(augmented,diff(p,q))
        if extend(augmented,diff(p,r)) is None:
            return 'line'
    # Work in the Gram variables of the original eleven vertices, independent
    # of coordinate expressions. Every vector relation can be dotted with each p_i.
    gram_indices = {(i,j): k for k,(i,j) in enumerate(
        (i,j) for i in range(n) for j in range(i,n))}
    def index(i,j):
        return gram_indices[tuple(sorted((i,j)))]
    def fresh():
        return [0]*(len(gram_indices)+1)
    system = {}
    for i in range(n):
        for relation in rels:
            row = fresh()
            for j, c in enumerate(relation):
                row[index(i,j)] += c
            extend(system,row)
    for i,j in combinations(range(n),2):
        if j in a[i]:
            row = fresh()
            row[index(i,i)] = row[index(j,j)] = 1
            row[index(i,j)], row[-1] = -2, 1
            extend(system,row)
    if len(gram_indices) in system:
        return 'gram'
    raise AssertionError('no obstruction')


def audit():
    dataset = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('dataset.txt')
    codes, stats, mass = set(), Counter(), 0
    for line in dataset.read_text().splitlines():
        ntext,bits = line.split()
        n = int(ntext)
        assert n == 11 and len(bits) == 55 and set(bits) == {'0','1'}
        a = load_graph(n, [e for e,b in zip(combinations(range(n),2),bits) if b=='1'])
        assert {len(s) for s in a} == {4}
        seen = {0}
        for _ in range(n):
            seen |= set().union(*(a[i] for i in seen))
        assert len(seen)==n
        code, autos = canonical(a)
        assert code not in codes and factorial(n) % autos == 0
        codes.add(code)
        mass += factorial(n)//autos
        stats[obstruction(a)] += 1
    total = labelled((4,)*11)
    disconnected = comb(11,5)*labelled((4,)*5)*labelled((4,)*6)
    assert mass == total-disconnected
    print('isomorphism classes',len(codes),'labelled total',total,
          'disconnected',disconnected,'orbit sum',mass,'obstructions',stats)
    for c in ('H{dQXgj','IISpZATaw','J`GWDeNYak_','J`GhcpJdQL_'):
        a = graph6(c)
        print(c, sorted(map(len,a)))
        if len(a)==9:
            prod = load_graph(9, [(i,j) for i,j in combinations(range(9),2)
                                   if i//3==j//3 or i%3==j%3])
            assert canonical(a)[0]==canonical(prod)[0]


if __name__ == '__main__':
    audit()
