"""Sum BEST counts over isomorphism classes of nonterminal digraphs."""

from itertools import permutations, product
from math import comb, factorial, prod


def determinant(matrix):
    a = [row.copy() for row in matrix]
    sign = previous = 1
    for j in range(len(a) - 1):
        if not a[j][j]:
            pivot = next((i for i in range(j+1, len(a)) if a[i][j]), None)
            if pivot is None:
                return 0
            a[j], a[pivot] = a[pivot], a[j]
            sign *= -1
        for i in range(j+1, len(a)):
            for h in range(j+1, len(a)):
                a[i][h] = (a[j][j]*a[i][h] - a[i][j]*a[j][h]) // previous
        previous = a[j][j]
    return sign * a[-1][-1] if a else 1


def graph_orbits(n):
    arcs = [(u, v) for u in range(n) for v in range(n) if u != v]
    indices = {e:i for i,e in enumerate(arcs)}
    tables = []
    for perm in permutations(range(n)):
        images = [1 << indices[perm[u], perm[v]] for u,v in arcs]
        chunks = []
        for off in range(0, len(arcs), 8):
            part = [0]
            for image in images[off:off+8]:
                part += [x | image for x in part]
            chunks.append(part)
        tables.append(chunks)
    seen = bytearray(1 << len(arcs))
    for mask in range(len(seen)):
        if seen[mask]:
            continue
        orbit = {sum(table[j][(mask >> (8*j)) & 255] for j in range(len(table)))
                 for table in tables}
        for x in orbit:
            seen[x] = 1
        adj = [[0] * n for _ in range(n)]
        for b,(u,v) in enumerate(arcs):
            adj[u][v] = (mask >> b) & 1
        yield adj, len(orbit)


def completions(adj):
    """Assign the edges incident with t; each loop is summed analytically."""
    m = len(adj)
    out = list(map(sum, adj))
    drift = [out[i] - sum(adj[j][i] for j in range(m)) for i in range(m)]
    total = 0
    for start in range(m+1):
        need = [(i == start) - drift[i] for i in range(m)]
        if any(abs(x) > 1 for x in need):
            continue
        choices = [[(1,1),(0,0)] if x == 0 else [(int(x>0),int(x<0))] for x in need]
        for edges in product(*choices):
            degrees = [out[i]+edges[i][0] for i in range(m)]
            if 0 in degrees:
                continue
            root_degree = sum(x[1] for x in edges)
            matrix = [[degrees[i] if i == j else -adj[i][j] for j in range(m)] for i in range(m)]
            trees = determinant(matrix)
            ways = prod((d+1)*factorial(d-1) for d in degrees)
            total += trees * ways * (root_degree+2) * factorial(root_degree)
    return total


def main():
    by_support = []
    for n in range(1, 7):
        fixed_terminal = sum(mult*completions(a) for a,mult in graph_orbits(n-1))
        by_support.append(n*fixed_terminal)
        all_words = 1 + sum(comb(n,k)*v for k,v in enumerate(by_support,1))
        print(n, fixed_terminal, all_words, flush=True)


if __name__ == "__main__":
    main()
