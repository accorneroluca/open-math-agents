# An exact exponential convergence rate for rotationally symmetric convex polygons

Let K be a compact convex planar body with nonempty interior and with a nonidentity rotation fixing K. Its area centroid c is the center of that rotation. In O'Rourke's [moving-centroid intersection process](https://mathoverflow.net/questions/265431/shape-rotate-intersect-repeat-disk-or-empty-set), the centroid stays at c because the initial symmetry commutes with every rotation about c and survives every intersection. Let r>0 be the centered inradius and D the closed disk of radius r about c. For independent uniform angles, almost surely

    d_H(Kₙ,D) = O(r n¹⁸ 4⁻ⁿ).

If K is a polygon, the exponential rate is exact:

    limₙ d_H(Kₙ,D)^(1/n) = 1/4.

The same upper bound applies starting from any fixed-center convex phase, including a nondegenerate lens reached by the nonsymmetric examples in [Survival.md](Survival.md).

## Random subset sums of angles

Use the circle ℝ/ℤ in units of one turn. After n intersections about a fixed c, Kₙ is the intersection of rotations of K by all subset sums of the n input angles. This follows by induction from the recursion. Write Sₙ for those at most 2ⁿ directions. For any two different nonempty subsets, their sums are independent and uniform. Their two indicator rows have a two-column minor with determinant ±1: use an index belonging to only one set and an index belonging to the other set. Conditioning on the remaining angles, the selected two coordinates give the uniform measure on the two-dimensional torus.

We prove that the greatest gap between consecutive directions of Sₙ is at most 2n⁹2⁻ⁿ for all sufficiently large n almost surely. Set ℓ=n⁹2⁻ⁿ, k=⌈2 log₂ n⌉ and m=n−k, taking n sufficiently large. For fixed ℓ define Uᵢ as the set of starts x such that the arc [x,x+ℓ] contains no point of Sᵢ, and write uᵢ for its circular measure. At each fixed x, the number of hits by the 2ᵐ−1 nonempty subset sums has mean (2ᵐ−1)ℓ and variance at most that mean. Chebyshev's inequality, then integration over x, give E uₘ ≤ 1/((2ᵐ−1)ℓ) = O(n⁻⁷). Thus except with probability O(n⁻³), uₘ≤n⁻⁴.

When a new independent angle θ is added, Sᵢ₊₁=Sᵢ∪(Sᵢ+θ) and hence Uᵢ₊₁=Uᵢ∩(Uᵢ+θ). Conditional on the previous angles, E uᵢ₊₁=uᵢ² by Fubini and translation invariance. If uᵢ>0, the conditional probability of uᵢ₊₁>uᵢ^(3/2) is at most √uᵢ. If uᵢ=0 there is no failure. Starting at uₘ≤n⁻⁴, the probability of any failure in the last k steps is at most k n⁻². On success

    uₙ ≤ n^(−4(3/2)ᵏ) < ℓ

for all sufficiently large n, since 2 log₂(3/2)>1. A gap longer than 2ℓ would give a set of missed starts with measure greater than ℓ. The exceptional probabilities O(n⁻³ + n⁻² log n) are summable. The first Borel–Cantelli lemma gives the asserted almost-sure bound. The deterministic lower bound on the greatest gap is 2⁻ⁿ because Sₙ has at most 2ⁿ points. Related covering questions for subset sums in finite abelian groups go back to Erdős and Rényi; see [Ma and Tang, *An Erdős problem on random subset sums in finite abelian groups*](https://arxiv.org/abs/2602.05768).

## From angular gaps to Hausdorff distance

There exists a supporting line of K at distance exactly r from c, since the support function has minimum r. Each rotated copy supplies the corresponding rotated supporting half-plane. If the largest gap between their outward normal directions is G radians, every ray makes angle at most G/2 with some such normal. Hence for G<π we have

    D ⊆ Kₙ ⊆ closedBall(c, r sec(G/2)).

Since sec(t)−1=O(t²) near zero, the gap bound proves the stated upper estimate. The inclusion of D at every step also keeps the centroid defined.

For a polygon with d edges the intersection Kₙ has at most d·2ⁿ bounding half-planes, each at distance at least r from c. The normals have a gap of at least 2π/(d·2ⁿ). In the direction bisecting the largest gap the intersection extends at least to distance r sec(π/(d·2ⁿ)): every bounding normal makes at least π/(d·2ⁿ) with that ray. Consequently d_H(Kₙ,D)≥r(sec(π/(d·2ⁿ))−1), a constant times 4⁻ⁿ for large n. Together with the upper estimate this proves the exact nth-root limit.
