# Open families for all three types of intrinsic diameter endpoints

For every \(n\ge6\), the space \(\mathcal P_n\) of convex three-dimensional polytopes with \(n\) vertices contains three nonempty open sets distinguished by their intrinsic diameters. In the first, **every** diametral pair has two nonvertex endpoints. In the second, every such pair has exactly one vertex endpoint. In the third there is a unique diametral pair and its two endpoints are vertices. The last two constructions work already for \(n=4,5\). Thus all three classes in Joseph O'Rourke's question have interior for \(n\ge6\). Any probability law with full support gives each class positive probability, including the Gaussian coordinate model conditioned on all sampled points being vertices. The actual proportions depend on the law. [Original question and topological conjecture](https://mathoverflow.net/questions/428356)

For example, choose a probability law supported on one of the three open neighborhoods and mix it with weight \(\varepsilon>0\) of any full-support law. The resulting law still has full support, assigns at least \(1-\varepsilon\) to the selected type, and at most \(\varepsilon\) to each other type. Smooth localized densities in vertex coordinates work as well. This gives a concrete reason that a measure or sampling rule matters even after one fixes \(n\).

## A quantitative gap in a prism

Let \(K\) be a convex planar polygon of perimeter \(p\), Euclidean diameter \(d\), and inradius \(r>0\). Consider the right prism \(P=K\times[0,h]\) with its intrinsic surface distance. Write \(e_P(z)=\max_{w\in\partial P}d_{\partial P}(z,w)\) for eccentricity and \(\Delta(P)\) for the intrinsic diameter. An incenter \(c\) in the two caps satisfies
\[
d_{\partial P}((c,0),(c,h))=h+2r.
\]
Every connecting path must travel at least \(r\) to reach the side and at least \(r\) after leaving the side, and its intermediate portion changes height by \(h\). The path through a nearest side point and its vertical translate attains the bound.

For every vertex \(v\) one has
\[
 e_P(v)\ \le\ \max\{d,\,\sqrt{h^2+(p/2)^2}+r\}.
\]
On the lateral surface use arclength around the boundary of \(K\) and vertical height. These are flat cylinder coordinates of circumference \(p\), so any lateral target can be reached from \(v\) in length at most \(\sqrt{h^2+(p/2)^2}\). For a point in the opposite cap, first go to a closest boundary point in its cap and then add at most \(r\) inside the cap. A point in the same cap costs at most \(d\). In fact the cylinder-plus-\(r\) bound applies to the eccentricity of every point on the lateral surface. Under the strict inequalities below, every diametral pair joins the interiors of opposite caps.

Thus all vertices have eccentricity strictly below the diameter whenever \(d<h+2r\) and \((p/2)^2<2hr+r^2\). For an equilateral triangle with inradius one and height \(h=20\), the diameter is at least \(22\), whereas every vertex has eccentricity at most \(1+\sqrt{427}<22\). O'Rourke suggested a tall triangular prism in the discussion. The strict gap excludes all vertex endpoints simultaneously and survives perturbation. [Prism example in the original discussion](https://mathoverflow.net/questions/428356#comment1101759_428356)

## Why the gap survives changes of shape

Let convex polytopes \(P_j\) converge in Hausdorff distance to a full-dimensional \(P\) containing the origin in its interior. There are \(\epsilon_j\downarrow0\) giving
\[
                  (1-\epsilon_j)P\subset P_j\subset (1+\epsilon_j)P.
\]
For example, use the Hausdorff error divided by the radius of a centered ball in \(P\) in the inequalities for support functions. Two consequences suffice:

1. If \(A\subset B\) are convex bodies, nearest-point projection maps \(\partial B\) onto \(\partial A\) and does not increase intrinsic path lengths. Indeed every point of \(\partial A\) has an outward normal ray which reaches \(\partial B\), and the ambient projection is nonexpansive. Thus \(\liminf_j\Delta(P_j)\ge\Delta(P)\).
2. If \(z_j\in\partial P_j\) tends to \(z\in\partial P\), then \(\limsup_j e_{P_j}(z_j)\le e_P(z)\). Take any outward unit normal \(u_j\) to \(P_j\) at \(z_j\). Its ray meets \(\partial((1+\epsilon_j)P)\) at \(y_j\) whose projection onto \(P_j\) is \(z_j\). The ray length is at most \(h_{(1+\epsilon_j)P}(u_j)-h_{P_j}(u_j)=o(1)\), where \(h_C\) is the support function. Projecting paths from \(y_j\) gives \(e_{P_j}(z_j)\le(1+\epsilon_j)e_P(y_j/(1+\epsilon_j))\). The last eccentricity tends to \(e_P(z)\): it is 1-Lipschitz in the intrinsic metric, which induces the usual topology on the fixed polyhedral surface.

If \(P\) has precisely \(n\) vertices and \(P_j\in\mathcal P_n\), their vertices can be labeled to converge to the vertices of \(P\). Each exposed vertex of the limiting polytope must have a vertex of \(P_j\) nearby, and the number of vertices is fixed. The preceding inequalities therefore show that \(\Delta(P)>\max_{v\ {\rm vertex}} e_P(v)\) defines an open subset of \(\mathcal P_n\).

To pass from \(n\) to \(n+1\), start with any polytope with this gap. On an incident facet choose a point \(z\) in its relative interior sufficiently close to a vertex that \(e_P(z)<\Delta(P)\). Lift \(z\) a short positive distance along the outward normal and take the convex hull with \(P\). The new point is exposed, and every old vertex stays exposed for a sufficiently small lift: its own strictly exposing functional already separates it from \(z\). The diameter and eccentricity inequalities show that the new vertex and all old vertices still have a strict gap. Iteration from the six-vertex prism proves the assertion for every \(n\ge6\).

## An open family with a unique vertex-to-vertex diameter

The complementary family follows from the sharp-tip criterion of Itoh, Vîlcu, Yuan and Zamfirescu (Theorem 4.4(i) of *Locating diametral points*). Two points of total angle at most \(2\pi/3\) determine a diameter. With two strict inequalities the pair is unique: if a diametral pair \(u,v\) omitted such a point \(x\), then in the Euclidean comparison triangle for \(u,x,v\) the side opposite \(x\) is longest. Its comparison angle is at least \(\pi/3\). The angle between shortest paths from \(x\) to \(u,v\) is at least the comparison angle on a convex surface, yet is bounded above by half the total angle at \(x\). This contradicts strictness. [Theorem 4.4 and its comparison argument](https://arxiv.org/pdf/1910.11638#page=8)

Take poles \(N,S\) on the vertical axis at heights \(h,-h\). Put all other vertices within distance \(R\) of the axis at heights \(|z|<h/10\), with \(h>20nR\). For \(n\ge5\) use the vertices of a regular \((n-2)\)-gon in the equatorial plane. For \(n=4\), use equatorial points \((1,0,0),(0,1,0)\), and let \(R=2\). At each pole all incident edges lie within angle \(\arctan(10R/(9h))\) of the axis pointing to the other pole. The total angle is at most \(2(n-1)\arctan(10R/(9h))<2\pi/3\). The sharp-tip criterion therefore forces \(N,S\) to be the unique diametral pair. These strict coordinate conditions persist when the vertices move slightly and the new axis is aligned with the two perturbed poles.

## An open family with exactly one vertex endpoint

Take a right pyramid of height \(h\) over a regular \((n-1)\)-gon with circumradius \(R\) and inradius \(r\). For \(h\) large its apex \(A\) has total angle at most \(2(n-1)\arctan(R/h)<2\pi/3\). The strict comparison argument forces every diameter to contain \(A\). The distance from \(A\) to each base vertex equals its Euclidean edge length \(\sqrt{h^2+R^2}\). In contrast, any path from \(A\) to the base center has length at least \(h+r\): it reaches the base boundary after descending height \(h\), then travels at least \(r\) to the center. For \(h\) sufficiently large the latter bound strictly exceeds every apex-to-vertex distance.

This conclusion persists even when the perturbed base vertices cease to be coplanar. The other vertices still lie in a small angular cone as seen from the apex, preserving its sharp-angle condition. For each labeled vertex pair \(a_j,b_j\to a,b\) the same outer-projection proof as above, lifting both endpoints, gives \(\limsup_j d_{\partial P_j}(a_j,b_j)\le d_{\partial P}(a,b)\). The diameter remains above the limiting apex-to-vertex distances by a strict margin. Together the one-pole and two-pole neighborhoods show that neither of those classes needs to be excluded by generic perturbations.

## The cap centers in the triangular example

There is a subtlety in the illustrative prism. In a right equilateral triangular prism, the face centers themselves do **not** realize its diameter, for any fixed \(h>0\). Here is a local check. If \(x,y\) are interior points of the lower and upper caps in base coordinates, their surface distance equals
\[
\min_{a,b\in\partial K}
 |x-a|+\sqrt{h^2+d_{\partial K}(a,b)^2}+|y-b|.
\]
After the final departure from the bottom cap and until first reaching the top, the path is on the lateral cylinder. Its preceding and following portions may be replaced by straight segments in the caps. Conversely every pair \(a,b\) gives such a path.

At \(x=y=c\), equality with \(h+2r\) requires \(a=b\) to be one of the three feet of the perpendiculars from \(c\) to the sides. Choose a vector \(v\) with nonzero component tangent to every side and put \(x=c+\delta v,\ y=c-\delta v\). For all sufficiently small \(\delta>0\), every minimizing pair \(a,b\) lies near one of those three foot pairs. This follows by compactness, continuity of the displayed objective, and the characterization of all its minimizers at \(\delta=0\). In each such neighborhood, \(a,b\) belong to the same edge and its short perimeter arc is the straight segment between them. Unfold that lateral face and the two caps. The length is at least the straight planar distance between the unfolded endpoints, namely
\[
 \sqrt{(h+2r)^2+(2\delta\,v\cdot u)^2}>h+2r,
\]
where \(u\) is the unit tangent of the side. The distances of \(x,y\) from its supporting line sum to \(2r\), which gives the first term. Thus arbitrarily small opposite displacements of the centers increase the distance. The vertex gap established above is independent of the exact location of a maximizing pair.

The five-shortest-path condition of O'Rourke and Schevon provides another check: the two cap centers here have only the three shortest paths through nearest side points. For tetrahedra, Itoh, Rouyer and Vîlcu show that at least one endpoint of every diameter is a vertex. The tall triangular prism has five faces, and all its diametral pairs are in face interiors. Together these facts give the minimum of five faces for the auxiliary question in the linked discussion. [Five-path condition, Lemma 6.1](https://users.cs.duke.edu/~pankaj/publications/papers/star-fold.pdf#page=20) · [Tetrahedron result, Lemma 4](https://arxiv.org/abs/1906.11965) · [Auxiliary question](https://mathoverflow.net/questions/486649)
