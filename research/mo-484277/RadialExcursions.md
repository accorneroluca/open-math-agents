# At least three interior points from thirteen, and four from seventeen

Every maximizing configuration for the shortest open Hamilton path in the closed unit disk has at least three points strictly inside the circle when $n\ge13$, and at least four when $n\ge17$. The argument uses two explicit ways to cover the boundary and any prescribed interior points.

Let $t\ge2$ points be strictly interior, of radii $r_1\le\cdots\le r_t$. Any walk through the required points can be shortcut to an open Hamilton path of no greater length. The unit circle can therefore serve as a route through all boundary points, even when its radial attachment points are absent from the configuration. At radius zero choose any radial attachment point.

One route goes through the interior points in order of increasing radius, then to the radial foot of the last one and around the circle. Bounding the interior edges by the sums of their endpoint radii gives an excess above $2\pi$ of at most

$$ A=1+r_1+2\sum_{i=2}^{t-1}r_i. $$

A second route starts at the innermost point, reaches its radial foot, and traverses the circle with an out-and-back radial trip to each other interior point. Its excess is at most

$$ B=2t-1-r_1-2\sum_{i=2}^{t}r_i. $$

Now $(A+B)/2=t-r_t$ and $A\le1+(2t-3)r_t$. If $r_t\ge1/2$, the average is at most $t-1/2$. If $r_t\le1/2$, the bound on $A$ is at most $t-1/2$. Thus every configuration with $t\ge2$ interior points admits a path of length at most

$$2\pi+t-\tfrac12.$$

The corresponding upper bounds for zero and one interior point are $2\pi$ and $2\pi+1$, by the circle traversal and a single initial radial segment.

For comparison use a regular outer octagon, a concentric regular $l$-gon of radius $r$ on outer side-midpoint rays, and the origin. Put $a=\sin(\pi/8)$, $b=r\sin(\pi/l)$, and assign weights $a,b,r-b$ to outer, inner-ring, and central points. In each row below, distinct points have distance at least the sum of their weights. The only cross-ring check is $1+r^2-2r\cos(\pi/8)\ge(a+b)^2$, and the outer weights are largest. The [weighted path bound](TwoRings.md) gives

$$ H_{9+l}\ge 14a+2(l-1)b+2r. $$

| Disk points | Inner ring $l$ | $r$ | Lower bound, rounded down | Upper bound surpassed |
|---:|---:|---:|---:|---|
| 13 | 4 | $7/18$ | $7.785261$ | $2\pi+3/2$ |
| 17 | 8 | $49/100$ | $8.962776$ | $2\pi+5/2$ |

These are strict comparisons using square-root enclosures and $\pi<355/113$. The [short rational check](radial-bounds.py) verifies the weight and length inequalities. Since adding points cannot reduce the optimum, the threshold claims follow.
