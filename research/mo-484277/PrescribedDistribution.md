# Worst-case disk paths with a prescribed point distribution

Let $D$ be the closed unit disk, $|P|=n$, and $L(P)$ the length of the shortest open Hamiltonian path on $P$. Suppose the empirical probability measures of $P_n$ converge weakly to a specified probability measure $\mu$ on $D$. Write $f$ for the density of its absolutely continuous part with respect to ordinary area. Then

$$\limsup_{n\to\infty}L(P_n)/\sqrt n\ \le\ \beta\int_D \sqrt{f(x)}\,dx.$$

For **every** $\mu$ there exist distinct point sets with that weak limit for which the displayed inequality is an equality and the limit exists. Here $\beta$ is the planar **worst-case** unit-square traveling-salesman constant. Consequently the disk maximum is $(\beta\sqrt\pi+o(1))\sqrt n$, and every sequence asymptotic to the maximum converges in distribution to uniform area on the disk.

The existence of the worst-case unit-cube constant is due to Steele and Snyder, who used closed tours. Snyder and Steele also proved equidistribution for worst-case sets in the cube. We use the square theorem as input and give the sharp deterministic envelope for the prescribed disk distribution, including singular probabilities. Closing an open path in the disk costs at most 2, which has no effect on a square-root limit. [Steele and Snyder, worst-case growth](https://repository.upenn.edu/bitstreams/5f61f91d-3b24-4bed-bd73-96d4966ba5b4/download) · [Snyder and Steele, equidistribution](https://doi.org/10.1137/S0895480194262710)

## Upper bound

Use a square containing $D$ in its interior, tiled by a fixed finite grid of squares of side $h$. One may use translated nested dyadic grids on the plane and keep only cells meeting a fixed neighborhood of $D$. Choose the translation so that every grid line has $\mu$-mass zero at every level. With a fixed convention for shared boundaries, each cell count $n_j$ satisfies $n_j/n\to\mu(Q_j)$.

Join optimal closed tours of the nonempty cell sets by doubling the edges of a connecting tree between representative points and shortcutting an Euler circuit. The cost of this joining is bounded independently of $n$ at each fixed grid. By scaling the square theorem, the closed tour in cell $j$ is at most $h(\beta+o(1))\sqrt{n_j}$ if $n_j\to\infty$. The bound for bounded $n_j$ is $O_h(1)$. Equivalently, for any $\eta>0$ the bound $h(\beta+\eta)\sqrt{n_j}+O_{h,\eta}(1)$ holds for every $n_j$. Thus the upper limit is at most

$$\beta\sum_j\sqrt{|Q_j|\mu(Q_j)}.$$

As the mesh tends to zero this sum tends to $\int\sqrt f$. For the absolutely continuous part, use the $L^1$ convergence of the cell averages of $f$ (by approximation by continuous functions) and $|\sqrt u-\sqrt v|^2\le|u-v|$. For the singular part, choose a compact area-zero set carrying all but $\epsilon$ of its mass. Cells meeting that compact set have total area tending to zero. On them Cauchy–Schwarz bounds the sum by the square root of that total area times the square root of the total mass. On the other cells it is $O(\sqrt\epsilon)$. Subadditivity of the square root completes the upper bound.

## Attainment

We use the following planar patching inequality. For finitely many pairwise disjoint open squares $Q_j$ and finite configurations strictly inside them, any closed polygonal tour $T$ of the whole configuration satisfies

$$\sum_j\operatorname{TSP}(P\cap Q_j)\le |T|+\tfrac32\sum_j\operatorname{perim}(Q_j).$$

For one square, clip the tour to its interior and keep all pieces. If the tour stays entirely inside, this already suffices. Otherwise each piece meets the boundary at both ends. Add one traversal of the whole boundary to connect the pieces. Pair the ordered boundary endpoints by alternate intervening boundary arcs, taking the cheaper of the two matchings. Multiplicities are allowed, and the added matching costs at most half the perimeter. The resulting connected graph has all degrees even and visits all the inside points. An Euler circuit and shortcutting prove the inequality after summing, since the lengths inside disjoint interiors sum to at most $|T|$. Tangencies, common endpoints, and tour segments along the grid may equivalently be treated by an arbitrarily small perturbation of the square sides with the assigned points still strictly inside.

At fixed mesh, assign $n_j=n\mu(Q_j)+O_h(1)$ points to every cell, totaling $n$. In cells whose closures lie in the open disk, choose an almost worst-case configuration of $n_j$ points in the cell. Shrink infinitesimally toward its center if needed to place all points strictly inside. In the other cells approximate their mass by distinct disk points within distance $O(h)$ of the cell. Such points exist even for an atom on the boundary. For the length lower bound one may first ignore these other points, because adding points cannot shorten an optimal tour. The patching inequality applied to the interior configurations gives a lower limit at fixed mesh of at least

$$\beta\sum_{\overline Q_j\subset\mathrm{int}(D)}\sqrt{|Q_j|\mu(Q_j)}.$$

This sum has lower limit at least $\int_D\sqrt f$: the Cauchy–Schwarz inequality on each cell bounds its term below by $\int_{Q_j}\sqrt f$, and the omitted boundary strip has area tending to zero. For each successively finer grid choose an increasing threshold for $n$ after which the length bound has error at most the mesh level's reciprocal index and the total rounding error in the proportions tends to zero. Use these grids successively as $n$ increases. Every continuous test function then has integrals tending to its $\mu$ integral by uniform continuity, while the path length has the prescribed lower limit. The earlier upper bound completes the construction.

Finally $\int_D\sqrt f\le\sqrt{\pi\int_D f}\le\sqrt\pi$, with equality only if there is no singular mass and $f=1/\pi$ almost everywhere. Compactness of probability measures on $D$ gives the assertion for every asymptotically maximizing sequence.
