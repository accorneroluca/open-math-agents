# Extremal open traveling-salesman paths in the unit disk

For a configuration of $n$ points in the closed unit disk, take the shortest Euclidean path visiting every point, with both endpoints free. Let $H_n$ be the maximum of this length. Compactness gives a maximum when points are allowed to coincide. The bounds below also apply to distinct points and all stated finite extremizers are distinct. [MathOverflow question](https://mathoverflow.net/questions/484277/longest-tsp-in-the-unitary-disc)

**Finite results.** The values for two, three, four and five points are $2,2\sqrt3,3\sqrt2,2+2\sqrt2$. The unique maximizing sets up to isometry are a diameter, an inscribed equilateral triangle, an inscribed square, and that square together with its center. The first three cases have elementary proofs below. The [five-point proof](FivePoints.md) combines a local inequality with two independent interval computations. The values $n=2,3,4$ are precisely those for which a maximizing set can lie entirely on the unit circle. For every $n\ge5$, an explicit competitor beats every set of $n$ boundary points.

For large $n$, extremal configurations distribute uniformly in area. There is also a sharp asymptotic bound for every specified nonuniform or singular limiting distribution. [Distribution theorem and references](PrescribedDistribution.md)

## The cyclic bound

Join the boundary points in cyclic order. If the successive angular gaps are $g_i$ (allowing zero), the polygonal circuit has perimeter $P=\sum_i2\sin(g_i/2)\le 2n\sin(\pi/n)$ by strict concavity. Remove a longest edge. This gives

$$H_n^{\partial}=2(n-1)\sin(\pi/n)$$

as the exact boundary maximum: the regular polygon attains it because every distance between distinct vertices is at least its side length. For $n=2$ use the two traversals of a diameter as the circuit. Equality in the perimeter bound forces equal gaps.

The same perimeter bound applies to the convex hull of $k\ge3$ points in convex position in the disk. Take an interior point of their hull and move each vertex outward along its ray to the circle. The convex hull of the projected points contains the old hull: the interior point remains a positive convex combination after radial extension, and then each old vertex lies on a segment of the new hull. Perimeter is strictly monotone under proper inclusion of planar compact convex bodies with interior. This follows by integrating widths, since strict separation makes the widths strictly larger on an interval of directions. Equality requires the original polygon itself to be regular and inscribed. Dropping its longest edge gives the asserted small-$n$ bounds for configurations in convex position. Collinear configurations have a path of length at most two.

## Four points with triangular hull

Let the hull vertices be $A_1,A_2,A_3$ and the remaining point $p=\sum_i\lambda_i A_i$, where $\lambda_i\ge0$ and $\sum_i\lambda_i=1$. Denote the side opposite $A_i$ by $s_i$ and the perimeter by $P$. The extra length from inserting $p$ in side $s_i$ is at most $\lambda_i(P-2s_i)$: the sum of distances to the two endpoints is convex in $p$, and the extra length at the three vertices is $P-2s_i,0,0$ respectively.

Put $d_i=P-2s_i>0$. Some insertion costs at most $P/9$, since

$$\min_i\lambda_i d_i\ \le\ (\textstyle\sum_i 1/d_i)^{-1}\ \le\ \tfrac19\sum_i d_i=P/9.$$

Drop the longer of the two remaining original sides. Its length is at least the middle side $b$ of the triangle. Writing $c$ for its longest side gives $b\ge(P-c)/2$, $c\le2$, and $P\le3\sqrt3$. The resulting open path has length at most

$$10P/9-b\ \le\ 11P/18+c/2\ \le\ 1+11\sqrt3/6\ <\ 3\sqrt2.$$

The argument includes a fourth point on a hull side or at a vertex. Thus only an inscribed square can attain $H_4$.

## When a boundary-only configuration ceases to maximize

Take the center and the vertices of a regular $m$-gon, $m=n-1\ge4$. Each spoke has length 1 and each boundary-to-boundary distance is at least $s=2\sin(\pi/m)$. The shortest path has length

$$G_n=\min\{1+(m-1)s,\ 2+(m-2)s\}.$$

The two expressions correspond to the center being an endpoint or internal. Both lower bounds are attained. For the endpoint case, follow a boundary path around the polygon. For the internal case, delete two polygon edges and connect one endpoint from each of the two remaining components via the center.

| $n$ | Lower bound $G_n$, rounded down | Upper bound on the boundary maximum, rounded up |
|---:|---:|---:|
| 5 | 4.828 | 4.703 |
| 6 | 5.526 | 5.000 |
| 7 | 6.000 | 5.207 |
| 8 | 6.206 | 5.358 |
| 9 | 6.357 | 5.473 |

For $n\ge9$, use $H_n\ge H_9\ge1+14\sin(\pi/8)>2\pi$, whereas $H_n^{\partial}<2\pi$. Monotonicity follows by adding distinct points and shortcutting them in any proposed path. This proves the claimed transition. The accompanying [rational check](disk_bounds.py) verifies the comparisons without relying on rounded values.
