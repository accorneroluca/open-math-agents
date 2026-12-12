# Tuning the probability of disk formation under centroid rotations

For the moving-centroid process of [Joseph O'Rourke, MathOverflow 265431](https://mathoverflow.net/questions/265431/shape-rotate-intersect-repeat-disk-or-empty-set), the following holds for independent uniform angles. For every p strictly between 0 and 1 and every ε>0 there is a compact simply connected planar region, the closure of a bounded simply connected domain with piecewise smooth boundary, whose centroid lies outside the region and for which

* the probability of convergence to a disk of positive radius is between p−ε and p, and
* the probability of extinction at the very first step is 1−p.

On the event certifying the lower probability, the centroid moves at the first step, and the final radius can be calculated from the first angle. The construction gives a geometric test that works for other shapes as well.

## A radial-slice criterion

Use the initial area centroid as the origin. Write D for a closed disk of radius R with center u, with 0<R<d=|u|. Suppose the region S agrees with D at all radii below b. At every radius r≥b suppose the angular fiber of S∪D is contained in some arc of width 2η<π. The location of this arc may vary with r. For a first angle θ let X∈[0,π] be its distance from zero modulo 2π. This variable is uniform on [0,π].

If X>2η, then S∩Rotθ(S)=D∩Rotθ(D). At a radius above b both intersections are empty, because the two copies of the fiber lie in disjoint arcs. At smaller radii they agree by assumption. If X<α=2 arcsin(R/d), the two disks intersect in a lens with nonempty interior. The lens is centrally symmetric about m=(u+Rotθ(u))/2, which is its area centroid. Its largest disk centered at m has radius R−d sin(X/2)>0. If X>α, the two disks are disjoint.

Central symmetry about m persists at every subsequent step because rotations about m commute with the half-turn about m. Each subsequent region contains that centered disk, has finite positive area and still has centroid m. Almost surely the subsequent angles are dense modulo 2π. The limit lies in every rotation of the original lens about m: the jth intersection is contained in that angle's rotation of the lens, and the lens is closed. Their common intersection is exactly the stated disk. This proves positive-disk convergence when 2η<X<α. Boundary angles have probability zero.

For the explicit regions below S contains D. Consequently when X<α the first intersection is always nonempty, including X≤2η. Choosing 2η<α gives first-step extinction probability exactly 1−α/π and eventual positive-disk probability between (α−2η)/π and α/π. At every certified lens angle m differs from 0, since X<α<π.

## A simply connected region satisfying the criterion

Choose d=1, u=1 on the real axis, α=πp and R=sin(α/2). Take 0<2η<min(α,πε). Near the farthest point 1+R of D, all the disk's angular fibers lie in [−η,η]. Choose b<1+R sufficiently close to 1+R that this holds for every r≥b. Choose B>1+R and join to D the polar rectangle b≤r≤B, |arg z|≤η. Denote the union by S₀. It is symmetric about the real axis and its unnormalized first moment M=∫_{S₀} z dA is real and strictly positive, since S₀ lies in the open right half-plane.

Continue the rectangle beyond B as a spiral of the same angular width. Use t=(r³−B³)/3 and set the central angle to φ(t), starting at zero. Let φ increase linearly at unit speed from 0 to π, stay at π for time M/(2sin η), then increase linearly at unit speed from π to 2π and stop there. At each such radius keep precisely the angles in [φ(t)−η,φ(t)+η], modulo 2π. The two increasing pieces together integrate one complete turn. The first moment of the addition equals

    ∫ r² dr ∫_{φ−η}^{φ+η} exp(iθ) dθ
        = 2 sin η ∫ exp(iφ(t)) dt = −M.

Thus the total centroid is exactly 0. The region avoids 0 because the disk and appendage are bounded away from it. Its radial fibers above b satisfy the narrow-arc condition, even where the disk and rectangle overlap. It contains D and agrees with D below b.

The appendage is a polar rectangle continuously twisted as a function of radius. Its interior meets the interior of D in a connected contractible cap: on every radius of the overlap the angular slice is a single interval centered on the positive real axis, and its radial projection is an interval. Their union has simply connected interior by the union theorem for simply connected open sets, or by contracting the cap and the rectangle along these slices. Adding the outer twisted part extends the rectangle along its outer edge. The resulting region is the closure of its interior, with piecewise smooth boundary. This verifies the hypotheses and gives the asserted probability bounds.

## Exact stopping laws for spiral strips

A related family gives an explicit distribution at every time. For 1≤r≤2 let

    ψ(r)=2π(r³−1)/7

and keep the circular interval of angles centered at ψ(r) of width w∈(0,π). Each such strip is a compact topological disk. Its centroid is 0, outside the strip: the angular integral of exp(iθ) is a constant times exp(iψ(r)), and ∫₁² r² exp(iψ(r)) dr=0 by the change of variable ψ. This remains true for any common angular offset or any positive interval width.

Intersecting the strip with its rotation about 0 by an angle of principal absolute value X leaves a strip of width w−X if X<w, and gives the empty set if X>w. The offset in the first case is half of the signed principal angle in addition to the old offset. Thus, outside null equality cases, survival through n steps is the event X₁+⋯+Xₙ<w, where the Xᵢ are independent uniform [0,π]. Integrating over the simplex yields

    P(survives through n steps) = (w/π)ⁿ/n!.

If instead the unit disk is attached along the strip's inner edge, the disk persists, adds zero first moment and the angular slices above radius one evolve by the same rule. In this simply connected rotationally asymmetric example the time to reach the exact unit disk has the same tail (w/π)ⁿ/n!. The two spiral-strip examples retain their initial centroid. The preceding lens construction supplies distinct disk and extinction probabilities for one starting region with a moving centroid.
