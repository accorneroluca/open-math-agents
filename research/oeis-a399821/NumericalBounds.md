# Certified admissible tuples beyond the published cardinality table

Let $C(n)$ be the largest size of an admissible tuple with successive gaps at most $2n$. The [OEIS cardinality table](https://oeis.org/A399821) lists through $n=8$. Here are the finite bounds and explicit constructions.

| $n$ | Maximum allowed gap | Certified lower bound for $C(n)$ | Certified upper bound from this search | Span of the exhibited tuple |
|---:|---:|---:|---:|---:|
| 9 | 18 | 813 | 821 | 6,908 |
| 10 | 20 | 1,017 | 1,084 | 8,846 |
| 11 | 22 | 1,466 | — | 13,546 |
| 12 | 24 | 2,541 | — | 25,476 |

For $n=9$ the complete search excludes 822 points; for $n=10$ it excludes 1,085 points. Neither exclusion gives the exact maximum cardinality. The second witness also attains the independently certified maximum span of 8,846, already recorded in [the span sequence](https://oeis.org/A399292). The value 25,476 in the last row is a lower bound for that sequence's next unlisted term. [Nine-step proof and reproducible search](Bounds.md) · [Ten-step proof and reproducible search](TupleTen.md)

The last two point lists can be checked with the standard Python library. The checker verifies each adjacent gap and computes the residues of every entry modulo every prime up to the list length. All larger prime moduli automatically miss a class. [Eleven-step tuple](witness-11.txt) · [Twelve-step tuple](long-twelve.txt) · [Checker](clusters.py)

~~~text
python clusters.py 11 verify witness-11.txt
python clusters.py 12 verify long-twelve.txt
~~~

The eleven-step tuple was selected using the cardinality search in `clusters.py`. For twelve steps, the [span search](span.py) retained a fixed number of candidate wheel components at each prime. The two point lists themselves give the lower-bound certificates independently of those selection procedures.
