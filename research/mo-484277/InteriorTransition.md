# At least two interior points are necessary from nine points onward

**Theorem.** Every maximizing disk configuration with $n\ge9$ has at least two points strictly inside the circle. Among all eight-point disk configurations having at most one point inside the circle, the maximum shortest path length is $1+12\sin(\pi/7)$ and the unique maximizer up to isometry is the regular inscribed heptagon with its center.

The [seven-point proof](SevenPoints.md) handles $n\ge12$ and [the general extremal reductions](FivePoints.md) apply for all $n$. An all-boundary candidate has an open path of length at most $2(n-1)\sin(\pi/n)$, which is below the centered regular construction for $n=8$ and below the rational competitors for $9\le n\le11$. The class with at most one interior point is compact. A repeated point in such a maximizer can be replaced by a new generic circle point by the same strict shortcutting argument. If its one interior point $p$ is a hull vertex, a small move along a strict exposing direction improves every path and preserves the constraint. Therefore $p$ belongs to the convex hull of the boundary vertices. If those vertices fit in an open semicircle, rotate the first vertex clockwise slightly away from the others. Since every other angle lies strictly between its angle and its antipode, this rotation has strictly positive first derivative on all its distances to the other vertices. Its squared distance to $p$ also has positive derivative, by writing $p$ as a convex combination of the initial vertices and using that at least one other vertex has positive weight. This contradicts extremality within the constrained class. Thus the boundary polygon contains the origin. Write $k=n-1$ and number its vertices in circular order. The interval calculation below covers this entire class of extremal candidates.

For any side $i$, remove it and attach $p$ to the closer of its two endpoints. For any two different sides $i,j$, remove both. The two remaining pieces are paths, possibly with a singleton, and choosing one endpoint from each to connect through $p$ again gives a Hamilton path. These give $k$ one-deletion choices and four choices of spoke pairs for each pair of deleted sides.

## Bounding a sum of dependent chord lengths

The circular order, the choice of a largest last gap, reflection and the starting angle boxes are as in the [six-point proof](SixPoints.md). Let $Q$ be the number of grid steps in one turn, and let $g_i$ be the actual counterclockwise gap in grid units. For a path retaining a set $J$ of polygon sides, choose for each retained gap a fixed integer grid anchor $a_i$ near the midpoint of its allowed interval. Concavity gives

$$
\sum_{i\in J}2\sin(\pi g_i/Q)\le
\sum_{i\in J}2\sin(\pi a_i/Q)
+\frac{2\pi}{Q}\sum_{i\in J}\cos(\pi a_i/Q)(g_i-a_i).
$$

For coordinate scale $S$, let $b_i$ be an integer lower bound on $S\cos(\pi a_i/Q)$ and let $\epsilon_i$ bound the difference from $b_i$. Replacing that coefficient by $b_i$ costs at most $\epsilon_i(\sup g_i-a_i)$ in the last sum. Set $b_i=0$ on omitted sides. The coefficient of vertex angle $t_i$ after collecting the gap differences is $b_{i-1}-b_i$, with the additional constant $Qb_{k-1}$ from the final gap. Maximizing this affine expression over the closed angle box gives an upper bound $R$. To upper-bound $2\pi R/Q$ use $\pi<355/113$ for $R\ge0$ and $\pi>333/106$ otherwise. This accounts for a shared vertex angle once even when both its sides contribute.

Both programs tighten angle intervals using $t_i\le t_{i+1}$, $t_{i+1}-t_i\le Q-t_{k-1}$ and $t_1+t_{k-2}\le t_{k-1}$. They enclose $p$ in the unit disk, in the coordinate bounds of the polygon, and in its oriented edge half-planes. To see the interval update in one coordinate, let that outward normal component belong to $[l,h]$ with $l>0$, and let $R$ be the support bound minus the minimum contribution of the other coordinate. Then $p_x\le R/l$ if $R\ge0$ and $p_x\le R/h$ otherwise. Both upper bounds are rounded outward. A negative normal component gives the reflected lower-bound rule.

For $n=8$ the local cells allow every angular error to be at most $1/48$ turn and each coordinate of $p$ to be at most $1/8$ in absolute value. They satisfy $\Delta+r/2\le\pi/24+\sqrt2/16<1/4<2\cos(\pi/7)/7$, within the strict local inequality of the [centered polygon theorem](SixPoints.md). All other terminal cells admit a path strictly shorter than $1+12\sin(\pi/7)$. For $n=9$ the certified upper threshold is at most $6.525$. For $n=10,11$ it is at most $6.591$. The [explicit competitors](CenteredRings.md) give the strictly greater lower bounds $6.525596$ and $6.591854$ respectively, using monotonicity at $n=11$.

| $n$ | Primary cells | Primary local cells | Audit cells | Audit local cells |
|---:|---:|---:|---:|---:|
| 8 | 126,897 | 1,022 | 149,795 | 1,125 |
| 9 | 38,867 | 0 | 42,031 | 0 |
| 10 | 175,487 | 0 | 144,835 | 0 |
| 11 | 2,947,779 | 0 | 2,723,251 | 0 |

The [primary program](one-inner.js) uses half-angle enclosures. The [audit](one-inner-audit.js) recomputes trigonometric enclosures by integer Taylor arithmetic, changes the angle and coordinate scales, chooses different tangent anchors and subdivision priorities, and uses fewer passes of the interval constraints. Both had zero unresolved cells. Run both programs once per $n\in\{8,9,10,11\}$.

~~~text
node one-inner.js 8
node one-inner-audit.js 8
~~~
