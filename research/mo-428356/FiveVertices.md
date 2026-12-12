# A five-vertex convex pyramid whose intrinsic diameter avoids every vertex

**Theorem.** A convex quadrangular pyramid exists whose intrinsic diameter is at least $1$, while each vertex has eccentricity strictly less than $99/100$. Thus every intrinsic diametral pair has two nonvertex endpoints. Five is the least possible number of vertices. The strict gap gives a nonempty open set of such examples in the space of five-vertex convex polyhedra.

The tetrahedral obstruction follows from O'Rourke and Schevon's five-shortest-path theorem. Between nonvertex diameter endpoints on a convex polyhedron there are at least five distinct shortest paths. They cannot cross in their interiors. Between successive paths is a digon of positive curvature, since its total curvature is the sum of its two positive endpoint angles. Five such digons require at least five vertices. The construction below puts exactly one cone point in each of five digons. [Original question](https://mathoverflow.net/questions/428356) · [Agarwal et al., Lemma 6.1, crediting O'Rourke and Schevon](https://users.cs.duke.edu/~pankaj/publications/papers/star-fold.pdf#page=20) · [Itoh, Rouyer and Vîlcu, Lemma 4, for tetrahedra](https://arxiv.org/pdf/1906.11965#page=5)

## Five digons and a certified distance

Put $A=2\arctan(3/5)$, $B=2\arctan(1/20)$ and $C=\pi-2A-2B$. Use the following cyclic lists of angles.

| $i$ | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| $\alpha_i$ | $A$ | $B$ | $B$ | $A$ | $C$ |
| $\beta_i$ | $B$ | $A$ | $A$ | $B$ | $C$ |

These are acute positive angles, with $\sum\alpha_i=\sum\beta_i=\pi$. For each $i$, take two copies of a triangle of base $xy$ of length one and base angles $\alpha_i,\beta_i$ at $x,y$. Identify their two nonbase edges in corresponding pairs. The resulting disk is a digon with its two unit base segments as boundary and its third vertex $v_i$ in the interior. Glue the five digons cyclically along their base segments, with $x$ glued to $x$ and $y$ to $y$. This is a polyhedral sphere. The angle sums at $x,y$ are $2\pi$. The angle deficit at $v_i$ is $2(\alpha_i+\beta_i)>0$.

On each triangle define $f$ by orthogonal projection onto the oriented base, taking the base coordinate $0$ at $x$ and $1$ at $y$. The definitions agree along all glued segments. On every triangle $f$ is 1-Lipschitz, hence it is 1-Lipschitz for the intrinsic piecewise Euclidean metric on the sphere. This proves $d(x,y)\ge1$. Each common base supplies a path of length one, so $d(x,y)=1$.

## The two convex pentagons

Unfold the two triangular faces incident to a common base segment. Their tips $v_i,v_{i+1}$ lie on opposite sides of its line, and their projections onto the base lie in its relative interior since the base angles are acute. The segment joining the tips crosses the common base in its relative interior and divides the unfolded pair into triangles with third vertices $x$ and $y$. The five segments $v_iv_{i+1}$ therefore cut the surface into two disks. The disk containing $x$ develops into a planar fan with $x$ at the origin and vertices

$$
 P_i=\frac{\sin\beta_i}{\sin(\alpha_i+\beta_i)}
       (\cos\theta_i,\sin\theta_i),\qquad
 \theta_i=2\sum_{j<i}\alpha_j+\alpha_i .
$$

Choose the orientation of the other chart so that its vertices $Q_i$ are given by the same formula interchanging $\alpha,\beta$. Consecutive rays in either fan make an angle in $(0,\pi)$, and their total turn is $2\pi$. The triangles of each fan have disjoint interiors. The exact coordinate check described below verifies that in each chart all nonincident vertices and the origin lie strictly left of every oriented side. Thus the charts are strictly convex pentagons glued along corresponding sides. All chart vertices are rational because both half-angle tangents defining $A,B$ are rational and $C$ is an integer linear combination of $A,B,\pi$.

## Finite proof of the eccentricity bound

The accompanying verifier uses only rational arithmetic and integer square roots. The acceptance test covers each entire triangle of both pentagons. Its inputs are the four distinct pieces of data $3/5,1/20,8,99/100$. [Exact certificate](certify.py)

1. Construct $P_i,Q_i$ by rational complex multiplication using $\exp(i\theta)=((1-t^2)+2it)/(1+t^2)$ for $t=\tan(\theta/2)$. Check strict convexity and that each pair of corresponding sides has the same squared length.
2. Subdivide every common side into eight equal intervals. This gives forty boundary nodes, with a planar coordinate in each pentagon. Between any two nodes we can follow their straight segment in either chart. Give their graph edge an integer weight in millionths, rounding the shorter planar distance upward. Explicitly, for squared rational separation $s$, the integer upper bound is $1+\lfloor\sqrt{\lfloor10^{12}s\rfloor}\rfloor$.
3. From each source $v_i$ compute shortest graph weights $D(w)$ to the nodes. These certify intrinsic paths of length at most $10^{-6}D(w)$. In either chart the open disk centered at $w$ of radius $99/100-10^{-6}D(w)$ is reachable from $v_i$ in length less than $99/100$ wherever that disk intersects the pentagon. Convexity ensures the final segment from $w$ remains in the chart.
4. For this source, start with the ten fan triangles. Accept a triangle whenever the squared distances of all three corners to one node are strictly smaller than its squared positive disk radius. Convexity of that disk covers the whole triangle. Otherwise subdivide it into four by its side midpoints and repeat. The following counts are obtained with exact inequalities.

| Source | Certified triangles | Maximum subdivision depth |
|---|---:|---:|
| $v_1$ | 31 | 3 |
| $v_2$ | 124 | 5 |
| $v_3$ | 124 | 5 |
| $v_4$ | 31 | 3 |
| $v_5$ | 19 | 1 |

The surface is compact, so the distance from a vertex attains its maximum. The finite coverings prove $e(v_i)<99/100$ for every $i$. As the diameter is at least $d(x,y)=1$, every diameter avoids all five cone points.

## Convex realization and the number of vertices

Alexandrov's realization theorem gives a unique convex polyhedron up to rigid motion, allowing a doubly covered planar convex polygon as a degenerate case. That case is impossible here. For a doubled convex polygon of Euclidean diameter $D$, the intrinsic diameter also equals $D$ and is attained by two polygon vertices. Indeed, points on the same sheet have a straight connecting path. For points projected to $s,t$ on opposite sheets with $|s-t|<D$, their filled ellipse of major axis $D$ contains $s,t$ and cannot lie entirely inside the polygon's interior, since its major-axis endpoints are $D$ apart. It therefore includes a boundary point $w$ with $|s-w|+|w-t|\le D$. When $|s-t|=D$, the projections are already boundary points. In all cases a path of length at most $D$ exists, and the distance of two vertices realizing the Euclidean diameter is at least $D$ by projection. [Alexandrov's gluing theorem including its planar exception](https://www.science.smith.edu/~jorourke/Papers/Flat.pdf#page=2)

Hence the realized solid is full dimensional with precisely the five cone points as vertices. The palindrome symmetry of the two angle lists in cyclic order gives an intrinsic reflection fixing $x,y,v_5$, interchanging $v_1,v_4$ and interchanging $v_2,v_3$. In the two fan charts this reverses cyclic order, preserves each chart and agrees on their boundaries. By rigidity it comes from an orientation-reversing involutive Euclidean symmetry of the solid. Central inversion cannot fix a vertex of a full-dimensional convex body it preserves, so this is a plane reflection. The segments $v_1v_4$ and $v_2v_3$ are perpendicular to the same plane. Their four distinct endpoints are therefore coplanar and form a quadrilateral, with $v_5$ off their plane. The solid is a quadrangular pyramid.

Finally the positive vertex gap persists under small Hausdorff perturbations through five-vertex polytopes. Mark each vertex by a nearby exposed vertex of the perturbation, possible simultaneously and exhaustively since the vertex count is fixed. Under convergence to a full-dimensional convex body, intrinsic distances between converging boundary points converge by Alexandrov's convergence theorem. Compactness then gives convergence of the diameter and the marked eccentricities. The example consequently belongs to the interior of the class in which every diameter avoids vertices. [Alexandrov's convergence theorem](https://api.pageplace.de/preview/DT0400.9781134429073_A38597232/preview-9781134429073_A38597232.pdf#page=37)
