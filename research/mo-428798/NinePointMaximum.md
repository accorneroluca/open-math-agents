# Nine points with no three collinear determine at most sixteen unit distances

The maximum is exactly **16**. Without the collinearity condition it is 18. This also supplies a finite counterexample to the proposed tripling recurrence for the general-position extremal function in the proof of Theorem 2 of Erdős and Purdy. At three vertices the extremal count is three, so their recurrence (2) would give at least 18 at nine. Their two-copy construction (1) is valid. [Erdős and Purdy, pp. 309–310](https://combinatorica.hu/~p_erdos/1976-43.pdf#page=4) · [Unrestricted census, Alexeev, Mixon and Parshall](https://arxiv.org/abs/2412.11914) · [Related minimum-degree question](https://mathoverflow.net/questions/428798)

## The upper bound

Suppose there were 17 unit segments among nine points in general position and select exactly 17 of them as edges. Every vertex of the selected graph has degree at least three. Otherwise deleting it leaves at least 15 unit distances on eight points, contradicting the known unrestricted maximum of 14.

The following finite enumeration uses all nine-vertex simple graphs tabulated by McKay. The 3,978 candidates of minimum degree at least three are pairwise nonisomorphic. Their automorphism groups give 1,041,363,540 distinct labeled graphs. Independent recursion on the degree sequence gives the same count of labeled nine-vertex graphs having 17 edges and minimum degree at least three. [McKay's catalogue](https://users.cecs.anu.edu.au/~bdm/data/graphs.html) · [Data file](https://users.cecs.anu.edu.au/~bdm/data/graph9.g6)

| First obstruction | Graphs |
|---|---:|
| Two vertices with three common neighbours | 3,900 |
| Unit four-cycle equations force a coincidence | 72 |
| Unit four-cycle equations force three points onto one line | 5 |
| Survives these tests | 1 |

Two distinct unit circles meet in at most two points. Every injective unit four-cycle is a rhombus, so the two diagonal midpoints agree. The second and third tests use rational elimination on these midpoint equations. The remaining graph is the $3\times3$ rook graph with one edge removed. The missing edge is forced in every unit drawing. Label it in row 0, between columns 0 and 1. The displacements from column 0 to 2 and from column 2 to 1 both agree with those in row 1 by the intact rectangles. Their sum is a unit displacement between columns 0 and 1 of row 1, as required.

The completed rook graph forces a collinear triple. Its four-cycle equations put all points in the form $p_i+q_j$ for two equilateral unit triangles. Label an orientation-reversing congruence between the triangles as $g(z)=c+u\bar z$, $|u|=1$. The three sums $p_i+g(p_i)$ all lie on a line because $z\mapsto z+u\bar z$ has real rank one. This excludes the last candidate. [Earlier proof for minimum degree four](https://github.com/accorneroluca/open-math-agents/blob/3e9f78692a9c19eb6a8e890325110c0c4d639435/research/mo-428798/FourNeighbors.md)

## A configuration attaining sixteen

Take four points $A=(0,0)$, $B=(1,0)$, $C=(1/2,\sqrt3/2)$ and $D=(1/2,-\sqrt3/2)$, together with their translates by $v=(3/5,4/5)$. These eight points have fourteen unit segments and no collinear triple. Put $c=C$ and $d=D+v$, and add either intersection of the unit circles about $c$ and $d$. Their squared center separation is $s=4-8\sqrt3/5$, strictly between zero and four, so both intersections exist.

To check general position, set $K=\mathbb Q(\sqrt3)$ and let $J$ be a right-angle rotation. The new points are

$$\frac{c+d}{2}\;\pm\;\sqrt{r}\,J(d-c), \qquad r=\frac{4-s}{4s}=\frac3{13}+\frac5{26}\sqrt3.$$

The rational norm of $r$ in $K$ is $-3/52$, so $r$ is not a square in $K$. Conjugation of the quadratic extension $K(\sqrt r)/K$ exchanges the two new points and fixes every original point. Any old secant containing one intersection would contain both, hence would be the perpendicular bisector of $cd$. Direct substitution shows that none of the eight old points is equidistant from $c$ and $d$. Thus the nine points are in general position and the new point supplies two more unit distances.

The [witness checker](nine_witness.py) verifies the 56 old area determinants, all old squared lengths and the perpendicular-bisector test with rational arithmetic in $K$. For the census, keep [nine.py](nine.py), [quartic.py](quartic.py), and [graph_audit.py](graph_audit.py) together and run `python nine.py graph9.g6 17`. It verifies candidate completeness and identifies its sole survivor by canonical labeling. The [four-neighbour result](https://github.com/lefttosolve2/open-math-agents/pull/124715#issuecomment-7649382639) concerns minimum degree. The present result determines the maximum total edge count.
