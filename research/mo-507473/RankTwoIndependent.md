# A mapping-cone check of the first integral group at size two

Let \(Y_m=S((\mathbb R^3)^m)/SO(3)\). The unitary matrix space \(X_{2,m}\) is homotopy equivalent to \(\Sigma^{m-1}Y_m\) for \(m\ge2\). The first integral group computation admits a short proof independent of the Borel construction.

Let \(T=SO(2)\subset SO(3)\) fix the vertical unit vector \(e_3\). For \(m\ge3\), define
\[
 D_m=S((\mathbb R^3)^{m-1})/T,\qquad
 f_m:D_m\longrightarrow Y_{m-1}
\]
by forgetting the choice of vertical axis, that is, by passing to the larger group's orbits. Then \(Y_m\) is the mapping cone of \(f_m\). Indeed, write the last vector as \(r e_3\) after a rotation. For \(0<r<1\), the orbit data is \(r\) and a point of \(D_m\), obtained by normalizing the other vectors by \(\sqrt{1-r^2}\). At \(r=0\) the points are identified by \(f_m\), and at \(r=1\) every point is identified. This gives a continuous map from the compact mapping cone to the Hausdorff quotient, bijective by the same description.

Each previous vector has one vertical real component and one horizontal complex component. Thus
\[
 D_m\cong S^{m-2}*\mathbb CP^{m-2}=\Sigma^{m-1}\mathbb CP^{m-2}.
\]
Its first positive homology is in degree \(m+1\). For all \(m\ge5\), the mapping-cone sequence therefore identifies \(\widetilde H_i(Y_{m-1};\mathbb Z)\) with \(\widetilde H_i(Y_m;\mathbb Z)\) for \(i\le5\).

It remains to examine \(m=4\), where \(Y_3\cong S^5\) by the double of the trace-one Gram body. The subspace \(D'\subset D_4\) on which the third of the three vectors has zero horizontal part is \(S^2*\mathbb CP^1\cong S^5\). It represents the bottom homology generator of \(D_4\cong S^2*\mathbb CP^2\), by the standard linear inclusion of \(\mathbb CP^1\).

The restriction \(D'\to Y_3\) has degree of absolute value two. Take any triple of linearly independent vectors on the unit sphere. Its third vector can be rotated to either vertical ray, and the freedom for each choice is exactly \(T\). This gives two preimages. Each is a local homeomorphism point: near the triple's orbit, a representative can be chosen continuously by a local section of the free \(SO(3)\)-action, and one can continuously rotate its nonzero third vector to a designated vertical ray in a neighborhood. The involution interchanging the preimages is induced by a half-turn about a horizontal axis. On all three vertical coordinates it is multiplication by \(-1\), and on the two unrestricted horizontal complex coordinates it is complex conjugation (choose the real horizontal axis for the half-turn). Its action on \(S^2*\mathbb CP^1\) has degree \(+1\), since the antipodal map of \(S^2\) and conjugation on \(\mathbb CP^1\) both have degree \(-1\). The two local degrees therefore agree, proving the degree claim.

It follows from the mapping-cone sequence that \(Y_4\) has zero reduced integral homology in degrees below five and \(H_5(Y_4;\mathbb Z)=\mathbb Z/2\), as do all \(Y_m\) with \(m\ge4\). Suspending and applying Hurewicz gives the first nonzero \(\pi_{m+4}(X_{2,m})=\mathbb Z/2\); for \(m=3\) it gives \(\pi_7(X_{2,3})=\mathbb Z\).

The shape-space homology is treated in Kendall, Barden, Carne and Le, chapter 5. Schütz independently proves that these \(Y_m\) are 4-connected via his Theorem 1.1 at \(d=4\) and Proposition A.1, with polygon length vector \((1,\ldots,1,m)\) of length \(m+2\). [Kendall et al., shape-space homology](https://onlinelibrary.wiley.com/doi/10.1002/9780470317006.ch5) · [Schütz, *Homology of moduli spaces of linkages in high-dimensional Euclidean space*](https://msp.org/agt/2013/13-2/agt-v13-n2-p19-s.pdf)
