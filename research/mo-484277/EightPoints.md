# Eight points in the unit disk

Let $H_8$ be the maximum shortest open Hamilton path length in the [unit-disk problem](https://mathoverflow.net/questions/484277/longest-tsp-in-the-unitary-disc).

**Theorem.** $H_8=1+12\sin(\pi/7)$. The unique maximizing configuration up to isometry and relabeling consists of the vertices of a regular inscribed heptagon and its center.

At that configuration, the seven outer vertices have mutual distances at least $s=2\sin(\pi/7)<1$. A path with the center as endpoint has length at least $1+6s$, attained by cyclically traversing the heptagon after the initial spoke. Putting the center internally gives length at least $2+5s>1+6s$.

The [one-interior-point theorem](InteriorTransition.md) proves the stated upper bound and equality classification for configurations with at most one interior point. For any other global maximizer, the [extremality conditions](FivePoints.md) give $k=3,4,5,6$ hull vertices on the circle, every remaining point inside their polygon, and no circular gap larger than a half-turn. We certify a strictly smaller path throughout these four classes.

## Interval cover

Rotate, relabel and reflect the circle vertices so that the last gap is largest and the first gap is at most the penultimate. Sort the remaining points by their first Cartesian coordinates. Use the same initial boxes and recursive cover as for [six points](SixPoints.md). At angle scale $Q$ and coordinate scale $S$, the strict cutoff is $S+12L$, where $L$ is an integer lower bound on $S\sin(2\pi\lfloor2Q/14\rfloor/(2Q))$. The argument of the sine is strictly less than $\pi/7$ at the chosen dyadic scales.

Both covers narrow the initial angle boxes with the circular order and gap constraints. For each interior point they enforce the enclosing rectangle of the hull, the unit disk and the interval half-planes of its hull sides, with the coordinate restriction justified in the [two-interior-point transition](InteriorTransition.md).

For each labeled point, additionally bound its orthogonal projection on each of the eight directions at angles $j\pi/8$, $0\le j<8$. For a circle vertex the projected coordinate is a cosine on an interval and its extrema follow from endpoints and critical angles. For a remaining point, intersect its rectangular projection bounds with the minimum and maximum of the boundary-vertex projections. This is valid throughout the hull. For a pair of points let $d_j$ be the largest possible absolute difference of their two interval endpoints in direction $j$. Two independent upper bounds for their distance are

$$ \min_{0\le j<4}\sqrt{d_j^2+d_{j+4}^2},\qquad
\frac{\max_j d_j}{\cos(\pi/16)}. $$

The second bound holds since any difference vector makes angle at most $\pi/16$ with some direction or its negative. Boundary-to-boundary distances can also use their half-angle sine chord bounds. Every distance used for a route upper bound is rounded outward.

An open Hamilton path can be split into two chains of four vertices joined by one edge. The native checker computes the best chain on every three- and four-element subset for each prescribed endpoint, then tries every $4+4$ partition and every bridge. This gives exactly the smallest sum of the edge upper bounds. The audit computes optimal chains up through five vertices and joins chains of sizes three and five. Both recurrences allow either endpoint to be free.

The checkers also try route bounds which keep the dependence between incident edges. For pure boundary chords a tangent to $2\sin(\pi g/Q)$ gives an affine upper bound in the boundary angular difference $g$. Collecting the coefficients of each vertex angle gives an upper bound on the entire sum, as in the [tangent calculation](InteriorTransition.md). The same formula is valid for nonconsecutive ordered vertex pairs since $0\le g\le Q$ and the half-angle sine is concave throughout this interval.

For Cartesian edges of a fixed path or subpath, the sum of Euclidean lengths is convex in the tuple of vertex coordinates. It is at most its maximum on the corners of the product of the enclosing rectangles. This corner maximum is bounded by dynamic programming along the path with four states at each vertex, one for each rectangle corner. For an edge joining two boundary vertices one may instead charge its separate angular bound. The native checker also partitions the Cartesian portion into blocks, taking the least total among the valid block upper bounds and individual edge caps. Every successful comparison thus gives an actual Hamilton path whose length throughout the whole cell is strictly below $1+12\sin(\pi/7)$.

## Verification

The [portable C checker](eight-native.c) has two arithmetic modes. The default uses the cosine half-angle and sine double-angle identities, with square-root proposals checked by exact integer squaring. Its angle scale is 16,384 and its coordinate scale is $2^{20}$. The audit uses 8,192 angle steps and scale $2^{19}$. It encloses sine and cosine on quadrant-reduced intervals using alternating Taylor sums and fixed-point integer arithmetic at scale $2^{29}$. Products are rounded outwards at every step. The audit changes the tangent anchors, subdivision weights and the Hamilton path decomposition. Both modes use signed 64-bit arithmetic for products, with all products below $2^{63}$. The geometric reductions are shared.

| Hull vertices | Half-angle cells | Taylor cells |
|---:|---:|---:|
| 3 | 1,265,567 | 714,305 |
| 4 | 6,737,665 | 5,643,175 |
| 5 | 16,835,345 | 13,012,281 |
| 6 | 28,539,525 | 22,244,897 |

Every leaf was geometrically excluded or certified by a strict path bound in both modes. The commands below run all four hull cases. The separate [heptagonal-hull calculation](InteriorTransition.md) supplies the equality case.

~~~text
cc -std=c99 -O3 eight-native.c -lm -o eight-native
./eight-native
cc -std=c99 -O3 -DTAYLOR_AUDIT eight-native.c -lm -o eight-taylor
./eight-taylor
~~~

Together with the [two-, three- and four-point values](DiskPaths.md), the [five-point](FivePoints.md), [six-point](SixPoints.md) and [seven-point](SevenPoints.md) proofs, this determines the value and the maximizer for every size from two to eight. Five through eight are exactly the sizes whose optimizer consists of a regular polygon with its center. Every optimizer with nine or more points has at least two interior points.
