# How large can an admissible tuple with bounded consecutive gaps be?

Let $C(n)$ be the largest cardinality of an admissible integer tuple with adjacent gaps at most $2n$, and $S(n)$ its largest possible span, the last element minus the first. These are [OEIS A399821](https://oeis.org/A399821) and [A399292](https://oeis.org/A399292). Admissible means missing a residue class for each prime. Write $L_j$ for the $j$-fold iterated natural logarithm and $\gamma$ for Euler's constant.

The following are unconditional bounds for the deterministic extremal problems:

$$
\liminf_{n\to\infty}
\frac{\log C(n)}{\sqrt{n L_2(n)/\log n}}\ \ge\ 4,
\qquad
\log S(n)\ \ll\ \frac{n L_2(n)^2}{(\log n)^2 L_3(n)} .
$$

The same bounds hold for either logarithm, since $C(n)-1\le S(n)\le2n(C(n)-1)$. In particular both sequences grow faster than every polynomial and more slowly than $\exp(\epsilon n)$ for every fixed $\epsilon>0$. No assertion on the occurrence of such tuples as strings of primes is required. The inputs are earlier sieve theorems; the two transfers to bounded-gap admissible tuples are given below.

The [multi-stage construction](Alteration.md) proves the stated constant 4 by protecting survivors in rare short windows. The following independent argument obtains the smaller constant $2e^{-\gamma/2}$ directly from the published global gap bound.

## Extracting a genuine admissible tuple from a random sifted set

Put $a=e^{-\gamma}$ and $\xi=2a$. In the Banks–Ford–Tao model, one residue $a_p$ is drawn independently for each prime $p$. A point $t$ in the model set avoids all these residues through a cutoff $z(t)\sim t^a$. Take a realization satisfying their almost-sure bounds for all sufficiently large $X$. Their maximum-gap bound, for any $\epsilon>0$, is

$$G(X)\le (\xi+\epsilon)\frac{(\log X)^2 L_2(X)}{2 L_3(X)}.$$

The definition of $G$ controls empty intervals in $[1,X]$, including its end portions. Alternatively their counting theorem on $[X/4,X/2]$ and $[3X/4,X]$ supplies points on both sides of the short interval used below. [Banks, Ford and Tao, equations (1.7), (1.15) and Theorem 1.4](https://arxiv.org/pdf/1908.08613)

In $[X/2, X/2+\lfloor z(X/2)/2\rfloor]$, take all model points. Their cardinality is less than $z(X/2)$ for large $X$. Every prime up to their cardinality has been sieved with the same omitted class at every one of these points, since the cutoff is nondecreasing. All larger prime moduli automatically have a missing class. This finite set is therefore an actual admissible tuple. Its consecutive gaps are at most $G(X)+1$ (the harmless extra one allows the empty-interval convention). Its size is at least a constant times $X^a/(G(X)+1)$ by partition into intervals or by summing the gaps.

Take $\log X=c\sqrt{n L_2(n)/\log n}$ with $0<c<\sqrt{8/\xi}$. Since $L_2(X)\sim(\log n)/2$ and $L_3(X)\sim L_2(n)$, the bound is at most $(\xi+\epsilon)(c^2/4+o(1))n<2n-1$ for small enough $\epsilon$. The tuple can therefore be used in $C(n)$. Its logarithmic size is at least $(a-o(1))\log X$. Letting $c$ approach $\sqrt{8/\xi}$ gives $a\sqrt{8/\xi}=2e^{-\gamma/2}$. The random set is used to prove existence, independently of any comparison with actual primes.

## A barrier for every choice of omitted classes

Fix one omitted class $r_p$ for each prime. We show that every interval of length $\exp(O(x))$ contains $H$ consecutive integers in their union, where for an absolute $\eta>0$,

$$H=\left\lfloor\eta x(\log x)^2 L_3(x)/L_2(x)^2\right\rfloor.$$

The short-translate sieve of *Improved long gaps between primes* supplies two ingredients. First, for the primes $p\le x$ there is a choice of classes $b_p$ covering all but at most $\delta x$ positions of $[1,H]$. This is the small-prime construction in its Section 3, with $\eta$ chosen small enough. Second, put $Q=\prod_{p\le x}p$. For the auxiliary primes of its Section 4, all exceeding $H$ and coprime to $Q$, prescribe an arbitrary, distinct residue $u_{p,i}$ for each of $k\le\delta x$ indices $i$. There exists $0\le t<\exp(x)$ such that for every $i$ there is some auxiliary prime with $t\equiv u_{p,i}\pmod p$. The second assertion is the general simultaneous-roots lemma in the accompanying formalization. Its quantifier over the whole family of injective maps is essential here. [Small-prime construction, Section 3](https://cdn.openai.com/pdf/51126fac-1b68-4128-9666-c908bcc16033/long_gaps.pdf) · [Lean source, declaration `eventually_simultaneous_roots`](https://github.com/openai/LongGapsBetweenPrimes/blob/master/LongGapsBetweenPrimes.lean)

For any starting integer $v$, choose $0\le d<Q$ by the Chinese remainder theorem with $v+d\equiv r_p-b_p\pmod p$ for $p\le x$. All the small-prime-covered positions $s$ continue to be covered at $v+d+Qt+s$. For the remaining positions $s_i$, prescribe to each auxiliary prime

$$u_{p,i}=Q^{-1}(r_p-v-d-s_i)\pmod p.$$

These are distinct for fixed $p$ since the $s_i$ are distinct in $[1,H]$ and $p>H$. The simultaneous-roots lemma now chooses one $t$ that covers every remaining position. The case of no remaining positions needs only $t=0$. Thus the whole block $v+d+Qt+[1,H]$ is excluded. Its end is within $Q(1+\exp x)+H=\exp((2+o(1))x)$ of $v$ by the prime number theorem.

Apply this to the omitted classes of a bounded-gap tuple, with $v$ its first point. If its span exceeds the displayed bound, it must cross a block of at least $H$ entirely missing positions and hence have a gap of at least $H+1$. Taking $x$ a sufficiently large constant times $n L_2(n)^2/((\log n)^2 L_3(n))$ ensures $H\ge2n$. This gives the claimed span bound. A long gap between actual primes alone would not give this conclusion: the simultaneous-roots lemma makes the barrier uniform over the tuple's arbitrary omitted classes.
