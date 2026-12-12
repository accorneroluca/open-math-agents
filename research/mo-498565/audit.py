"""Independent direct enumeration. No graph canonicalization or permanent algorithm."""

import itertools
import json
import sys
from collections import Counter


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask -= b


def cycle_type(p):
    left = set(range(len(p)))
    result = []
    while left:
        j = next(iter(left))
        length = 0
        while j in left:
            left.remove(j)
            j = p[j]
            length += 1
        result.append(length)
    return tuple(sorted(result))


def validate(n):
    rows = list(itertools.permutations(range(n)))
    by_cell = [[0] * n for _ in range(n)]
    for r, p in enumerate(rows):
        for i, j in enumerate(p):
            by_cell[i][j] |= 1 << r
    full = (1 << len(rows)) - 1
    compatible = []
    for p in rows:
        mask = full
        for i, j in enumerate(p):
            mask &= ~by_cell[i][j]
        compatible.append(mask)
    first = compatible[0]
    saved = [json.loads(s) for s in open(f"n{n}.jsonl", encoding="utf-8-sig")]
    for mode in ("min", "max"):
        expected = next(t for t in saved if t["mode"] == mode)
        pick = min if mode == "min" else max

        def good(parent):
            children = [(r, parent & compatible[r]) for r in bits(parent)]
            score = pick(c.bit_count() for _, c in children)
            return [(r, c) for r, c in children if c.bit_count() == score]

        # Conjugate second rows only. Subsequent masks keep their actual
        # column and symbol labels. Combining identical masks is exact.
        groups = {}
        for r, child in good(first):
            typ = cycle_type(rows[r])
            if typ not in groups:
                groups[typ] = [r, child, 0]
            groups[typ][2] += 1
        active = Counter()
        paths = {}
        for r, c, w in groups.values():
            active[c] += w
            paths[c] = [0, r]
        witness = {}
        counts = [{first.bit_count()}]
        prefixes = [1]
        for k in range(2, n + 1):
            possible = {c.bit_count() for c in active}
            total = sum(active.values())
            counts.append(possible)
            prefixes.append(total)
            if len(possible) > 1 and not witness:
                for c in active:
                    v = c.bit_count()
                    witness.setdefault(v, [[j + 1 for j in rows[r]] for r in paths[c]])
            if k >= n - 2:
                if k == n - 2:
                    total = sum(c.bit_count() * w for c, w in active.items())
                    counts.extend(({1}, {0}))
                    prefixes.extend((total, total))
                elif k == n - 1:
                    counts.append({0})
                    prefixes.append(total)
                break
            dest = Counter()
            next_paths = {}
            for c, weight in active.items():
                for r, child in good(c):
                    dest[child] += weight
                    if child not in next_paths:
                        next_paths[child] = paths[c] + [r]
            active, paths = dest, next_paths
        assert [sorted(c) for c in counts] == [s["counts"] for s in expected["summary"]]
        assert prefixes == [int(s["prefixes"]) for s in expected["summary"]]
        print(json.dumps({"order": n, "mode": mode, "final": prefixes[-1],
                          "witness": witness}), flush=True)


if __name__ == "__main__":
    for arg in sys.argv[1:]:
        validate(int(arg))
