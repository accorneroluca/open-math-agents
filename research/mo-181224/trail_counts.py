"""Count words without a repeated adjacent pair, including the empty word.

Run 'python trail_counts.py 7' for alphabet sizes 1 through 7.
All evaluations use integer arithmetic. See CountingTrails.md for the proof.
"""
import argparse
from collections import Counter
from itertools import combinations_with_replacement, count
from math import comb, factorial, isqrt, prod


def primes_one_mod(k):
    """Verified primes with k dividing p-1, starting near 2^30."""
    for j in count((2**30 - 1) // k + 1):
        p = k * j + 1
        if p % 2 and all(p % i for i in range(3, isqrt(p) + 1, 2)):
            yield p


def primitive_root_of_order(k, p):
    for seed in range(2, p):
        z = pow(seed, (p - 1) // k, p)
        if all(pow(z, j, p) != 1 for j in range(1, k)):
            return z
    raise ArithmeticError("No root of the requested order")


def determinant(matrix, p):
    """Determinant over the prime field. Consumes the supplied matrix."""
    n = len(matrix)
    result = 1
    for j in range(n):
        pivot = next((i for i in range(j, n) if matrix[i][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            matrix[j], matrix[pivot] = matrix[pivot], matrix[j]
            result = -result
        diagonal = matrix[j][j]
        result = result * diagonal % p
        inverse = pow(diagonal, -1, p)
        for i in range(j + 1, n):
            ratio = matrix[i][j] * inverse % p
            for h in range(j + 1, n):
                matrix[i][h] = (matrix[i][h] - ratio * matrix[j][h]) % p
    return result % p


def evaluation(colors, powers, inverse_powers, facts, p):
    """Evaluate the tree minor, the terminal exits and the balance factor."""
    k = len(colors)
    xs = [powers[c] for c in colors]
    inv = [inverse_powers[c] for c in colors]
    # e[r] is the elementary symmetric polynomial of degree r in the x_j^-1.
    e = [1] + [0] * k
    for i, v in enumerate(inv):
        for d in range(i + 1, 0, -1):
            e[d] = (e[d] + v * e[d - 1]) % p
    omit = []
    for v in inv:
        coefficients = [1]
        for d in range(1, k):
            coefficients.append((e[d] - v * coefficients[-1]) % p)
        omit.append(coefficients)
    rows = []
    for i, x in enumerate(xs[:-1]):
        weights = [0] * k
        coeff = [facts[d] * pow(x, d, p) % p for d in range(k)]
        for j in range(k):
            if j != i:
                weights[j] = x * inv[j] * sum(a*b for a, b in zip(coeff, omit[j])) % p
        row = [-v % p for v in weights[:-1]]
        row[i] = sum(weights) % p
        rows.append(row)
    terminal = sum(a*b for a, b in zip(facts, e)) % p  # x_t=1
    starts = (1 + sum(inv[:-1])) % p
    return terminal * starts * determinant(rows, p) % p


def fixed_support_mod(k, p):
    root = primitive_root_of_order(k, p)
    powers = [pow(root, j, p) for j in range(k)]
    inverse_powers = [powers[-j % k] for j in range(k)]
    facts = [factorial(d) for d in range(k + 1)]
    total = 0
    for colors in combinations_with_replacement(range(k), k - 1):
        multiplicity = facts[k - 1] // prod(facts[h] for h in Counter(colors).values())
        total += multiplicity * evaluation(colors + (0,), powers, inverse_powers, facts, p)
    return k * total * pow(k**(k - 1), -1, p) % p


def fixed_support(k):
    """Number of nonempty words using all k named vertices."""
    if k == 1:
        return 2
    bound = k * (3 * factorial(k))**k
    value, modulus = 0, 1
    for p in primes_one_mod(k):
        residue = fixed_support_mod(k, p)
        value += modulus * ((residue - value) * pow(modulus, -1, p) % p)
        modulus *= p
        if modulus > bound:
            assert value <= bound
            return value


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("maximum", type=int)
    args = parser.parse_args()
    supports = [0]
    for n in range(1, args.maximum + 1):
        supports.append(fixed_support(n))
        total = 1 + sum(comb(n, k) * supports[k] for k in range(1, n + 1))
        print(f"{n} {total}", flush=True)
