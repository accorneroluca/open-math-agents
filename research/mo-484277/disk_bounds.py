"""Rational comparisons for the disk path examples. Uses 333/106 < pi < 355/113."""

from fractions import Fraction


def chord_bounds(m):
    a = Fraction(333, 106 * m)
    b = Fraction(355, 113 * m)
    lo = 2 * (a - a**3 / 6 + a**5 / 120 - a**7 / 5040)
    hi = 2 * (b - b**3 / 6 + b**5 / 120)
    return lo, hi


for n in range(5, 10):
    m = n - 1
    side, _ = chord_bounds(m)
    example = min(1 + (m - 1) * side, 2 + (m - 2) * side)
    _, boundary_side = chord_bounds(n)
    assert example > (n - 1) * boundary_side
    if n == 9:
        assert example > 2 * Fraction(355, 113)
    print(n, float(example), float((n - 1) * boundary_side))
