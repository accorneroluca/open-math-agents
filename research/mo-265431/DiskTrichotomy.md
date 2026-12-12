# A disk, a point, or finite extinction

Let S₀ be a nonempty compact planar set with connected complement. At every step at which Sₙ has positive area, intersect it with its rotation about its area centroid through angle θₙ. Suppose the process continues indefinitely and the angle sequence has an irrational multiple of 2π as an accumulation point. Then the nested limit is a closed disk, possibly of radius zero. The angle hypothesis holds almost surely for independent uniform rotations.

The proof applies, in fact, to rotations about arbitrary bounded centers. It permits disconnected iterates. For compact convex starting bodies with nonempty interior the centroids are interior at every finite step, so the disk-or-point assertion always applies on the stated angle event. For nonconvex initial sets, an empty finite intersection is extinction. If an iterate has zero area and is nonempty, its area centroid is undefined and this statement makes no prediction about how to continue from it.

## Extracting one symmetry

For any infinite chain of nonempty compact iterates, their intersection L is nonempty and Sₙ converges to L in Hausdorff distance. Otherwise a sequence of points at fixed positive distance from L would have a convergent subsequence in S₀ whose limit belongs to every Sₙ. The centroids lie in the convex hull of S₀, a bounded set. Choose a subsequence of angles tending to an irrational multiple θ of 2π and then a further subsequence on which the centers tend to c. The inclusions of Sₙ₊₁ in the rotated copy of Sₙ pass to the limit to give

    L ⊆ R(L),     R = rotation by θ about c.

For every z∈L, all its inverse iterates under R therefore belong to L. Their closure is the entire circle through z centered at c, because θ/(2π) is irrational. Thus L consists of complete concentric circles, allowing the singleton c.

## Filling the outermost circle

The complement of an intersection of two compact sets with connected complements is connected. It is the union of two connected open sets which meet outside a sufficiently large ball. Induction therefore gives connected complements at all finite stages. The complement of L is an increasing union of these connected complements, so it too is connected. Take a point of L at maximum distance r from c. The full circle of radius r contains no point of the complement. If some point inside that circle were missing, the continuous radial-distance function on the connected complement would take values below and above r without ever taking r. This is impossible. Hence L is the closed disk of radius r about c.

O'Rourke observed the role of a fixed center for centrally symmetric convex bodies. Paseman's closed annulus illustrates the need to control holes when allowing nonconvex sets. The argument above gives a limiting rotational symmetry even when all finite centers move. Positivity of the final radius for arbitrary convex bodies is a further question. [Original question and discussion](https://mathoverflow.net/questions/265431/shape-rotate-intersect-repeat-disk-or-empty-set)
