# Bounds for the next admissible-tuple cardinality

For successively spaced integer tuples with every gap at most 18, the finite
search below gives

\[
813\leq A399821(9)\leq821.
\]

The file `strong.txt` lists the 813 points explicitly. The endpoints are 0 and
6908. Directly checking the adjacent differences and residue sets for each
prime at most 813 proves the lower bound. Larger primes have more residue
classes than there are points.

```python
from pathlib import Path
from prefix import primes
points = list(map(int, Path("strong.txt").read_text().split()))
assert len(points) == 813 and (points[0], points[-1]) == (0, 6908)
assert all(0 < y-x <= 18 for x, y in zip(points, points[1:]))
assert all(len({x % p for x in points}) < p for p in primes(len(points)))
```

## Finite reduction

Let \(B\) be the cardinality to exclude. Any longer admissible tuple has an
admissible initial segment of exactly \(B\) points. A tuple missing one residue
class modulo 2 has constant parity. Translate it and divide by 2. Now the
maximum gap is 9, and admissibility at every odd prime is preserved. For each
of the primes 3, 5, 7, 11 and 13 choose one missing class. By the Chinese
remainder theorem, a common translation turns all five missing classes into
zero. The half-sized tuple must therefore lie in one gap-9 component of the
integers coprime to \(15015=3\cdot5\cdot7\cdot11\cdot13\). A component means a
maximal consecutive string of survivors whose successive differences are at
most 9. Computing the gaps of the cyclic wheel and adding one more period
captures every component up to translation.

For each successive odd prime through 43, keep a candidate component unchanged
if it already misses a residue class. Otherwise try removing each residue
class in turn, split at gaps above 9 and discard components of size below
\(B\). Identify translates and, after 43, reflections. This gives all the
roots of the remaining search. The reduction does not need a prespecified
bound on the span.

## Search inside a component

Write the sorted component as \(x_0,\ldots,x_{C-1}\), where all search roots
here satisfy \(B\leq C<2B\). Removing an interior point \(x_i\) disconnects
the component if \(x_{i+1}-x_{i-1}>9\). If in addition
\(C-B\leq i<B\), each side has strictly fewer than \(B\) points. Every feasible
tuple in this component must contain that point. All points are mandatory
when \(C=B\).

For each prime still meeting every class, remove from its domain the
classes of mandatory points. An empty domain disproves feasibility. For a
remaining class, delete it and keep the only possibly large component.
The uniqueness follows from \(C<2B\). To compute it, observe that each prime
is greater than 9. Thus two deleted points cannot have been consecutive in
the original component. New gaps can occur only across deleted separating
points. Trim past the last such cut on the left of the mandatory rank range
and before the first on the right, and reject a surviving component smaller
than \(B\). Trying each feasible class for one prime and repeating is exhaustive.
Primes above \(B\) need no checking.

For an additional pruning check, fix several primes and let \(A_j\) be
the subset of the component in the missing class chosen for the \(j\)-th
prime. For a pair of different primes \(p,q\) a pair of classes intersects
in at most \(1+\lfloor(x_{C-1}-x_0)/(pq)\rfloor\) positions. Lower-bound
\(|A_j\setminus\bigcup_{i<j} A_i|\) by the minimum feasible class size
at \(j\), less the sum of those pairwise bounds, or by zero. A second bound
counts members outside the union of *all* still-feasible classes of earlier
primes. Add the larger lower bound for each prime. The sum cannot exceed
the deletion budget \(C-B\). One may replace the current class by the larger
set of all points its deletion cuts away in testing the current step,
provided only the original class is used in charging subsequent steps.

## Reproduction

The following commands require Python 3 and Clang or GCC. The first
enumerates the roots. The second builds the native checker. The integer
after the root file limits the search to that many million nodes. Reaching
this limit prints `INCOMPLETE` and provides no exclusion.

```sh
python roots.py 822 43 roots822.txt
cc -O3 -std=c99 -DTUPLE_CACHE native.c -o tuple-search
./tuple-search 822 43 roots822.txt 3 witness.txt
```

The search covers 717 roots up to reflection and visits 2,299,315 nodes.
The cache prunes a repeated failed candidate only after comparing its
complete bitset. Every prime omitted from the active list already has a
missing class on that candidate.
On 4,000 independently generated small inputs, the native checker agreed
with a direct implementation that always splits all components after every
class deletion. Of these inputs 2,418 were feasible and 1,582 were infeasible.
The comparison can be replayed by compiling and running `selfcheck.c`.
For a simpler independent
upper-bound check, `python prefix.py 850 109` returns zero surviving
components at 109, proving \(A399821(9)\leq849\) by direct enumeration alone.

The definition and previously listed terms are at [OEIS A399821](https://oeis.org/A399821).
