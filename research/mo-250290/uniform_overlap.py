"""Decide prefix--suffix overlap for constant-length substitutions.

The return value is (first depth, second depth, suffix start) or None.
The finite search has no depth or word-length cutoff. No dependencies.
"""

from collections import deque
from functools import cache
from itertools import product


def uniform_overlap(rules, a=0, b=1):
    rules = tuple(tuple(row) for row in rules)
    n = len(rules)
    if not (0 <= a < n and 0 <= b < n):
        raise ValueError("the two seed indices must be valid letters")
    q = len(rules[0])
    if any(len(row) != q or any(i < 0 or i >= n for i in row) for row in rules):
        raise ValueError("all rows must have the same length and contain valid letters")
    if q == 0:
        return (0, 0, 0) if a == b else None
    if q == 1:
        def orbit(c):
            depths = {}
            while c not in depths:
                depths[c] = len(depths)
                c = rules[c][0]
            return depths
        left, right = orbit(a), orbit(b)
        return next(((m, right[c], 0) for c, m in left.items() if c in right), None)

    # A row guesses the two unary depth markers and a base-q digit of the suffix
    # start T. The determinized set stores every possible aligned pair J, P in
    # J+T=P, its two current letters, and whether J is too large for depth m.
    initial = (False, False, frozenset({(0, a, b, False)}))
    parents = {initial: None}
    todo = deque([initial])

    @cache
    def successors(state, mlive, klive, tdigit):
        carry, left, right, too_large = state
        for_j = range(q)
        for_p = range(q) if klive else (0,)
        result = []
        for j in for_j:
            for p in for_p:
                nxt = q * carry + j + tdigit - p
                if nxt in (-1, 0):
                    result.append((nxt, rules[left][j] if mlive else left,
                                   rules[right][p] if klive else right,
                                   too_large or (not mlive and j != 0)))
        return tuple(result)

    while todo:
        node = todo.popleft()
        mstarted, kstarted, possible = node
        if not any(z == 0 and (large or x != y) for z, x, y, large in possible):
            steps = []
            while parents[node] is not None:
                node, edge = parents[node]
                steps.append(edge)
            m = k = t = 0
            for mlive, klive, tdigit in reversed(steps):
                m += mlive
                k += klive
                t = q*t + tdigit
            return m, k, t
        for mlive in ((True,) if mstarted else (False, True)):
            for klive in ((True,) if kstarted else (False, True)):
                for tdigit in (range(q) if klive else (0,)):
                    reach = frozenset(nxt for state in possible
                                      for nxt in successors(state, mlive, klive, tdigit))
                    child = mlive, klive, reach
                    if child not in parents:
                        parents[child] = (node, (mlive, klive, tdigit))
                        todo.append(child)
    return None


def expand(rules, seed, depth):
    w = (seed,)
    for _ in range(depth):
        w = tuple(j for i in w for j in rules[i])
    return w


def check_small(n, q, d):
    """Compare with independent direct enumeration, and replay every yes witness."""
    count = positive = 0
    for rules in product(tuple(product(range(n), repeat=q)), repeat=n):
        ans = uniform_overlap(rules)
        left = [expand(rules, 0, i) for i in range(d+1)]
        right = [expand(rules, 1, i) for i in range(d+1)]
        direct = {(w[:i]) for w in left for i in range(1,len(w)+1)}
        found = any(w[i:] in direct for w in right for i in range(len(w)))
        assert ans is not None or not found
        if ans is not None:
            m, k, t = ans
            v, w = expand(rules, 0, m), expand(rules, 1, k)
            assert t < len(w) and w[t:] == v[:len(w)-t]
            if max(m,k) <= d:
                assert found
            positive += 1
        count += 1
    print(f"{n} letters, image length {q}: {positive} yes, {count-positive} no; verified")


if __name__ == "__main__":
    for n,q,d in ((2,0,3),(3,1,6),(2,2,5),(2,3,4),(3,2,5)):
        check_small(n,q,d)
