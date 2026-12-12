"""Exact reduced-pattern enumeration for D <= 1, using only Python's standard library."""

from collections import Counter
from itertools import combinations, permutations
from math import comb, factorial


def has_small_holeyness(p, k):
    """A maximizing witness can consist solely of endpoints of its completed red edges."""
    broken = [i for i in range(len(p)-1) if abs(p[i] - p[i+1]) != 1]
    if len(broken) > 8*k:
        return False
    supports = [(0, 0)]
    for i in broken:
        position_pair = 3 << i
        image_pair = (1 << p[i]) | (1 << p[i+1])
        additions = []
        for positions, images in supports:
            x = positions | position_pair
            y = images | image_pair
            if (x & (x >> 1)).bit_count() - (y & (y >> 1)).bit_count() > k:
                return False
            additions.append((x, y))
        supports.extend(additions)
    return True


def cycle(p):
    i = p[0]
    length = 1
    while i != 0:
        i = p[i]
        length += 1
    return length == len(p)


def reduced_blocks(p):
    """Return singleton and length-two counts, unless some run has length three or more."""
    bonds = [abs(a-b) == 1 for a,b in zip(p,p[1:])]
    if any(a and b for a,b in zip(bonds,bonds[1:])):
        return None
    long = sum(bonds)
    return len(p)-2*long, long


def finite_counts(k):
    accepted = {()}
    profiles = Counter()
    patterns = []
    counts = {}
    cycle_counts = {}
    for n in range(1, 16*k+3):
        children = set()
        for p in accepted:
            for i in range(n):
                q = p[:i] + (n-1,) + p[i:]
                if n >= 3:
                    # Delete the second-largest value as a quick necessary class test.
                    predecessor = tuple(x if x < n-2 else n-2 for x in q if x != n-2)
                    if predecessor not in accepted:
                        continue
                if has_small_holeyness(q, k):
                    children.add(q)
                    profile = reduced_blocks(q)
                    if profile is not None:
                        profiles[profile] += 1
                        patterns.append(q)
        accepted = children
        counts[n] = len(accepted)
        cycle_counts[n] = sum(map(cycle,accepted))
        print(n, counts[n], cycle_counts[n], flush=True)
    return profiles, patterns, counts, cycle_counts


def inflated_count(n, s, ell):
    if ell == 0:
        return int(n == s)
    if n < s + 2*ell:
        return 0
    return comb(n - s - ell - 1, ell - 1)


def inflated_cycles(pattern, n):
    """Return the count of length-n inflations of this reduced pattern that are one cycle."""
    if len(pattern) > n:
        return 0
    blocks = []
    for i, label in enumerate(pattern):
        if i and abs(label-pattern[i-1]) == 1:
            blocks[-1].append(label)
        else:
            blocks.append([label])
    long = [i for i, block in enumerate(blocks) if len(block) == 2]
    if not long:
        return int(len(pattern) == n and cycle(pattern))
    by_value = sorted(range(len(blocks)), key=lambda i: min(blocks[i]))
    extras = n-len(pattern)
    result = 0
    # Stars and bars for the extra lengths of the nonsingleton blocks.
    for stops in combinations(range(extras+len(long)-1),len(long)-1):
        boundaries = (-1,) + stops + (extras+len(long)-1,)
        sizes = list(map(len,blocks))
        for i, before, after in zip(long,boundaries,boundaries[1:]):
            sizes[i] += after-before-1
        values = [None] * len(blocks)
        start = 0
        for i in by_value:
            stop = start + sizes[i]
            values[i] = (range(start,stop) if blocks[i][0] <= blocks[i][-1]
                         else range(stop-1,start-1,-1))
            start = stop
        inflated = [x for block in values for x in block]
        result += cycle(inflated)
    return result


def direct_holeyness(p):
    """Independent literal evaluation used to check the edge and pruning formulas."""
    answer = 0
    for chosen in range(1 << len(p)):
        image = sum(1 << value for i,value in enumerate(p) if chosen >> i & 1)
        old_runs = (chosen & ~(chosen >> 1)).bit_count()
        new_runs = (image & ~(image >> 1)).bit_count()
        answer = max(answer,new_runs-old_runs)
    return answer


if __name__ == "__main__":
    profiles, patterns, counts, cycle_counts = finite_counts(1)
    print("counts by singleton and nonsingleton blocks:", sorted(profiles.items()))
    assert all({p[0],p[-1]} == {0,len(p)-1}
               for p in patterns if reduced_blocks(p)[1] == 4)
    for n, count in counts.items():
        assert count == sum(c * inflated_count(n,s,l) for (s,l),c in profiles.items())
        if n >= 7:
            assert 3*count == 16*n**3-99*n**2+101*n+222
        if n <= 10:
            assert cycle_counts[n] == sum(inflated_cycles(p,n) for p in patterns)
    for n in range(1,8):
        maxima = maximum_cycles = 0
        for p in permutations(range(n)):
            value = direct_holeyness(p)
            assert has_small_holeyness(p,1) == (value <= 1)
            if n % 2 and value == n//2:
                maxima += 1
                maximum_cycles += cycle(p)
        if n % 2 and n >= 3:
            d = n//2
            assert maxima == factorial(d+1)**2
            assert maximum_cycles == ((d+1)**2//2)*factorial(d)*factorial(d-1)
    print("All checks passed.")
