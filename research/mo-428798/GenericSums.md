# An exponential obstruction for point-dependent radii in generic Minkowski sums

Question 3 of Florian Lehner's problem allows the favorite radius to depend on the center. The subset-sum construction in the question starts with independently rotated segments and adds one point from each segment. The following bound covers independently rotated factors of arbitrary size, and still holds after taking an arbitrary subset of their sum. [Original question](https://mathoverflow.net/questions/428798/unit-distance-graphs-with-large-minimum-degree)

**Theorem.** Let \(B_1,\ldots,B_m\) be finite subsets of the plane. Suppose that for every \(b\in B_i\), every circle of positive radius centered at \(b\) contains at most \(\mu\) points of \(B_i\), where \(\mu\ge1\). For a generic choice of independent rotations \(z_1,\ldots,z_m\in S^1\), let \(S\) be any nonempty subset of \(z_1B_1+\cdots+z_mB_m\). If every \(x\in S\) has at least \(k>2\mu\) other elements of \(S\) on some circle centered at \(x\), then
\[
 |S|\ \ge\ (\mu+1)^{k/\mu}.
\]
Generic here means outside a finite union of zero sets of nonzero trigonometric polynomials in the rotation angles. In particular the conclusion holds for almost every choice of angles, whether or not its sum contains collinear triples.

For arbitrary finite subsets of circles one can take \(\mu=2\), independently of their sizes, because a circle with center on the containing circle intersects it in at most two points. Thus generic sums of cyclic factors require at least \(3^{k/2}\) sites for \(k\ge5\), including subsets selected to avoid collinear triples. For two-point factors the bound becomes \(2^k\) for \(k\ge3\), attained by the full generic sum of equal-length segments. The full unrestricted asymptotic question remains open.

## Which displacements can have the same length?

Identify the plane with \(\mathbb C\). A tuple \(x\in\prod_i B_i\) maps to \(\sum_i z_i x_i\). Outside a finite exceptional set of trigonometric equations this map is injective, since two different tuples give different linear polynomials. For each fixed \(x\) and pair of different target tuples consider their displacements \(u,v\) in the product. At a generic choice of the rotations, equality of the two squared distances entails the identity of their trigonometric polynomials. Uniqueness of Fourier coefficients gives
\[
 \sum_i |u_i|^2=\sum_i |v_i|^2,\qquad
 u_i\overline{u_j}=v_i\overline{v_j}\quad(i\ne j).
\]
There are finitely many such tuple pairs, so one generic choice suffices simultaneously.

If at least two coordinates of \(u\) are nonzero, the nonzero off-diagonal coefficients determine its entire support, which must also be the support of \(v\). For support size at least three, the moduli are determined, since for distinct supported \(i,j,h\),
\[
 |u_i|^2=|u_i\bar u_j|\,|u_i\bar u_h|/|u_j\bar u_h|.
\]
Once one entry \(v_i\) is chosen, all other entries are fixed by the cross products. There are at most \(\mu\) choices for \(v_i\), as \(x_i+v_i\) lies on one specified circle centered at \(x_i\). For support of size two, the diagonal sum and the cross product determine the two squared moduli as an unordered pair, by their sum and product. For any one coordinate there are at most two possible radii, giving at most \(2\mu\) target tuples in all. A radius occurring more than \(2\mu\) times must therefore have *all* its displacements supported on single coordinates.

## Counting neighbors in coordinate fibers

Lift \(S\) to its unique tuples, and take \(X\) uniformly distributed on them. At a point \(x\), let \(f_i(x)\) be the number of tuples in \(S\) that agree with \(x\) outside coordinate \(i\), including \(x\). In the \(i\)-th fiber the number of neighbors at the favorite radius chosen by \(x\) is at most \(\min(f_i(x)-1,\mu)\). The single-coordinate conclusion therefore gives
\[
 k\le\sum_i \min(f_i(x)-1,\mu).
\]
For each integer \(f\ge1\), \(\min(f-1,\mu)\le\mu\log f/\log(\mu+1)\), by monotonicity of \((f-1)/\log f\) for \(f>1\). Moreover \(H(X_i\mid X_{-i})=\mathbb E\log f_i(X)\) because the conditional distribution is uniform on the fiber. Taking expectations and using conditioning and the entropy chain rule yields
\[
 k\frac{\log(\mu+1)}{\mu}
 \le\sum_i H(X_i\mid X_{-i})
 \le\sum_i H(X_i\mid X_1,\ldots,X_{i-1})
 = H(X)=\log|S|.
\]
The bound follows.

## A bound for unrestricted sites in general position

If a no-three-collinear set of \(n\) points has favorite multiplicity at least \(k\ge8\) at every point, then \(n\ge1+k^3/512\). Choose one favorite circle per point and draw arcs between all cyclically consecutive sites on each circle. Each circle contributes at least \(k\) edges. A pair of sites is consecutive on at most two circles, since their centers lie on its perpendicular bisector. Keep one copy of each resulting edge, leaving a simple graph with \(e\ge nk/2\ge4n\). The drawing has at most \(2\binom n2=n(n-1)\) crossing pairs counted with multiplicity, since distinct circles have at most two intersections and each circle arc has a disjoint interior within its own circle. At multiple intersection points small local perturbations realize at most one crossing per pair there. The crossing lemma \(\operatorname{cr}\ge e^3/(64n^2)\) now gives the bound. [Crossing-lemma method for incidences](https://math.mit.edu/~lguth/PolyMethod/lect9.pdf)

The classical point-line inversion construction for total favorite-distance incidences cannot produce these minimum outdegrees in general position. Inversion sends its lines to circles all passing through one pole \(o\). At any site \(q\ne o\), at most two of these circles can meet, since all their centers would lie on the perpendicular bisector of \(oq\). If the pole is outside a site set and all favorite circles pass through it, the average outdegree is at most two. The simpler obstruction already applies before considering the other half of the usual incidence construction, whose points need not have many outgoing neighbors. The published favorite-distance work of Erdős and Fishburn allows collinear triples, while the general-position unit-distance construction of Swanepoel and Valtr imposes additional angle constraints on its rotations. [Erdős and Fishburn](https://doi.org/10.1016/0925-7721(95)00050-X) · [Brass, Moser and Pach, *Research Problems in Discrete Geometry*, §5.1](https://doi.org/10.1007/0-387-29929-7) · [Swanepoel and Valtr](https://personal.lse.ac.uk/swanepoe/swanepoel-valtr-unitdistance.pdf)
