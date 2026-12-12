# Admissible tuples with consecutive gaps at most 20

Let \(C(10)\) be the largest cardinality of an admissible tuple with consecutive gaps at most 20. An admissible tuple misses a residue class for every prime. The published cardinality sequence currently lists terms through \(n=8\). The attached witness and exhaustive sieve give
\[
                      1017\le C(10)\le1084 .
\]
The 1,017-element tuple has span 8,846. The same computation independently confirms that this is the maximum possible span, as recorded in A399292. Whether it also maximizes cardinality is open. [OEIS A399821](https://oeis.org/A399821) · [OEIS A399292](https://oeis.org/A399292)

The witness has first element zero, last element 8,846 and largest adjacent difference 20. Direct residue enumeration checks all 170 prime moduli up to 1,017. Larger primes necessarily have a missing residue because the tuple has fewer elements than the modulus. The construction searched admissible patterns with the two extreme positions fixed and then varied the omitted classes to increase the cardinality. [Complete tuple](Witness10.txt) · [Independent witness check](verify_ten.py)

## Why the sieve covers every tuple

Admissibility at 2 puts every element in one parity class. Translate and divide by two. This preserves admissibility at all odd primes and changes the permitted consecutive gap to 10. For the primes \(3,5,7,11,13\), choose an omitted residue at each. By the Chinese remainder theorem a single integral translation makes all five omitted classes zero. The surviving positions are now the reduced residues modulo \(M=15015\), repeated periodically.

A gap exceeding 10 separates two components that no eligible tuple can cross. At least one such gap occurs in the wheel. Its cyclic components, including the component crossing a period boundary if present, therefore contain all possible tuples up to translation. The program identifies each finite component with its reversal and translates its first position to zero. Both operations preserve the problem.

At a new prime \(p\), if a candidate component already misses a residue, retain the component. Otherwise try every possible omitted class, delete it and take all the resulting gap-10 components. Every admissible subtuple of the old component lies in at least one of these children. A threshold on either cardinality or span can discard a component below the desired threshold, since passing to a subset cannot increase either statistic. Thus emptying the exhaustive frontier proves an upper bound. [Sieve implementation](prefix_ten.py)

For cardinality, the threshold of 1,085 candidates leaves 6,238 components after the prime 97 and 687 after 101. The next prime, 103, empties the frontier, proving the displayed upper bound. For span, retain only components of half-span strictly exceeding 4,423. The table gives the number of distinct remaining components after each prime. The final zero and the explicit witness together prove that the maximal span is exactly 8,846. [Span certificate](span_upper.py)

| Prime | 17 | 19 | 23 | 29 | 31 | 37 | 41 | 43 | 47 | 53 | 59 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Remaining components | 9 | 23 | 33 | 59 | 25 | 20 | 9 | 7 | 3 | 2 | 0 |

Run the following with standard Python from the directory containing the files.

~~~sh
python verify_ten.py Witness10.txt
python span_upper.py
python prefix_ten.py 1085 103 12000
~~~
