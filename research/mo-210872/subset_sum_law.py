"""Exact flat enumeration for the number of nonempty zero-sum index subsets."""

import argparse
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations, product
from math import comb, factorial, lcm


def pivots(basis):
    return tuple(next(i for i, x in enumerate(row) if x) for row in basis)


def reduce_row(vector, basis):
    row = list(map(Fraction, vector))
    for constraint, col in zip(basis, pivots(basis)):
        if row[col]:
            coefficient = row[col]
            row = [a - coefficient * b for a, b in zip(row, constraint)]
    return tuple(row)


def extend(basis, vector):
    row = reduce_row(vector, basis)
    if not any(row):
        return basis
    col = next(i for i, entry in enumerate(row) if entry)
    row = tuple(x / row[col] for x in row)
    updated = [tuple(x - old[col] * y for x, y in zip(old, row)) for old in basis]
    return tuple(sorted([*updated, row], key=lambda v: next(i for i, x in enumerate(v) if x)))


@cache
def flats(n):
    normals = tuple(v for v in product((0, 1), repeat=n) if any(v))
    all_bases = {()}
    for vector in normals:
        all_bases.update({extend(b, vector) for b in all_bases})
    return tuple((b, sum(not any(reduce_row(a, b)) for a in normals)) for b in
                 sorted(all_bases, key=lambda a: (-len(a), a)))


@cache
def lattice_count(n, basis, limit):
    if not basis:
        return (2 * limit + 1) ** n
    free = [i for i in range(n) if i not in pivots(basis)]
    equations = []
    for row in basis:
        denominator = lcm(*(x.denominator for x in row))
        equations.append((tuple(int(row[i] * denominator) for i in free), denominator))
    count = 0
    for point in product(range(-limit, limit + 1), repeat=len(free)):
        for coefficients, denominator in equations:
            total = sum(a * x for a, x in zip(coefficients, point))
            if total % denominator or abs(total) > limit * denominator:
                break
        else:
            count += 1
    return count


def exact_counts(n, limit):
    result, strata = Counter(), []
    for b, multiplicity in flats(n):
        count = lattice_count(n, b, limit)
        for other, subcount in strata:
            if len(other) > len(b) and all(not any(reduce_row(row, other)) for row in b):
                count -= subcount
        if count:
            strata.append((b, count))
            result[multiplicity] += count
    return result


def vertex_period(n, basis):
    """LCM of all vertex denominators of the slice of the [-1,1]^n cube."""
    dimension = n - len(basis)
    period = 1
    augmented = tuple(row + (Fraction(0),) for row in basis)
    for coords in combinations(range(n), dimension):
        for signs in product((-1, 1), repeat=dimension):
            eqs = augmented
            for axis, sign in zip(coords, signs):
                eqs = extend(eqs, tuple(int(j == axis) for j in range(n)) + (sign,))
            if len(eqs) != n or pivots(eqs) != tuple(range(n)):
                continue
            vertex = [row[-1] for row in eqs]
            if all(abs(x) <= 1 for x in vertex):
                period = lcm(period, *(x.denominator for x in vertex))
    return period


def leading_coefficients(n):
    """Map each attainable multiplicity to (exponent, positive leading constant)."""
    result = {}
    for b, multiplicity in reversed(flats(n)):
        rank, dimension = len(b), n - len(b)
        if multiplicity in result and result[multiplicity][0] < rank:
            continue
        period = vertex_period(n, b)
        difference = sum((-1) ** (dimension - j) * comb(dimension, j)
                         * lattice_count(n, b, j * period) for j in range(dimension + 1))
        volume = Fraction(difference, factorial(dimension) * (2 * period) ** dimension)
        old = result.get(multiplicity, (rank, 0))
        result[multiplicity] = (rank, old[1] + volume)
    return dict(sorted(result.items()))


def verify():
    for n in range(1, 5):
        for limit in range(5):
            direct = Counter()
            for point in product(range(-limit, limit + 1), repeat=n):
                sums = [0]
                for x in point:
                    sums.extend([s + x for s in sums])
                direct[sums.count(0) - 1] += 1
            assert exact_counts(n, limit) == direct
    assert leading_coefficients(3) == {
        0: (0, 1), 1: (1, Fraction(27, 4)), 2: (2, 3), 3: (2, 6), 7: (3, 1)}
    for limit in range(15):
        w = 2 * limit + 1
        formula = {0: (4*w**3 - 27*w*w + 60*w - 37)//4,
                   1: (27*w*w - 96*w + 69)//4, 2: 3*(w-1), 3: 6*(w-1), 7: 1}
        assert exact_counts(3, limit) == Counter(formula)
    print("Verified exact laws for n=1..4 and L=0..4, and the cubic law for n=3, L=0..14.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--counts", nargs=2, type=int, metavar=("N", "L"))
    group.add_argument("--leading", type=int, metavar="N")
    group.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    if args.verify:
        verify()
    elif args.leading is not None:
        for k, (rank, coefficient) in leading_coefficients(args.leading).items():
            print(k, rank, coefficient)
    else:
        print(dict(sorted(exact_counts(*args.counts).items())))
