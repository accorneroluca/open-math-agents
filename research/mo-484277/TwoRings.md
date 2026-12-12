# Exact paths on two rings and a third interior point

For the [worst shortest open path in the unit disk](https://mathoverflow.net/questions/484277/longest-tsp-in-the-unitary-disc), two concentric regular polygons give the following exact path lengths on explicit configurations. They are lower bounds on the unrestricted maxima. Every maximizing configuration with $n\ge15$ must have at least three points strictly inside the circle.

## A path-length certificate from point weights

Give each point a nonnegative weight $w_i$ with $w_i+w_j\le |p_i-p_j|$ whenever $i\ne j$. Summing along any Hamilton path shows that its length is at least $2\sum_i w_i$ minus the two largest weights, since only its endpoints have degree one.

Take a regular inscribed $k$-gon, and a concentric regular $l$-gon of radius $r$, where $2\le l<k$ and $l$ divides $k$. Place the inner vertices on the midpoint rays of $l$ distinct outer sides. Put

$$ A=\sin(\pi/k),\qquad t=\sin(\pi/l),\qquad c=\cos(\pi/k). $$

The minimum distances within each ring are $2A,2rt$. The minimum distance across the rings is $b=\sqrt{1+r^2-2cr}$. Choose $r\in(0,1)$ satisfying $b=A+rt$ and $rt\le A$. The outer weights $A$ and inner weights $rt$ give a lower bound $2(k-1)A+2lrt$. This is attained. Replace each selected outer side by a detour through its inner midpoint-ray vertex, and remove an unselected side to open the cycle. All retained edges have length equal to the sum of their endpoint weights, and both endpoints have weight $A$.

| Disk points | Outer and inner counts | Radius $r$, approximately | Exact shortest path length |
|---:|---|---:|---|
| 9 | $6,3$ | $0.297173$ | $32-18\sqrt2=6.544155877\ldots$ |
| 10 | $8,2$ | $0.326641$ | $14\sin(\pi/8)+4r=6.664131017\ldots$ |
| 12 | $8,4$ | $0.388955$ | $14\sin(\pi/8)+4\sqrt2\,r=7.557830732\ldots$ |

In the last two rows the exact radius is $2C/(B+\sqrt{B^2-4DC})$, with $C=1-A^2$, $B=2c+2At$, and $D=1-t^2$. This formula also covers $D=0$. In the first row $r=3\sqrt3-2\sqrt6$. The [rational comparisons](packing-bounds.py) verify the smaller roots and $rt<A$ in all three cases. These elementary constructions strengthen the rational path lower bounds used in the [two-interior-point transition](InteriorTransition.md).

## Two interior points give a universal upper bound

At a global maximizer every hull vertex is on the circle. Suppose there are exactly two interior points $p,q$, labeled with $r=|p|\ge|q|$. Their boundary polygon contains $p$. The nearest boundary vertex $u$ to $p$ satisfies $u\cdot p\ge r^2$ by convex combination, so $|p-u|\le\sqrt{1-r^2}$. Start the path $q,p,u$ and follow the boundary cycle with the longer of the two edges incident to $u$ omitted. The initial two edges have total length at most $2r+\sqrt{1-r^2}\le\sqrt5$. The boundary chain is shorter than $2\pi$. The all-boundary and one-interior cases satisfy the smaller bounds in the [seven-point argument](SevenPoints.md).

For $n\ge16$ an explicit sixteen-point competitor exceeds this upper bound. Use the same midpoint-ray construction with $k=10,l=5,r=0.45$ and add the origin. Use weights $A$, $rt$, and $r-rt$, respectively. The cross-ring distance exceeds $A+rt$, and $A$ is still the largest weight. The lower bound is

$$2(k-1)A+2(l-1)rt+2r>8.57>2\pi+\sqrt5.$$

Adding points preserves the lower bound by shortcutting.

## Fifteen points

Use two regular heptagons with $r=0.4471$ and the origin. The inner vertices lie on the seven outer side-midpoint rays. The same three weights are feasible and give a path lower bound greater than $8.4286$. We refine the upper bound when just two of the fifteen points are interior.

There are now thirteen circle vertices. Let $G$ be their largest angular gap, in radians. All gaps are at most $\pi$ by the enclosing-disk argument. A nearest angular vertex to the direction of $p$ makes angle at most $G/2$ with that direction. Thus the initial two edges have total length at most

$$ \max_{0\le r\le1}\{2r+\min(\sqrt{1-r^2},\sqrt{1+r^2-2r\cos(G/2)})\}. $$

For $G\le2\arctan(1/2)$ this upper bound is $T(G)=2\cos(G/2)+\sin(G/2)$, an increasing function there. To see it, split at $r=\cos(G/2)$. Up to that point the second square root gives the smaller bound, and adding $2r$ gives an increasing function since distance has slope at least $-1$. Beyond it, $2r+\sqrt{1-r^2}$ decreases if $\cos(G/2)\ge2/\sqrt5$. For larger $G$ use $\sqrt5$.

Write $x\le y$ for the gaps incident to $u$ and omit $y$. Concavity bounds the remaining chain by

$$2\sin(x/2)+22\sin((2\pi-2x)/22)\le22\sin(\pi/11).$$

Indeed the derivative of the left side in $x$ is at most $1-2\cos(\pi/11)<0$. If a largest gap $G$ is among the other eleven, its edge can be accounted for separately. The same concavity and derivative argument for the other ten yields

$$ B(G)=2\sin(G/2)+20\sin((2\pi-G)/20). $$

This decreases for $G\ge2\pi/11$. If the omitted gap itself is largest, the chain length is at most $2\pi-G$.

The following four bounds use degrees to specify the interval endpoints, with the trigonometric functions evaluated at the corresponding angles. When $G\ge44^\circ$ and a largest gap is omitted, its boundary-chain bound is already below $6$.

| Gap range | Upper bound on the full path |
|---|---|
| $G\le44^\circ$ | $22\sin(\pi/11)+T(44^\circ)$ |
| $44^\circ\le G\le46^\circ$ | $B(44^\circ)+T(46^\circ)$ |
| $46^\circ\le G\le49^\circ$ | $B(46^\circ)+T(49^\circ)$ |
| $G\ge49^\circ$ | $B(49^\circ)+\sqrt5$ |

Each upper bound is less than $8.4282$, strictly below the fifteen-point competitor. This completes the claim for every $n\ge15$. All numerical inequalities in the two interior-count arguments are verified by [outward rational trigonometric bounds](packing-bounds.py), using the [Machin and Taylor arithmetic](independent.py).
