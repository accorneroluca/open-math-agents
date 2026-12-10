# A smallest distributive lattice for the Monster

Let $X$ be the Monster's conjugacy class of $2A$ involutions. Join $x,y\in X$ when $xy$ is again in $2A$, and write $N(x)$ for the neighbors of $x$. Form a poset $P$ with a lower and an upper copy of $X$. Its only strict comparisons are $x_{\rm lo}<y_{\rm hi}$ when $xy$ lies **outside** $2A$, including when $x=y$.

The lattice of order ideals of $P$ is the unique smallest distributive lattice with automorphism group the Monster, up to isomorphism. Its exact order is the following finite integer, where the empty intersection means $X$:

$$
\boxed{\displaystyle \sum_{S\subseteq X} 2^{\,|\bigcap_{x\in S}N(x)|}.}
$$

The formula uses one fixed graph defined by the Monster multiplication table. For each lower part $S$ of an antichain, the upper part can be any subset of the displayed intersection. Antichains and ideals are equinumerous by taking maximal elements. The source comments already suggest using $2A$ involutions and triples; the construction here uses two copies of the involutions. [Original question and comments](https://mathoverflow.net/questions/369606)

## The group data

Put $n=97\,239\,461\,142\,009\,186\,000$, $d=27\,143\,910\,000$ and $D=11\,707\,448\,673\,375$. The Monster has a unique conjugacy class of largest proper subgroups, of shape $2.\mathbb B$. These are the $2A$ centralizers and have index $n$. Consequently every non-singleton transitive Monster set has at least $n$ points, and at size $n$ it is equivariantly isomorphic to $X$. Indeed a subgroup of minimum index is maximal. The maximal-subgroup list has only one class of the required size. [ATLAS subgroup orders](https://brauer.maths.qmul.ac.uk/Atlas/spor/M/) · [Dietrich, Lee and Popiel, complete maximal-subgroup classification](https://arxiv.org/abs/2304.14646)

There are nine orbits on $X\times X$, called orbitals. The number of choices of $y$ for a fixed $x$ is $1$ in the diagonal orbital, $d$ in the $2A$ adjacency orbital, and at least $D$ in each of the other seven. The adjacency matrix $A$ is symmetric since $yx=(xy)^{-1}$. Its nine distinct eigenvalues, in the published ordering, are

$$
27143910000,\ 2887650000,\ 468855000,\ 236547000,\ 41967000,\
13224600,\ 2693304,\ 70200,\ -81000.
$$

The first row of Norton's orbital table gives the subdegrees, and column $O_2$ gives these eigenvalues. The product class and subdegree are paired explicitly in Table 1 of the Monster character-table verification. [Norton data in Müller's endomorphism-ring database](https://www.math.rwth-aachen.de/~mfer/data/M/M_1.pdf#page=1) · [Breuer, Magaard and Wilson, Table 1](https://www.math.rwth-aachen.de/~Thomas.Breuer/ctbllib/doc/ctblm.pdf#page=5)

## Why the automorphism group is exactly the Monster

The lower and upper levels of $P$ are intrinsic, since each element has a comparison to its opposite copy. An order automorphism induces permutation matrices $U,V$ on the levels preserving the missing comparisons, so $UAV^{\mathsf T}=A$. In particular $UA^2U^{\mathsf T}=A^2$.

The algebra of real matrices commuting with the Monster action on $X$ consists exactly of matrices constant on each orbital, so its dimension is nine. The nine eigenvalues of $A$ have distinct squares. Consequently $\mathbb R[A^2]$ already has dimension nine and equals that algebra. Hence $U$ commutes with every individual orbital indicator matrix. The Monster is totally two-closed, so a permutation preserving every orbital in this faithful action belongs to the Monster. Such a $U$ commutes with $A$, which is invertible because its nine eigenvalues are nonzero. The original matrix identity then gives $V=U$. Conversely every diagonal Monster permutation acts on $P$. The ideal lattice has the same automorphisms, since its nonzero join-irreducibles are precisely the principal ideals. [Arezoomand, Iranmanesh, Praeger and Tracey, Theorem 1.1](https://arxiv.org/pdf/2111.02253)

## Why no smaller lattice works

Write $b=2^{n+1}-1$ for the number of antichains confined to one of the two levels, counting the empty antichain once. Every mixed antichain is an ordered pair of nonempty subsets $(S,T)$ forming a complete bipartite subgraph of the sparse adjacency graph. Pick an ordered edge $(x,y)$ with $x\in S$ and $y\in T$. Then $S\subseteq N(y)$ and $T\subseteq N(x)$. Thus the number of mixed choices is at most $E=nd\,4^d$. Since $n<2^{67}$ and $d<2^{35}$,

$$
E<2^{2d+102}<2^D-1<2^n-1.
$$

Now let $Q$ be the poset of nonzero join-irreducibles of any finite distributive lattice with automorphism group the Monster. By Birkhoff representation, its antichain count is the lattice order. Each group orbit is an antichain, since height in a finite poset is invariant and increases strictly at every comparison.

There must be at least two non-singleton orbits. With just one orbit $Y$, every other point is fixed and its order relation to $Y$ is uniform by transitivity. Therefore every permutation of $Y$ would extend to an automorphism. The action of the simple Monster on $Y$ is faithful, but the full symmetric group on $|Y|\ge n$ points is not simple. With no non-singleton orbit the group would be trivial.

Three non-singleton orbits, or two with one larger than $n$, would already yield at least $3\cdot2^n-2$ antichains supported on individual orbits. This exceeds $b+E$. Thus a minimizing $Q$ has exactly two moving orbits, both of size $n$; other points, if any, are fixed. Identify both moving orbits equivariantly with $X$. Height permits cross-comparisons in at most one direction. Between the two copies the set of incomparable pairs is a union of orbitals.

* If it contains an orbital of subdegree at least $D$, one specified lower vertex and the nonempty subsets of its incomparable upper neighbors already give at least $2^D-1>E$ mixed antichains.
* If it contains neither the $2A$ orbital nor a larger one, the incomparable relation is empty or diagonal. Every simultaneous permutation of $X$ preserves it, and extends by the identity on all fixed points, whose relations to either orbit are uniform. This would give extra automorphisms.
* Otherwise the incomparable relation contains the $2A$ orbital. Every antichain of $P$ is then also an antichain of $Q$. An additional incomparable pair supplies a new two-element antichain, and any fixed point supplies a new singleton.

Equality therefore requires exactly the stated missing comparisons and no fixed points. Reversing the two levels gives an isomorphic poset because the graph is symmetric. This proves both optimality and uniqueness.

The minimum has **29,271,994,565,946,893,183 decimal digits**. The graph has an edge, so at least one mixed antichain exists. The bounds above give $2^{n+1}\le m<(5/4)2^{n+1}$ since $E<2^{n-1}$. Putting $h=29\,271\,994\,565\,946\,893\,182$, one obtains $h+0.846278<(n+1)\log_{10}2<h+0.846280$, while $\log_{10}(5/4)<0.1$ since $(5/4)^{10}<10$. To check the decimal bounds with rational arithmetic, use $\log 10=3\log 2+\log(5/4)$ and approximate $\log((1+t)/(1-t))$ by $2\sum_{j=0}^{39}t^{2j+1}/(2j+1)$ for $t=1/3,1/9$. Each truncation underestimates the logarithm by less than $2t^{81}/(81(1-t^2))$.

The [Lean certificate](MonsterCounts.lean) checks the general antichain count, the bound for mixed antichains, incomparability of distinct automorphic points, and the spectral and numerical tests used here. The Monster group facts enter through the cited references.

The companion Lean statement specifies the Monster as a finite simple group of its order. Its order uniquely identifies it in the finite simple group classification. [Garge, *On the order of finite semisimple groups*, introduction](https://arxiv.org/abs/math/0409452)
