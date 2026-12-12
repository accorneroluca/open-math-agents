"""Verify the finite rational substar bounds for k=4,...,7."""
from fractions import Fraction
from math import isqrt


for k, millibound in zip(range(4, 8), [136, 61, 24, 5]):
    a = Fraction(2 * (3 * k - 2), k * (k - 1) ** 2)
    c = Fraction(2 * k - 1, k**2 * (k - 1))
    bounds = []
    for j in range(1, k + 1):
        root_lower = Fraction(isqrt(100 * j), 10)
        bounds.append(k * max(0, a * j - 1) / (j + root_lower) ** 2)
    assert max(bounds) < Fraction(millibound, 1000) < c
    print(k, max(bounds), c)
