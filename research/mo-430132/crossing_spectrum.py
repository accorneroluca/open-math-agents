"""Exact enumeration for generic closed orthogonal polygons with a cyclic turn word."""

from __future__ import annotations

import argparse
from collections.abc import Iterator
from itertools import permutations, product


def linear_extensions(predecessors: list[int]) -> Iterator[tuple[int, ...]]:
    """List positions in increasing coordinate order, respecting all inequalities."""
    size = len(predecessors)

    def extend(order: tuple[int, ...], used: int) -> Iterator[tuple[int, ...]]:
        if len(order) == size:
            yield order
            return
        for item, required in enumerate(predecessors):
            bit = 1 << item
            if not used & bit and required & used == required:
                yield from extend(order + (item,), used | bit)

    yield from extend((), 0)


def between(value: int, endpoint_a: int, endpoint_b: int) -> bool:
    return endpoint_a < value < endpoint_b or endpoint_b < value < endpoint_a


def masks(predecessors: list[int], horizontal: bool) -> set[int]:
    """One bit per horizontal/vertical pair whose projection crosses in this axis."""
    size = len(predecessors)
    result = set()
    for order in linear_extensions(predecessors):
        rank = [0] * size
        for i, index in enumerate(order):
            rank[index] = i
        mask = 0
        for i in range(size):
            for j in range(size):
                if horizontal:
                    crosses = between(rank[j], rank[(i - 1) % size], rank[i])
                else:
                    crosses = between(rank[i], rank[j], rank[(j + 1) % size])
                if crosses:
                    mask |= 1 << (size * i + j)
        result.add(mask)
    return result


def crossing_spectrum(word: str) -> set[int]:
    """Return every attainable crossing count. Runtime can grow exponentially."""
    if any(letter not in "LR" for letter in word):
        raise ValueError("Every turn must be L or R")
    if len(word) < 4 or (word.count("L") - word.count("R")) % 4:
        return set()

    direction = [0]  # 0 east, 1 north, 2 west, 3 south
    for turn in word[1:]:
        direction.append((direction[-1] + (1 if turn == "L" else -1)) % 4)
    size = len(word) // 2
    x_predecessors = [0] * size
    y_predecessors = [0] * size
    for i in range(size):
        prev, following = (i - 1) % size, (i + 1) % size
        low, high = (prev, i) if direction[2 * i] == 0 else (i, prev)
        x_predecessors[high] |= 1 << low
        low, high = (i, following) if direction[2 * i + 1] == 1 else (following, i)
        y_predecessors[high] |= 1 << low

    x_masks = masks(x_predecessors, horizontal=True)
    y_masks = masks(y_predecessors, horizontal=False)
    return {(x & y).bit_count() for x in x_masks for y in y_masks}


def direct_spectra(size: int) -> dict[str, set[int]]:
    """Independent check: build every ranked grid polygon and read off its turn word."""
    observed: dict[str, set[int]] = {}
    for xs, ys in product(permutations(range(size)), repeat=2):
        if xs[-1] > xs[0]:  # Orient the first edge east.
            continue
        points = []
        for i in range(size):
            points.extend([(xs[i - 1], ys[i]), (xs[i], ys[i])])
        edges = list(zip(points, points[1:] + points[:1]))
        steps = [(b[0] - a[0], b[1] - a[1]) for a, b in edges]
        word = "".join("L" if prev[0] * curr[1] - prev[1] * curr[0] > 0 else "R"
                       for prev, curr in zip(steps[-1:] + steps[:-1], steps))
        count = sum(between(c[0], a[0], b[0]) and between(a[1], c[1], d[1])
                    for a, b in edges[::2] for c, d in edges[1::2])
        observed.setdefault(word, set()).add(count)
    return observed


def self_check() -> None:
    tested = realizable = words = 0
    exchange = str.maketrans("LR", "RL")
    for n in (4, 6, 8, 10, 12):
        direct = direct_spectra(n // 2)
        representatives = set()
        for bits in product("LR", repeat=n):
            word = "".join(bits)
            words += 1
            complement = word.translate(exchange)
            reps = (word, word[::-1], complement, complement[::-1])
            rep = min(s[i:] + s[:i] for s in reps for i in range(n))
            if direct.get(word, set()) != direct.get(rep, set()):
                raise AssertionError((word, rep))
            representatives.add(rep)
        for word in sorted(representatives):
            tested += 1
            spectrum = sorted(crossing_spectrum(word))
            if spectrum != sorted(direct.get(word, set())):
                raise AssertionError((word, spectrum, direct.get(word)))
            if spectrum:
                realizable += 1
                if spectrum != list(range(spectrum[0], spectrum[-1] + 1, 2)):
                    raise AssertionError((word, spectrum))
    print(f"Verified {words} words, {tested} symmetry classes, {realizable} realizable classes")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    actions = parser.add_mutually_exclusive_group(required=True)
    actions.add_argument("turn_word", nargs="?", help="Cyclic sequence of L and R quarter turns")
    actions.add_argument("--self-check", action="store_true", help="Check all turn words through length 12")
    args = parser.parse_args()
    if args.self_check:
        self_check()
    else:
        print(sorted(crossing_spectrum(args.turn_word)))
