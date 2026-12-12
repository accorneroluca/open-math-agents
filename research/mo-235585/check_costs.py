"""Verify the purchase costs and uniform-size equality cases by direct batch recursion."""

from fractions import Fraction
from functools import cache
from itertools import combinations, product
from math import comb


def uniform_sizes(n, size_law):
    batches = {}
    for k, mass in size_law.items():
        for batch in combinations(range(n), k):
            batches[frozenset(batch)] = mass / comb(n, k)
    return batches


def expected_cost(law):
    assert sum(law.values()) == 1
    mean_size = sum(len(batch) * p for batch,p in law.items())

    @cache
    def cost(quotas):
        if not any(quotas):
            return Fraction(0)
        numerator = mean_size
        stall = Fraction(0)
        for batch,p in law.items():
            residual = tuple(max(0, q - (i in batch)) for i,q in enumerate(quotas))
            if residual == quotas:
                stall += p
            else:
                numerator += p * cost(residual)
        return numerator / (1 - stall)
    return cost


def main():
    half = Fraction(1,2)
    small = expected_cost(uniform_sizes(4,{1:half, 4:half}))
    large = expected_cost(uniform_sizes(4,{2:half, 4:half}))
    assert (small((1,1,1,1)),large((1,1,1,1))) == (Fraction(69,14),Fraction(59,11))
    assert (small((1,1,0,0)),large((1,1,0,0))) == (Fraction(14,3),Fraction(52,11))

    weighted = expected_cost({frozenset({0}):Fraction(3,4),frozenset({1}):Fraction(1,4)})
    both = expected_cost({frozenset({0,1}):Fraction(1)})
    assert (weighted((3,1)),both((3,1))) == (Fraction(91,16),Fraction(6))

    for n in range(1,6):
        costs = [expected_cost(uniform_sizes(n,{k:Fraction(1)})) for k in range(1,n+1)]
        for quotas in product(range(3), repeat=n):
            values = [cost(quotas) for cost in costs]
            for smaller,larger in zip(values,values[1:]):
                assert smaller >= larger
                assert (smaller == larger) == (sum(q>0 for q in quotas) <= 1)
    print("Both counterexamples and all uniform comparisons up to five types and quota two passed.")


if __name__ == "__main__":
    main()
