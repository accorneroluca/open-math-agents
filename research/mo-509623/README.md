# Equal-diameter pieces from parallel cuts

Every convex polygon with interior, including every triangle, admits \(n\) positive-area pieces of equal diameter cut out by \(n-1\) parallel lines. Any projection taking distinct values at the polygon vertices works. There is a finite exact construction for algebraic input and an approximation algorithm polynomial in the number of vertices, the number of pieces and the number of requested precision digits.

Akopyan, Avvakumov and Karasev prove existence with equal areas as well, using a continuous functional on convex bodies. Here the areas are free and every cut has the same direction. [Original question](https://mathoverflow.net/questions/509623/to-find-an-algorithm-to-partition-a-given-convex-polygon-into-n-convex-pieces-al) · [Akopyan, Avvakumov and Karasev](https://arxiv.org/abs/1804.03057)

## Slabs and zero-width cuts

Choose a direction \(u\) such that the numbers \(u\cdot v\) at the \(m\) vertices are distinct. For instance, among the vectors \((1,k)\), at most \(\binom m2\) integer values of \(k\) are forbidden. The two boundary chains run from the unique minimum to the unique maximum. Parametrize a level by the total length traversed along **both** chains up to that level. After scaling the polygon to perimeter one this parameter \(s\) runs from 0 to 1. The endpoints of its chord move along the chains by at most \(|s-s'|\), and are piecewise affine in \(s\).

Write \(F(a,b)\) for the diameter of the polygon between levels \(a\le b\), including the diameter of the chord when \(a=b\). Inclusion makes \(F\) decrease weakly as \(a\) increases and increase weakly as \(b\) increases. Moreover,
\[
 |F(a,b)-F(a',b')|\le 2\max(|a-a'|,|b-b'|).
\]
Indeed, project any level in the first interval to the closest level in the second, and keep the same convex-combination coefficients of the two chord endpoints. Every point moves by at most the maximum on the right before the factor two. Applying the same argument in reverse bounds the Hausdorff distance, and then the diameter difference.

Let \(M=\max_s F(s,s)\). The extreme sections are points, so a maximizing chord \(PQ\) has positive length and lies at an interior level. At least one endpoint, say \(P\), belongs to the relative interior of an edge, because all vertex levels are distinct. For a sufficiently short nonzero displacement \(e\) along this edge, one of \(P+e,P-e\) is farther from \(Q\) than \(P\) is: the average of their squared distances is \(\|P-Q\|^2+\|e\|^2\). Given **any** partition by finitely many levels, including repeated cuts, choose \(e\) short enough that each of those two neighboring points lies in a slab containing the maximizing chord. Hence the largest slab diameter is strictly greater than \(M\).

On the compact simplex \(0=s_0\le\cdots\le s_n=1\), the maximum of the \(n\) slab diameters is continuous. Its minimum \(D_*\) consequently satisfies \(D_*>M\). This strict gap will exclude collapsed pieces in the exact construction.

## Shooting for a common diameter

For \(0<\tau\le1\) put \(G(a,b)=F(a,b)+\tau(b-a)\). At fixed \(a\) this increases at least at rate \(\tau\) in \(b\). For target \(d\), let \(T(a,d)\) be the unique \(b\) with \(G(a,b)=d\), clamped to \(a\) if \(d\le G(a,a)\), and to \(1\) if \(d\ge G(a,1)\). It is nondecreasing in both inputs: moving the left edge right can only delay the first hit. It is continuous as well. In fact, for \(K=1+2/\tau\),
\[
 |T(a,d)-T(a',d')|\le K|a-a'|+\tau^{-1}|d-d'|.
\]
To see this, extend the cost to the whole square as \(F(a,\max(a,b))+\tau(b-a)\). It increases at least at rate \(\tau\) in \(b\) and is \((2+\tau)\)-Lipschitz in \(a\). Its inverse in \(b\), clamped to \([0,1]\), has the displayed bounds. Taking the maximum with \(a\) gives \(T\) and preserves them.

Start at \(a_0(d)=0\), iterate \(a_j(d)=T(a_{j-1}(d),d)\) for \(j=1,\ldots,n-1\), and set
\[
 R(d)=G(a_{n-1}(d),1)-d .
\]
The residual is continuous and strictly decreasing, since its first term is nonincreasing. Also \(R(0)>0\) and \(R(2)\le0\). Its unique zero \(d_\tau>0\) gives an actual hit at every step. Indeed a shot reaching 1 before the final slab would force \(R(d_\tau)=-d_\tau\). A shot stalling at \(a<1\) would stay there, with \(G(a,1)>G(a,a)\ge d_\tau\). Both contradict \(R(d_\tau)=0\). The resulting \(n\) consecutive pieces all have regularized cost \(d_\tau\).

Take a convergent subsequence of these cut tuples as \(\tau\downarrow0\). The original diameters of the regularized pieces differ by at most \(\tau\), so continuity gives equal limiting diameter \(D\). By definition \(D\ge D_*>M\). A zero-width piece would have diameter at most \(M\); thus all limiting levels are strictly ordered. Every slab of strictly positive width has positive area. This also settles the triangle case for five pieces and for every other positive number.

## Computing the cuts

**Exact algebraic output.** For algebraic input coordinates use the integer direction above. Include unknown ordered projection levels and a common squared diameter. Each clipped polygon has vertices among the old vertices in the slab and the intersections of the two cutting lines with boundary edges. Within each choice of edge cells these candidate coordinates are affine functions of the unknown levels. Impose that all squared pair distances in each piece are at most the common value and at least one pair attains it. The diameter of a convex polygon is attained by a pair of vertices. These conditions, the edge-cell constraints and strict ordering give a finite semialgebraic system whose feasibility was proved above. Real algebraic sample-point computation returns exact cuts, for example as isolated real roots. The running time and root degrees of this exact construction may depend on \(m,n\).

**Approximation with polynomially many real arithmetic operations.** Given a desired additive diameter spread \(\epsilon\) in perimeter-one units, take \(0<\epsilon\le1\), \(\tau=\epsilon/4\). Each \(T(a,d)\) can be computed exactly using arithmetic, comparisons and quadratic roots. On each edge cell in \(b\) the vertices of the slab are fixed or affine in \(b\). The condition \(G(a,b)\le d\) means \(d-\tau(b-a)\ge0\) and every squared pair distance is at most \((d-\tau(b-a))^2\). Scan the \(O(m)\) cells, partitioning each at the roots of these \(O(m^2)\) polynomials of degree at most two and testing the resulting intervals and endpoints. The feasible set has right endpoint \(T(a,d)\); return \(a\) when the set is empty. This costs a polynomial in \(m\) per shot.

Each \(a_j(d)\), \(0\le j<n\), is \(C\)-Lipschitz in \(d\) with \(C=nK^n/\tau\), by the displayed inverse bound. Bisect \(R\) on \([0,2]\) until its zero is bracketed within \(\epsilon/(32(C+1))\), or use an exact zero encountered earlier. At any target in this bracket each computed level differs from its value at \(d_\tau\) by at most \(\epsilon/32\). Include endpoints \(a_0=0,a_n=1\) and replace all computed levels by
\[
       (1-\epsilon/32)a_j+(\epsilon/32)\,j/n .
\]
This makes the output strictly ordered and moves every level by at most another \(\epsilon/32\). By the diameter Lipschitz bound each output diameter differs from the corresponding exact regularized partition's **ordinary** diameter by at most \(\epsilon/8\). Those ordinary diameters already have spread at most \(\tau\), so the output spread is less than \(\epsilon\). Bisection uses \(O(n\log(1+1/\epsilon)+\log(n+1))\) iterations with at most \(n\) shots each. For tolerance \(\eta\,\mathrm{diam}(P)\) in original units take \(\epsilon=\eta\,\mathrm{diam}(P)/\mathrm{perimeter}(P)\); the perimeter is at most \(m\,\mathrm{diam}(P)\). This is a unit-cost real-arithmetic precision bound. Exact polynomial-time generation using a fixed bound on radical degree, as required by the [proposed Lean statement](https://github.com/lefttosolve2/open-math-agents/pull/162084), remains open here.

For example, take the acute triangle with vertices \((0,0),(5,0),(2,3)\). The four vertical cuts
\[
        x=1.6650358,\quad 1.9894056,\quad 2.1005939,\quad 2.8774874
\]
give five pieces, every diameter strictly between \(3.0016859\) and \(3.0016862\). These decimal fractions are exact input to the [Lean certificate](Shooting.lean), which checks squared distances between the clipped vertices. It also checks the intermediate-value argument for the shooting target, strict advancement and exact hitting under the stated clamping conditions, and the squared-distance inequality at a chord endpoint.
