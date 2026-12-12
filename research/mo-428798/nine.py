"""Screen the complete nine-vertex graph census for general-position unit distances."""

from collections import Counter
from itertools import combinations, combinations_with_replacement
from math import factorial, prod
from pathlib import Path
import sys

from graph_audit import canonical, graph6, labelled, load_graph
from quartic import solve


def screen(filename, size):
    results = Counter()
    survivors = []
    seen = 0
    representatives = set()
    orbit_mass = 0
    with Path(filename).open(encoding="ascii") as stream:
        for line in stream:
            code = line.strip()
            if not code or code == ">>graph6<<":
                continue
            seen += 1
            if sum((ord(c) - 63).bit_count() for c in code[1:]) != size:
                continue
            adj = graph6(code)
            if min(map(len, adj)) < size - 14:
                results["deletion uses U(8)=14"] += 1
                continue
            sig, automorphisms = canonical(adj)
            assert sig not in representatives and factorial(9) % automorphisms == 0
            representatives.add(sig)
            orbit_mass += factorial(9)//automorphisms
            edges = [(i,j) for i,j in combinations(range(9),2) if j in adj[i]]
            result = solve((9,edges,adj))
            results[result] += 1
            if result == "remaining":
                survivors.append(code)
    assert seen == 274668
    expected = 0
    for deg in combinations_with_replacement(range(size-14,9),9):
        if sum(deg)==2*size:
            multiplicity = factorial(9)//prod(factorial(k) for k in Counter(deg).values())
            expected += multiplicity*labelled(tuple(reversed(deg)))
    assert orbit_mass == expected
    print(size, results)
    print("labeled candidates", expected, "representatives",len(representatives))
    print("survivors", len(survivors), *survivors[:100])
    if size==17:
        rook_minus_edge=load_graph(9, [(i,j) for i,j in combinations(range(9),2)
            if (i,j)!=(0,1) and (i//3==j//3 or i%3==j%3)])
        assert len(survivors)==1 and canonical(graph6(survivors[0]))[0]==canonical(rook_minus_edge)[0]
    return survivors


if __name__ == "__main__":
    screen(sys.argv[1], int(sys.argv[2]))
