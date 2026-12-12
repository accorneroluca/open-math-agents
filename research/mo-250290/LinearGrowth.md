# Decidable overlaps for two linearly growing substitution orbits

Let σ be a morphism on a finite alphabet and let a,b be letters. Suppose that both |σⁿ(a)| and |σⁿ(b)| are O(n+1). There is an algorithm deciding whether a nonempty prefix of σᵐ(a) equals a suffix of σᵏ(b) for some independent m,k ≥ 0. The growth assumption is decidable. Only vertices reachable from a or b matter. The rules may erase letters and arbitrarily many letters are allowed.

The proof gives a finite union of explicit periodic-block descriptions for the orbit of each seed. The two independent exponents and the letters at arbitrary positions in these descriptions can all be expressed in Presburger arithmetic.

## Detecting growth using walks

Make a directed multigraph with an edge c → d for each occurrence of d in σ(c). The length of σⁿ(c) is the number of n-edge walks starting at c, because successive child occurrences identify precisely one leaf at depth n. A component means a strongly connected component, and a cyclic component contains at least one directed cycle.

The following finite tests characterize the O(n+1) assumption for a seed.

1. Every reachable cyclic component is a simple directed cycle, with exactly one internal edge from each vertex counted with multiplicity.
2. No reachable path passes through three distinct cyclic components.

If the first test fails, at a vertex with two internal outgoing edges take two closed walks starting with different edges. Their powers to a common length give exponentially many distinct concatenations on an arithmetic progression of depths. If the second test fails while the first holds, choose a walk reaching the first of three cycles, then the second, then the third. In the first two cycles choose as insertion vertices the vertices just before exiting, and end the walk at its entry into the third. At each insertion vertex choose a number of full laps of the same common length L, a multiple of all three cycle lengths. Inserting a total of j such blocks gives at least (j+1)(j+2)/2 different walks of one length, distinguished by exit times from the first two cycles.

Conversely, from any walk remove complete laps in each of the at most two cyclic components, leaving a simple path. The reduced path and the number of laps removed in each visited component determine the original walk. There are finitely many reduced paths from a fixed seed. For a fixed length n, the numbers of laps solve a linear equation with at most two variables and positive integer coefficients. It has at most n+1 solutions. The same proof with at most one reachable cycle per path characterizes bounded letter orbits: two cycles already give at least j+1 walks by distributing j blocks.

## The eventual form of the words

Restrict to the subgraph reachable from the two seeds. Write N for its number of vertices. Determine bounded letters by the one-cycle test. Each bounded letter has a finite word orbit, so iterate to find its eventual period and preperiod. Take p to be a common positive multiple of these periods and of the lengths of all cyclic components. Put h=σᵖ. Compute T so that hᵀ(d)=hᵀ⁺¹(d) for every bounded letter d. One can find T by iteration after p is fixed.

For any unbounded letter c in a cyclic component, h(c) has the form u c v with u and v made entirely of bounded letters. Indeed the only p-edge walk remaining in its component ends at c, and there is exactly one such walk. Any other endpoint d lies strictly downstream. If d were unbounded, a path starting there would visit two cyclic components, in addition to the component of c. Thus hᵀ⁺ˢ(c)=Uˢ C Vˢ for every s≥0, where U=hᵀ(u), C=hᵀ(c), V=hᵀ(v). The equality follows from hᵀ⁺ˢ(u)=U and hᵀ⁺ˢ(v)=V and induction on s.

Every unbounded letter in σᴰ(a) or σᴰ(b) for D≥N belongs to a cyclic component. A path of length D ending at an acyclic vertex d has already visited a cyclic component. From an unbounded d, two further cyclic components could be visited, contradicting the second test. This also handles acyclic letters that keep reappearing because they are emitted by a recurrent letter.

For each seed x and residue 0≤r<p expand the single finite word σᴺ⁺ʳ(x). At depth N+r+p(T+s), replace each bounded letter d in that word by the fixed word hᵀ(d). Replace each unbounded c by its corresponding Uˢ C Vˢ. The concatenation is the exact iterate for every s≥0, and all variable blocks in this one word use the same s. The remaining finitely many depths below N+pT give additional constant words. This produces the claimed finite list without presupposing nonerasing rules or a fixed-point seed.

## Comparing the prefix and suffix

Fix one family of words P(s) for a and one family Q(t) for b, each written as the resulting concatenation of constant words and powers of constant words. Their lengths are affine functions of their respective parameters. The predicate “position i carries letter c” is Presburger definable for each family, with positions numbered from zero. For a constant block list its finitely many positions. For a power Uˢ of a nonempty word with starting position A(s), impose A(s) ≤ i < A(s)+s|U| and use the residues of i−A(s) modulo the fixed positive integer |U| that carry c in U. Block starting positions are affine. Empty blocks can be deleted.

Ask whether there exist s,t and an integer ℓ with 1 ≤ ℓ ≤ |P(s)| and ℓ ≤ |Q(t)| such that, for every integer i with 0 ≤ i < ℓ, the letters at i in P(s) and |Q(t)|−ℓ+i in Q(t) agree. Express agreement by a disjunction over the finite alphabet. This is a sentence of Presburger arithmetic. Its decision procedure, followed over all pairs of families, decides the overlap problem on this class. Zero-length words automatically yield no witnesses.

This also gives a computable length bound for every positive instance of this class: after the existence decision, search for the smallest ℓ for which the displayed condition holds. The argument addresses cases of [MathOverflow 250290](https://mathoverflow.net/questions/250290) with both seeds unbounded and linear, in addition to the bounded-orbit case certified in the associated Lean proof. For background on D0L growth see [Cassaigne, Mauduit and Nicolas, *Asymptotic behavior of growth functions of D0L-systems*](https://arxiv.org/abs/0804.1327).
