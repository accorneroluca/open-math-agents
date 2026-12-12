# Five points in the unit disk

Let $H_5$ be the largest possible length of a shortest Euclidean Hamilton path through five points in the closed unit disk, with free endpoints.

**Theorem.** $H_5=2+2\sqrt2$. Up to isometry and relabeling, the unique maximizer consists of an inscribed square and its center. This gives the five-point case of the [open-path question](https://mathoverflow.net/questions/484277/longest-tsp-in-the-unitary-disc).

The proof uses an analytic inequality in a neighborhood of the square and a finite interval calculation on its complement. Two implementations of the calculation are included.

## Extremal configurations

Write $M=2+2\sqrt2$. In the proposed extremizer a path with the center internal uses two unit spokes and two boundary edges of length at least $\sqrt2$. A path ending at the center has length at least $1+3\sqrt2>M$. Following two consecutive sides and then joining the remaining vertex through the center attains $M$.

The minimum of the finitely many path lengths is continuous, so a maximum exists on the compact space of five labeled points. A repeated point cannot maximize. Deleting its extra copy preserves the shortest length by insertion and shortcutting. Replace that copy by a new point distinct from the remaining points and off every line through two distinct remaining points. Deleting the new point strictly shortens every path, even if its two neighbors coincide. All the finitely many new paths therefore have length strictly greater than the original minimum. A collinear configuration has a path of length at most two.

Every convex-hull vertex of a maximizer lies on the unit circle. A strict exposing linear functional at a vertex gives a direction in which all its distances to the other points strictly increase. If the vertex lies in the open disk, a sufficiently small move in that direction is admissible and strictly increases every path length. Conversely every point on the circle is a hull vertex by strict convexity.

The origin belongs to the convex hull of these boundary points. Otherwise there is a vector with strictly positive scalar product with every boundary point. Moving the center of the containing disk a small positive distance along it makes all five distances to that center strictly less than one. Recentering and scaling to radius one strictly increases all lengths. It follows that every gap between consecutive boundary angles is at most $\pi$.

If all five points are on the circle, the cyclic polygon has perimeter at most $10\sin(\pi/5)$ by concavity of the half-angle sine. Removing a longest edge gives a path of length at most $8\sin(\pi/5)<M$. Indeed, squaring the last inequality reduces it to $7<2\sqrt5+2\sqrt2$, which follows from $\sqrt5>11/5,\ \sqrt2>7/5$. It remains to examine three and four hull vertices.

## A strict bound near the square

Take four boundary vertices $A,B,C,D$ in counterclockwise order, with respective angles $i\pi/2+\delta_i$ for $i=0,1,2,3$ and $\delta_0=0$. Write $O=(x,y)$ for point five, $u_i=(\cos(i\pi/2),\sin(i\pi/2))$, and set

$$ h=(\delta_1/\sqrt2,\delta_2/\sqrt2,\delta_3/\sqrt2,x,y),\qquad E=\|h\|_\infty. $$

For each oriented counterclockwise square side $i,i+1$, concavity gives the perturbed length bound $\sqrt2+(\delta_{i+1}-\delta_i)/\sqrt2$, with cyclic subscripts. If $u_i'$ is the perturbed position of vertex $i$, its spoke has length

$$ |u_i'-O|\le 1-u_i'\cdot O+\tfrac12|O|^2
 \le 1-u_i\cdot O+3E^2. $$

The first inequality is the tangent bound for the square root at one. The second uses $|u_i'-u_i|\le|\delta_i|\le\sqrt2E$ and $|O|\le\sqrt2E$. Each path in the table has two spokes and two sides. Adding their bounds gives $M+g\cdot h+6E^2$ for the first path of each pair and $M-g\cdot h+6E^2$ for the second.

| $g$ | First path | Second path |
|---|---|---|
| $(0,1,0,1,1)$ | ABCOD | BOADC |
| $(1,-1,1,0,0)$ | BAOCD | BCOAD |
| $(0,-1,0,1,-1)$ | ADCOB | CBAOD |
| $(-1,0,1,-1,-1)$ | AOBCD | BADOC |
| $(-1,0,1,-1,1)$ | AODCB | COBAD |

Let $G$ have these five row vectors. Direct multiplication gives

$$ 2G^{-1}=
\begin{pmatrix}
0&1&-1&0&-1\\
1&0&-1&1&-1\\
1&1&0&1&0\\
1&0&1&0&0\\
0&0&0&-1&1
\end{pmatrix}. $$

Thus $\|G^{-1}\|_\infty\le2$ in the induced matrix norm, and some signed row gives scalar product at most $-E/2$. For $0<E\le1/16$ the shortest path has length at most $M-E/2+6E^2<M$. Equality in this neighborhood requires $E=0$.

## A finite cover of the remaining configurations

Measure angles in turns. Rotate the first hull vertex to angle zero and write the other boundary angles as $t_1,\ldots,t_{k-1}$ in ascending order. Choose the gap immediately preceding zero to be a largest gap. Reflect and relabel if necessary to make the first gap at most the penultimate gap. The last gap belongs to $[1/k,1/2]$. For $k=3$ the first gap is smallest and hence at most $1/3$. These observations give the initial closed intervals

| Hull vertices $k$ | $t_1$ | $t_2$ | $t_3$ |
|---|---|---|---|
| 3 | $[0,1/3]$ | $[1/2,2/3]$ | |
| 4 | $[0,1/2]$ | $[0,3/4]$ | $[1/2,3/4]$ |

The initial coordinate intervals for each remaining point are $[-1,1]^2$. With two remaining points, sort them by increasing $x$. Either order works at equality. All interval endpoints can be rounded outwards.

Each verifier recursively bisects one interval, covering its parent by two closed children. A cell can terminate for any of the following reasons.

1. The ordering or largest-gap inequalities fail everywhere on the cell, or a remaining point cannot meet the disk or one of the oriented hull-edge half-planes.
2. There are four boundary vertices, all angle intervals lie within $1/128$ turn of their square positions and both remaining coordinates have absolute value at most $1/16$. Then $E\le1/16$ since $2\pi/(128\sqrt2)<1/16$. The preceding analytic argument applies.
3. There exists a Hamilton path whose sum of edge **upper** bounds is at most $2+2\lfloor S\sqrt2\rfloor/S$, where $S$ is the implementation's coordinate scale. This is strictly smaller than $M$ by irrationality of $\sqrt2$.

Cartesian arc boxes enclose boundary vertices by coordinate extrema, including interior cardinal directions. Each Cartesian distance upper bound uses the maximum endpoint differences independently in both coordinates, takes their Euclidean norm and rounds up. All distances are also at most two. The boundary chord length may be bounded directly from the angular difference. Taking the minimum of these valid upper bounds preserves the enclosure.

[JavaScript verifier](verify-five.js) uses $2^{15}$ angle steps per turn, with the trigonometric table on a twice-finer grid for half gaps and arc midpoints. It computes first-quadrant enclosures by the cosine half-angle square-root identity and the sine double-angle identity, then reflects into the other quadrants. Integer divisions and square roots are corrected by exact multiplication. The scale is $S=2^{22}$. All integer products and sums used in the comparisons are below $2^{53}$ in absolute value. For an ordered boundary edge at angles $\alpha,\beta$ in radians, its outward unit normal is $u((\alpha+\beta)/2)$ and its support value is $\cos((\beta-\alpha)/2)$. A strictly positive lower bound for the signed excess over this support excludes the cell. The program enumerates the 60 paths up to reversal.

[Python verifier](independent.py) uses $2^{13}$ angle steps and $S=2^{20}$. Its angle enclosures use exact rational Taylor bounds after quadrant reduction. Machin's formula and alternating arctangent sums enclose $\pi$. For an oriented edge $a,b$, a negative upper bound on $\det(a-p,b-p)$ excludes the remaining point $p$. Boundary chords use squared length $2-2\cos(\beta-\alpha)$. Held–Karp dynamic programming on the upper edge lengths gives the least upper sum among all paths. The two programs also use different subdivision priorities.

Run each verifier in its own directory with the arguments shown.

~~~text
node verify-five.js 3 4
python independent.py 3 4
~~~

| Verifier | Hull vertices | Visited cells | Cells covered by the local inequality | Unresolved cells |
|---|---:|---:|---:|---:|
| JavaScript | 3 | 11,335 | 0 | 0 |
| JavaScript | 4 | 19,027 | 10 | 0 |
| Python | 3 | 9,331 | 0 | 0 |
| Python | 4 | 18,583 | 8 | 0 |

Every maximizing configuration must therefore be in the local four-vertex case at $E=0$, as claimed.
