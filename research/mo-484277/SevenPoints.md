# Seven points in the unit disk

**Theorem.** The maximum shortest open Hamilton path length through seven points of the closed unit disk is exactly $6$. The unique maximizing configuration up to isometry and relabeling is a regular inscribed hexagon with its center. [Original question](https://mathoverflow.net/questions/484277/longest-tsp-in-the-unitary-disc)

In the stated configuration every distance between distinct points is at least one, and six unit edges give a Hamilton path. For seven boundary points the cyclic polygon with its longest edge removed gives a path of length at most $12\sin(\pi/7)<12\pi/7<6$. The [general extremality reductions](FivePoints.md) show that it suffices to cover $k=3,4,5,6$ boundary vertices in circular order and $7-k$ further points in their hull. Rotating, relabeling and reflecting gives the same initial boxes and gap inequalities used in the [six-point proof](SixPoints.md).

For $k=6$ use the analytic strict local inequality of that proof. With all angular errors bounded by $1/96$ of a turn and the coordinates of the last point bounded by $1/16$, it applies since

$$2\Delta+r\le\pi/24+\sqrt2/16<1/4=2\cos^2(\pi/6)/6.$$

Every remaining feasible cell is treated by a strict integer upper bound on a Hamilton path. The path length in units of $1/S$ must have an upper bound at most $6S-1$. The computations cover the full continuum by closed intervals.

| Hull vertices | Primary cells | Primary local cells | Independent cells | Independent local cells |
|---:|---:|---:|---:|---:|
| 3 | 4,957,929 | 0 | 4,788,415 | 0 |
| 4 | 8,957,647 | 0 | 8,121,207 | 0 |
| 5 | 4,508,573 | 0 | 4,546,001 | 0 |
| 6 | 1,865,923 | 6,030 | 2,022,361 | 7,837 |

Both covers completed with zero unresolved cells. The [primary verifier](verify-six-seven.js) uses half-angle enclosures, hull half-planes and explicit paths. The [independent verifier](seven-audit.js) encloses sines and cosines on a coarser angle grid by integer Taylor arithmetic. For first-quadrant arguments it bounds $\pi$ between $3.1415926$ and $3.1415927$ and encloses each unsigned term at fixed scale $2^{50}$ by outward rounding with arbitrary-precision integers. The alternating upper sum ends at term 12 and the lower sum at term 13, with the constant or linear term numbered zero. It checks hull membership by determinant intervals and finds an optimal sum of edge upper bounds by subset dynamic programming. Its subdivision priority and coordinate scale also differ from the primary implementation.

~~~text
node verify-six-seven.js 7
node seven-audit.js
~~~

Thus every maximizer falls under the local inequality, which forces the centered regular hexagon.

## Large configurations require more than one interior point

Every global maximizer with $n\ge12$ has at least two interior points. Indeed, suppose all but one point lie on the circle. The remaining point $p$ must lie in their convex hull by the extremality reduction. Some boundary vertex $u$ satisfies $u\cdot p\ge |p|^2$, by averaging a convex representation of $p$. Then $|u-p|\le\sqrt{1-|p|^2}\le1$. Starting at $p$, going to $u$ and following the boundary vertices cyclically yields a path of length strictly less than $1+2\pi$. All-boundary configurations have a path shorter than $2\pi$. In contrast, the [rational twelve-point configuration](CenteredRings.md) gives $H_n\ge7.488909>1+2\pi$ for every $n\ge12$.
