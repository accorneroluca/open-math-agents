# Convex examples for moving-centroid rotation

The moving-centroid question asks whether *every* convex body converges almost surely to a positive-radius disk. The following two classes give positive-radius conclusions without assuming a global symmetry. The first has a centroid jump on an event whose probability tends to one. The second has a fixed centroid on every path.

## A convex trapezoid whose centroid moves

For L>7/2 let K be the trapezoid

    −1 ≤ y ≤ 1,      |x−y| ≤ L(2+y).

Its horizontal slices have width 2L(2+y) and midpoint x=y. Hence the centroid is c=(1/6,1/6). Its only parallel side pair is horizontal, with unequal side lengths and unequal horizontal midpoints. A reflection preserving K would have to fix both horizontal sides, and no vertical mirror line can bisect both. Likewise K has no nonidentity rotational symmetry.

Take c as origin. In the new coordinates the containing horizontal strip S is −7/6 ≤ y ≤ 5/6. Whenever z=(x,y)∈S satisfies |x|≤L−7/6, it belongs to K: in the unshifted coordinates the quantity x−y is unchanged and |x−y|≤L, while L(2+y_old)≥L.

In the intersection S∩Rotθ(S), both |y| and |−x sin θ+y cos θ| are at most 7/6. Thus |x|≤(7/3)/|sin θ|. The identical bound holds for the horizontal coordinate in the rotated frame. Consequently, if

    |sin θ| > (7/3)/(L−7/6),

then K∩Rotθ(K)=S∩Rotθ(S), a parallelogram. Its centroid m is the intersection of the two strip midlines. In particular its y-coordinate in the centered frame is −1/6, so the centroid has genuinely moved. All four faces are at distance exactly 1 from m. Central symmetry persists under the subsequent iterations, and density of the uniform tail angles gives the final disk of radius 1 about m.

The probability of this certified event is

    1 − (2/π) arcsin((7/3)/(L−7/6)).

It tends to one as L tends to infinity. The behavior on the complementary angles is not needed for this lower bound. On the displayed event, the subsequent Hausdorff error has exact exponential rate 1/4 by [the polygon rate estimate](ConvergenceRate.md).

## A layerwise symmetry criterion with probability one

Assume a compact convex body K contains c in its interior. For almost every radius ρ, suppose its angular fiber at distance ρ from c is invariant under some nonidentity rotation about c. The allowed rotation may depend on ρ. The integral of the unit direction over each such fiber is zero because that integral vector is fixed by the nonidentity rotation. Polar integration gives centroid c.

At any step with center c, the new fiber is the intersection of a fiber and a rotated copy of itself. Both remain invariant under that radius's same rotation. The centered inball persists. By induction the area is positive and the centroid is c at every step. Almost surely the limit is the positive-radius centered inball, since the angles are dense and every rotated original body contains the limit. The bound in [ConvergenceRate.md](ConvergenceRate.md) also applies.

Smooth strictly convex examples can have trivial isometry group. Construct a smooth radial excess f≥0 on the unit circle as follows. Around the six directions jπ/3 put disjoint copies of a smooth bump with maximum 1 attained on a small plateau. Add two weaker, disjoint antipodal bumps of maximum 1/2 at generic angles, choosing their pair to have no common nonidentity symmetry with the equilateral triple at directions 0,2π/3,4π/3. In the interiors of the plateaus at those three directions add three identical smooth bumps with unique maximum. All these supports may be chosen so small that they meet only as specified.

For every level s≤1 the set {f≥s} is antipodally symmetric, because raising points already on a plateau of height 1 does not change it. For s>1 the set has threefold symmetry. The global maxima fix the set of three equilateral directions; the weaker bumps rule out each nonidentity isometry of that triple. The body with radial function 1+λf, for λ>0 small, is strictly convex: the numerator ρ²+2(ρ′)²−ρρ″ of its boundary curvature is uniformly close to 1. Its angular fibers satisfy the criterion. Every body symmetry would fix its centroid and hence give a symmetry of f, so this is a strictly convex almost-sure example with no global rotational or reflection symmetry.

## Near disks that reach their exact disk in one rotation

Let K be convex with area centroid c and let D=B(c,r) be any centered disk of positive radius contained in K. Define E to be the set of angles in which K extends strictly beyond D. The first intersection is exactly D if and only if θ is outside the circle difference set E−E. Indeed, the radial intervals of K and its rotated copy both reach strictly past r in a given direction precisely when that direction belongs to E and E+θ. Thus the probability of reaching this disk on the first step is exactly 1−|E−E|/(2π), where the bars denote angular length. This gives a lower bound for eventual positive-disk probability depending only on the locations of the outward protrusions.

The bound can tend to one for smooth strictly convex bodies with no Euclidean symmetry and a positive probability of an actual centroid shift. Place three directions at α₁=0, α₂=2π/3 and α₃=17π/12, so their successive angular gaps are 120°, 135° and 105°. These unit vectors surround zero. Choose positive aᵢ with Σaᵢ exp(iαᵢ)=0, for instance the sines of the respective opposite gaps. Let b≥0 be a smooth even angular function supported on [−η,η] and positive in its interior. In polar coordinates put

    ρ(φ)³ = 1 + λ Σᵢ aᵢ b(φ−αᵢ).

The first moment is proportional to the first angular Fourier coefficient of ρ³ and hence vanishes. For each fixed sufficiently small η, choosing λ>0 small gives positive boundary curvature, since ρ is then C²-close to one. The body can be arbitrarily close to the unit disk. An isometry preserving K fixes its centroid and permutes the three angular arcs. Their unequal successive gaps exclude all nonidentity rotations and reflections. All portions outside the unit disk lie over those three open arcs. Their nine pairwise difference arcs have length at most 4η each, so the first rotation gives the exact unit disk with probability at least 1−18η/π.

For sufficiently small η, the six nonzero ordered differences of the three centers have disjoint η-neighborhoods and are separated from zero. Near any one such difference, just one pair of arcs overlaps and the first intersection has a strictly positive outward bump there. Its excess area has positive projection on the central direction of that overlap, so the new centroid moves. This set of angles has positive probability.
