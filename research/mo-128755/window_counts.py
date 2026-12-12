"""Exact annealed minimum distances for a uniform binary pattern and text."""

from fractions import Fraction
from math import comb, exp, expm1


def exact_tails(n, k):
    """Return P(X>r) for r=0,...,n-1 by counting avoiding paths."""
    if n < 1 or k < 1:
        raise ValueError("n and k must be positive")
    suffix_count = 1 << (n - 1)
    suffix_mask = suffix_count - 1
    counts = [0] * n
    # One representative of each complementary pair has high bit zero.
    for pattern in range(suffix_count):
        distance = [(word ^ pattern).bit_count() for word in range(2 * suffix_count)]
        for r in range(n):
            permitted = [
                tuple(word & suffix_mask for word in (2 * s, 2 * s + 1) if distance[word] > r)
                for s in range(suffix_count)
            ]
            paths = [1] * suffix_count
            for _ in range(k):
                following = [0] * suffix_count
                for start, destinations in enumerate(permitted):
                    for end in destinations:
                        following[end] += paths[start]
                paths = following
            counts[r] += sum(paths)
    return [Fraction(count, 1 << (2 * n + k - 2)) for count in counts]


def brute_tails(n, k):
    """Enumerate both words independently of the path-counting recurrence."""
    histogram = [0] * (n + 1)
    mask = (1 << n) - 1
    for text in range(1 << (n + k - 1)):
        windows = [(text >> i) & mask for i in range(k)]
        for pattern in range(1 << n):
            best = min((pattern ^ window).bit_count() for window in windows)
            histogram[best] += 1
    return [Fraction(sum(histogram[r + 1:]), sum(histogram)) for r in range(n)]


if __name__ == "__main__":
    for n in range(1, 6):
        for k in range(1, 8):
            assert exact_tails(n, k) == brute_tails(n, k)
    print("Both exact enumerations agree in all 35 cases.")
    for n in range(1, 8):
        for k in (1, 2, 5, 16, 64):
            tails = exact_tails(n, k)
            for r, tail in enumerate(tails):
                p = sum(comb(n, h) for h in range(r + 1)) / (1 << n)
                mean = k * p
                bound = min((4 * n - 3) * p * -expm1(-mean), 1 / mean, exp(-mean / n))
                assert abs(float(tail) - exp(-mean)) <= bound + 1e-14
    print("Finite Poisson error bounds checked for another 35 parameter pairs.")
