For OEIS A375351, I get the exact least squarefree witnesses for indices 76 through 112. For example, a(78) = 119488021 = 331·467·773, and a(90) = 2120096413738477 = 421·607·1373·1987·3041. The published b-file ends at 74. The earlier MathOverflow work covers 75. [OEIS b-file](https://oeis.org/A375351/b375351.txt) · [MathOverflow discussion](https://mathoverflow.net/q/476951)

**Why the search is exhaustive**

Write f(p) = (p+4)/(p+2). Every factor exceeds one, so f(p) ≤ (2n+1)/(2n−1) forces p ≥ 2n−3. For n ≥ 76 this excludes 2. Modulo 4 each odd-prime factor is −1, and the target is −1, so the number of factors is odd. A witness of size M therefore leaves only odd ranks r with (2n−3)ʳ ≤ M to check. A singleton is possible exactly when 2n−3 is prime.

At any stage let A/B > 1 be the remaining target, k the number of remaining primes, and p the least of them. The product of their reciprocals is B/A. Each reciprocal has deficit 2/(q+4) from one, so

$$1-B/A \le \sum_q 2/(q+4) \le 2k/(p+4).$$

There are finitely many possible p. With at least two primes left, f(p) < A/B, which supplies the lower bound. After choosing p the residual target becomes A(p+2)/[B(p+4)]. For the final prime t and residual C/D, the only possibility is t = 2D/(C−D)−2. The verifier below checks primality, the original rational equality by cross-multiplication, and every smaller eligible product using exact integers.

As an independent check on the three-prime cases, after removing the first prime and writing the remaining fraction in lowest terms as A/B, the two remaining primes q,t satisfy

$$((A-B)(q+2)-2B)((A-B)(t+2)-2B)=4AB.$$

Enumerating divisor pairs of 4AB reproduced all 23 three-prime minima and found no three-prime representation at n = 90. At n = 90, 177⁷ exceeds the stated witness. An independent native search and the pure-Python search below agreed on the least five-prime product.


**Exact values in b-file format**

```text
76 149
77 151
78 119488021
79 798794951
80 157
81 266280127
82 209898461
83 163
84 1491830521
85 167
86 347699617
87 406371067
88 173
89 252876287
90 2120096413738477
91 179
92 181
93 209093831
94 268130309
95 507754547
96 1904410049
97 191
98 193
99 245408899
100 197
101 199
102 262185653
103 438111347
104 277440041
105 707345071
106 457492037
107 211
108 736629577
109 444888247
110 465862181
111 525621251
112 2372654593
```

<details><summary>Standalone Python 3 verifier</summary>

```python
"""Verify the least squarefree witnesses for OEIS A375351 at 76 <= n <= 112."""
from bisect import bisect_left, bisect_right
from math import gcd, isqrt, prod


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def iroot(x, r):
    if r == 2:
        return isqrt(x)
    lo, hi = 0, 1
    while hi ** r <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** r <= x:
            lo = mid
        else:
            hi = mid
    return lo


def verify(n, factors):
    a0, b0 = 2*n + 1, 2*n - 1
    upper = prod(factors)
    assert len(set(factors)) == len(factors) and all(map(prime, factors))
    assert b0 * prod(p+4 for p in factors) == a0 * prod(p+2 for p in factors)
    minimum_prime = 2*n - 3
    if len(factors) == 1:
        assert factors == [minimum_prime]
        return upper
    assert not prime(minimum_prime)
    # All contributing primes are at least minimum_prime. Supports are odd.
    # Thus ranks 3, 5, ... up to this product cutoff cover every smaller value.
    ranks = []
    r = 3
    while minimum_prime ** r <= upper:
        ranks.append(r)
        r += 2
    best = upper
    for r in ranks:
        # Generate the first r-1 primes from a finite sieve. The last prime
        # is uniquely determined by the residual fraction and tested directly.
        max_prefix = isqrt(upper // minimum_prime ** (r-2))
        sieve = bytearray(b'\1') * (max_prefix+1)
        sieve[:2] = b'\0\0'
        for p in range(2, isqrt(max_prefix)+1):
            if sieve[p]:
                sieve[p*p::p] = bytes((max_prefix-p*p)//p+1)
        ps = [p for p in range(2,max_prefix+1) if sieve[p]]

        def search(a,b,k,used,lo):
            nonlocal best
            gap = a-b
            if gap <= 0:
                return
            # With k>=2, the residual target strictly exceeds each next factor.
            low = max(lo, 2*b//gap-1)
            high = min(2*k*a//gap-4, iroot(best//used,k))
            for p in ps[bisect_left(ps,low):bisect_right(ps,high)]:
                if k == 2:
                    d = gap*(p+2)-2*b
                    z = 2*b*(p+4)
                    if d <= 0 or z % d:
                        continue
                    t = z//d-2
                    m = used*p*t
                    if p < t and m < best and prime(t):
                        best = m
                else:
                    aa,bb = a*(p+2), b*(p+4)
                    g = gcd(aa,bb)
                    search(aa//g,bb//g,k-1,used*p,p+1)
        search(a0,b0,r,1,minimum_prime)
    assert best == upper, (n,best,upper)
    return upper


if __name__ == '__main__':
    witnesses = [    [149],
            [151],
            [331, 467, 773],
            [283, 367, 7691],
            [157],
            [251, 593, 1789],
            [293, 487, 1471],
            [163],
            [191, 1733, 4507],
            [167],
            [241, 929, 1553],
            [241, 887, 1901],
            [173],
            [293, 691, 1249],
            [421, 607, 1373, 1987, 3041],
            [179],
            [181],
            [401, 523, 997],
            [389, 479, 1439],
            [313, 569, 2851],
            [293, 571, 11383],
            [191],
            [193],
            [421, 593, 983],
            [197],
            [199],
            [491, 523, 1021],
            [401, 523, 2089],
            [491, 547, 1033],
            [293, 1051, 2297],
            [379, 631, 1913],
            [211],
            [331, 773, 2879],
            [401, 653, 1699],
            [421, 607, 1823],
            [397, 661, 2003],
            [271, 1571, 5573]]
    for n,factors in enumerate(witnesses,76):
        print(n,verify(n,factors),flush=True)
```

</details>
