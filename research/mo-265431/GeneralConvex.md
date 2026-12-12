# Every convex starting body has recurrent nearly circular iterates

Let K₀ be any compact convex planar body with nonempty interior. At each step intersect Kₙ with an independent uniform rotation of Kₙ about its area centroid cₙ. Let rₙ and Rₙ be the inner and outer radii measured from cₙ. Every finite step has positive interior, since a ball about the old centroid survives that step.

For every ε>0 there is a constant pε>0, independent of K₀, such that almost surely

    liminf_{N→∞} (1/N) · #{1≤n≤N : Rₙ/rₙ ≤ 1+ε} ≥ pε.

In particular there is almost surely a subsequence of (Kₙ−cₙ)/rₙ converging to the closed unit disk in Hausdorff distance. The assertion concerns normalized shapes and applies even if the nested sets were to collapse to a point. Whether all convex starting bodies have positive limiting radius remains open in the original [MathOverflow question](https://mathoverflow.net/questions/265431/shape-rotate-intersect-repeat-disk-or-empty-set).

## One rotation controls the aspect ratio

If a convex body's coordinate in a unit direction ranges over [a,b], its centroid's coordinate lies in the middle third [a+(b−a)/3,a+2(b−a)/3]. For a uniform point of the body let Y be its coordinate in units of b−a, starting at a. The homothety of ratio s about a point at the low end preserves membership in the body and sends its whole area into {Y≤s}. Hence P(Y≤s)≥s² and integrating gives E Y≤2/3. The lower bound follows by reversing the direction. If w is the minimum width of the body, a ball of radius w/3 about its centroid therefore lies inside.

Center the coordinates at the centroid and rotate the frame so that a narrowest enclosing slab is horizontal. Its points satisfy |y|≤w. A point of the next intersection satisfies both |y|≤w and |−x sinθ+y cosθ|≤w. If |sinθ|≥1/2, then |x|≤4w. The new body is contained in the ball of radius 5w about the old centroid and contains the centered ball of radius w/3. Its minimum width is at least 2w/3. At its new centroid its inner radius is at least 2w/9, and its outer radius is at most 10w. After centering and rescaling by its centered inradius the new body therefore belongs to the family

    𝒦 = {K : B(0,1) ⊆ K ⊆ B(0,45), centroid(K)=0, centered inradius(K)=1}.

Here and below B denotes a closed ball.

## Uniform control over a finite sequence of angles

The family 𝒦 is compact in Hausdorff distance. For example, the support functions on the unit circle are uniformly bounded and 45-Lipschitz; uniform support-function convergence is Hausdorff convergence of convex bodies. The unit inner ball persists in any limit. Centroids converge by dominated convergence of the indicators off the limiting body's boundary, which has zero area. Its centered inradius is the minimum of the support function.

On convex bodies with positive interior, one step of the process depends continuously on both the body's Hausdorff position and the rotation angle. Both factors in the intersection converge by centroid and rotation continuity. Their limits share an inner ball. To see the lower inclusion for the intersections, center at that ball of radius r>0 and let d<r be a bound on the two Hausdorff errors. Every point z of the limiting intersection has (1−d/r)z in both approximating sets, by the support-function inequalities. The upper inclusion in the limit follows from closedness and boundedness. This proves continuity and also applies at every stage of a finite iteration.

Now start at K∈𝒦 and prescribe the angles π, π/2, …, 2π/2ᴶ. The first intersection is centrally symmetric about zero, so all later centroids stay at zero. The final body is the intersection of K rotated through all multiples of 2π/2ᴶ. Its centered inradius is exactly one. Rotating an original supporting line at distance one through those directions gives outer radius at most sec(π/2ᴶ). Choose J so that this is less than 1+ε/2.

By compactness of 𝒦 and continuity of the finite iteration and its final centered radii, there are common open intervals about these J angles such that every K∈𝒦 and every choice within the intervals gives final ratio ≤1+ε and final inner radius ≥1/2. This also shows that a successful block preserves at least w/9 of absolute radius, where w was the minimum width immediately before the initial aspect-ratio step.

Partition time into disjoint blocks of J+1 angles. The event that the first angle satisfies |sinθ|≥1/2 and the following J angles are in the specified intervals has a fixed positive probability Pε, regardless of the initial body or the past. The block events are independent, and every successful block ends at a qualifying time because centering and positive uniform scaling commute with the process. By the strong law, the lower frequency among all times is at least Pε/(J+1). Apply the conclusion for ε=1,1/2,1/3,… simultaneously and use inclusions between the two centered balls to obtain the Hausdorff subsequence claim.

## A local probability bound would settle the convex conjecture

Let h(K) denote the probability that the limiting intersection has positive area. Write D for the unit disk. The following two assertions are equivalent.

1. Every convex starting body has h(K)=1.
2. There are ε,p>0 such that h(K)≥p for every convex K with centroid zero and D⊆K⊆(1+ε)D.

Condition 1 directly implies condition 2. For the other implication let E be the positive-area event from any convex starting body, and let ℱₙ record the angles through time n. Its conditional probabilities satisfy P(E|ℱₙ)=h(Kₙ) by independence of later angles. The event is measurable in the whole angle sequence, since it is determined by the limit of the areas of finite intersections. Thus the bounded martingale h(Kₙ) converges almost surely to the indicator of E. Similarities preserve h. Along the infinitely many times supplied by the theorem for ε, the normalized body lies in the prescribed disk neighborhood and h(Kₙ)≥p. Its limit is therefore one almost surely.

In particular, if some convex starting body has positive probability of collapsing, then for every ε,η>0 there exists a convex K with centroid zero and D⊆K⊆(1+ε)D whose probability of retaining positive area is less than η. To obtain it, follow a collapsing realization along which both the martingale convergence and the recurrence hold. At sufficiently late qualifying times its normalized body works. Since h(D)=1, even lower semicontinuity of h at the single shape D would suffice for the conjecture.

## The centroid path has finite expected length

Write Aₙ and dₙ for area and diameter. Every starting convex body satisfies

    E Σₙ |cₙ₊₁−cₙ| ≤ 2√40 · √A₀ + 3d₀.

In particular the sequence of centers converges with finite total variation almost surely, including on any paths on which the limiting disk has radius zero. The same bound in terms of Aₙ,dₙ holds conditionally for the remainder of the path after time n. This differs from general nested sequences of planar convex sets, whose centroid paths can be arbitrarily long even inside a fixed ball. [Bansal, Böhm, Eliáš, Koumoutsos and Umboh, *Nested Convex Bodies are Chaseable*, §4](https://arxiv.org/abs/1707.05527).

Suppress time subscripts, and denote next-step quantities by primes. For a strict area decrease, decompose the old uniform measure over the retained part and its complement. The old centroid is the convex combination of c′ and the removed part's centroid, with complementary weight 1−A′/A. Both conditional centroids lie in the old convex body, so

    |c′−c| ≤ d(1−A′/A) ≤ 2d(√A−√A′)/√A.

The bound also holds when A′=A. If d≤√40·√A, charge the distance to 2√40(√A−√A′).

If d>√40·√A, choose a diameter segment. The triangles joining it to points extreme in either perpendicular direction lie in the body and have disjoint interiors. Their total area is half d times the breadth perpendicular to the segment. Hence the minimum width w satisfies w≤2A/d. On the event |sinθ|≥1/2, of probability 2/3, the intersecting-slab bound above gives d′≤10w≤20A/d<d/2. Diameter always decreases weakly, so E[d−d′|K]≥d/3. In this case bound the conditional expected movement by d≤3E[d−d′|K]. Summing these bounds for both cases and using monotone convergence proves the assertion.
