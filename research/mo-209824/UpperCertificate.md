# Finite upper certificate for enclosing lattice parallelograms

Let \(F\) be a convex lattice polygon of positive area \(A\). Let \(M(F)\) denote the minimum area of a lattice parallelogram containing it. The finite certificate proves \(M(F)\le 32A/15\). The example \(F_8\) attains equality, so the optimal universal constant asked for by Fedor Petrov is \(32/15\). All polygon areas in the enumeration are doubled, while the area of an enclosing parallelogram is its integer determinant. [Original question](https://mathoverflow.net/questions/209824/lattice-parallelogram-of-minimal-area-containing-convex-lattice-polygon) · [Elementary equality example](ScaleFamily.md)

## Bounding the search

Choose a reduced lattice basis for the width norm of \(F\). A unimodular affine change of coordinates, interchanging axes if necessary, puts \(F\) inside \([0,h]\times[0,w]\), touching all four sides. Here \(w\) is the lattice width, \(h\) is the lattice size with respect to the unit square, both are positive integers and \(w\le h\). The widths in directions \((1,1)\) and \((1,-1)\) are at least \(h\). Furthermore \(A\ge3wh/8\). [Soprunova, *Bounds on area involving lattice size*, Theorems 2.7 and 3.1](https://arxiv.org/pdf/2112.15134)

Take lattice vertices \(U=(u,0)\), \(V=(v,w)\) on the bottom and top edges. Relative to the line \(UV\), let \(l\) and \(r\) be the largest horizontal displacements of points of \(F\) to its left and right. The triangles obtained by joining the attaining points to \(U,V\) have disjoint interiors and combined area \(w(l+r)/2\). The lattice parallelogram with bottom segment \([u-\lceil l\rceil,u+\lceil r\rceil]\) and its translate by \(V-U\) at the top contains \(F\). Consequently
\[
 M(F)<2A+2w.
\]
If \(M(F)>\alpha A\), for \(\alpha>2\), the doubled area \(S=2A\) therefore obeys
\[
 \left\lceil\frac{3wh}{4}\right\rceil\le S\le
 \min\left(\left\lceil\frac{2wh}{\alpha}\right\rceil-1,\
           \left\lceil\frac{4w}{\alpha-2}\right\rceil-1\right).
\]
The first upper bound uses the enclosing rectangle of area \(wh\). In particular \(h<16/(3(\alpha-2))\). At \(\alpha=32/15\) this gives \(h\le39\), to be checked with \(1\le w\le h\).

## Reducing to six support lines

Take *any* four contacts \((0,l),(h,r),(b,0),(t,w)\) of \(F\) with the four box sides. Their boundary-ordered quadrilateral has doubled area
\[
 wh-(t-b)(r-l)\le S.
\]
Every possible counterexample satisfies \(S<wh\), so \((t-b)(r-l)>0\) for every choice. The contacts on the two pairs of sides can be chosen independently. Thus either all top contacts lie strictly to the right of all bottom contacts and all right contacts strictly above all left contacts, or both inequalities reverse. Reflection in a horizontal midline puts us in the first case. Width in \(x+y\) then exceeds \(h\), as is already seen from the left and right contacts.

Write \(\min_F(x-y)=-k\), \(\max_F(x-y)=h-j\). Both extrema are integers. The left, right and horizontal bounds give \(0\le j,k\le w\). Width in \(x-y\) is at least \(h\), so \(j\le k\). The half-turn \((x,y)\mapsto(h-x,w-y)\) preserves the chosen contact ordering and changes \((k,j)\) to \((w-j,w-k)\). It suffices to inspect \(0\le j\le k\le w\) with \(j+k\le w\). For each pair, the box clipped by \(-k\le x-y\le h-j\) has six supporting lines that \(F\) must meet. A clipped corner can degenerate to a point; in that case the specified extremum forces that point.

## Certifying each box

The program keeps a set of required grid points and a pool containing all possible vertices. Each node represents every polygon containing the required points whose vertices come from the pool. Write \(I\) for the convex hull of the required points and \(O\) for the convex hull of the pool.

1. Discard a pool point if adjoining it to \(I\) exceeds the upper area bound or contradicts the strict ordering of specified opposite contacts. A parallelogram of area \(B\) containing \(O\) improves the local upper bound for a counterexample to \(S\le\lceil 2B/\alpha\rceil-1\). Every such parallelogram is constructed explicitly in integral coordinates.
2. Lower bounds for \(S\) include the reduced-box bound, \(2A(I)\) and the minimum area required by the six contacts. The contacts occur in cyclic order along the six sides. On a side with required points retain both ends of their required segment. On any other side let its contact vary over the interval from the first to the last available point on that side. The signed doubled area of this cyclic list is affine in *each individual free contact*, with the others held fixed. Its minimum is attained with each free contact at an interval endpoint. A two-state dynamic program evaluates this minimum, including the cyclic closing edge. Every polygon represented by the node contains one of the eligible contact polygons. If any support has no remaining candidate or the lower bound exceeds the upper bound, the node closes.
3. If a support is not met by the required points, its possible contacts give a list of points of which at least one must belong to any eligible polygon. A second source of such lists is a witnessed lattice parallelogram of area at most \(\lfloor\alpha S_{\min}/2\rfloor\) containing \(I\), where \(S_{\min}\) is the node's lower bound. If it contains \(O\), it certifies that whole node. Otherwise, a counterexample must contain some pool point outside it. All these witnesses use lattice corners; the code checks the defining determinant or strip inequalities exactly. Choosing the shortest available compulsory list changes only the search order.
4. For a compulsory list \(p_1,\ldots,p_s\), child \(i\) includes \(p_i\) and excludes each earlier \(p_j\). This covers every eligible polygon by the first chosen point it contains. If there is no such list, split on keeping or removing an optional vertex of \(O\). If none remains, \(I=O\), so the polygon is determined and its enclosure can be tested exhaustively.

The strip witnesses use unimodular coordinates \((x',y')\) and a positive integer height \(H\), an integer horizontal displacement \(s\) from bottom to top, and a nonnegative integer horizontal side length \(L\). The inequalities are
\[
 y_0\le y'\le y_0+H,\qquad
 Hc\le Hx'-s(y'-y_0)\le H(c+L),\qquad c\in\mathbb Z .
\]
The corresponding four vertices are lattice points. The other inexpensive witnesses complete a triangle of required lattice vertices to a parallelogram. Missing any inexpensive witness can only increase the search.

The terminal test includes every lattice parallelogram with area \(N\) at most the specified limit. Take an inscribed triangle with two sides \(a,b\) and maximal doubled area \(D=|\det(a,b)|\). A triangle contained in a parallelogram of area \(N\) has \(D\le N\), as follows by maximizing its vertexwise affine determinant in a unit square. For either parallelogram side \(z\), the determinant widths give \(|\det(z,a)|,|\det(z,b)|\le N\). Inverting the two equations bounds \(|z_i|\le N(|a_i|+|b_i|)/D\) in each coordinate. Enumerate these vectors up to sign, pair them with positive determinant, and check their determinant ranges on the polygon. For a candidate pair \(u,v\) of determinant \(N\), let \([l_u,h_u]\) be the range of \(\det(u,p)\) over the vertices, and define \([l_v,h_v]\) similarly. Integers \(b,c\) in
\[
 h_u-N\le b\le l_u,\qquad -l_v-N\le c\le-h_v
\]
represent the prospective origin \((cu+bv)/N\). Checking that both coordinates are integral is necessary and sufficient for containment. A node limit reports an inconclusive result, never a successful certificate.

## Reproduction

Run \(\texttt{node RunCertificate.mjs}\) from the directory containing the source and driver. On Windows the driver uses the .NET Framework compiler. On systems with Mono it uses \(\texttt{mcs}\) and \(\texttt{mono}\). The compiler can also be selected with the \(\texttt{CSC}\) environment variable. The driver requires checked integer arithmetic at compilation. It rejects missing rows, repeated widths, a limited or unresolved search, and any process failure. As a negative control it first checks that the smaller factor \(17/8\) fails on the \(8\times8\) box. [Upper-bound source](BoxCertificate.cs) · [Verification driver](RunCertificate.mjs) · [Lower-bound hexagon](LatticeHexagon.md)

The checked run passed all 780 boxes and visited 9,615,692 nodes. The negative control rejected \(17/8\) in 11 nodes. A separate run without arithmetic overflow checks produced the same total, and the per-height totals from the checked run are recorded alongside the source. [Checked run output](checked-run.txt)
