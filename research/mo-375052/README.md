# The covering radius and deep holes of \(D_n\otimes E_8\)

Use the normalization in which roots have squared length two. For every \(n\ge12\),

\[
                 \rho(D_n\otimes E_8)^2=n+1.
\]

For \(n\ge12\) there are exactly **17,280 deep holes modulo the tensor lattice**. To obtain all of them, take a deep hole \(h\) of \(E_8\) in the Voronoi cell of zero. Choose \(b_1,\ldots,b_n\in E_8\) with \(\langle 2h,\sum_i b_i\rangle\) odd. The resulting points are \((h+b_1,\ldots,h+b_n)\). For example take \(h=e_8\), \(b_1=(1/2,\ldots,1/2)\), and \(b_i=0\) for \(i>1\). The cutoff is a sufficient bound. A [finite formula for every fixed base lattice](Stabilization.md) and [the exact eventual Leech-lattice radius](Leech.md) accompany this calculation. The choice \(L_n=D_n\) supplies one growing family in the [original question](https://mathoverflow.net/questions/375052).

## The checksum

For every lattice \(B\), in the orthogonal sum of \(n\) copies of its ambient space,

\[
 D_n\otimes B=\{(b_i)\in B^n:\ \sum_i b_i\in2B\}.
\]

Indeed \(D_n\) has basis \(e_i-e_n\) for \(i<n\), together with \(2e_n\). Write \(G=B/2B\). For any input \(x=(x_i)\) and residue \(r\in G\), put \(w_i(r)=d(x_i,r+2B)^2\), using any representative of \(r\). Starting with \(F_0(0)=0\), \(F_0(r)=+\infty\) for \(r\ne0\), recursively compute
\[
 F_i(s)=\min_{r\in G}\{F_{i-1}(s-r)+w_i(r)\}.
\]
Then \(F_n(0)\) is the exact squared distance, and backtracking recovers a closest tensor-lattice point. This involves \(n|G|\) constituent closest-point queries and at most \(n|G|^2\) additions and comparisons. This is the single-parity-check lattice construction and its usual decoding trellis. Our covering-radius argument below uses the geometry of the constituent lattice. [Corlay, Boutros, Ciblat and Brunel, §III.A and §IV](https://perso.telecom-paristech.fr/ciblat/docs_research/journals/ieee_tit2022_decoding.pdf)

## Eight residue choices

Write \(B=E_8=D_8\cup(u+D_8)\), \(u=(1/2,\ldots,1/2)\), and \(h=e_8\). The affine Weyl group carries any point to the standard fundamental simplex in the Voronoi cell of zero. Its nine vertices are zero, \(h\), and seven other points of squared norm strictly below one. All deep holes are affine images of \(h\). Its 16 nearest sites are \(h\pm e_j\). Integer sites are at odd integer squared distances from \(h\), and every half-integral site has squared distance at least two; that bound is attained by \(u\). [Conway and Sloane, §III.E, Fig. 9(a)](https://neilsloane.com/doc/Me82.pdf#page=9) · [Bachoc, Moustrou, Vallentin and Zimmermann, Theorem 3.8 and Appendix A.3.1](https://doi.org/10.1017/fms.2026.10169)

Put \(C=\{0\}\cup\{e_8+e_j:1\le j\le7\}\), \(C_6=C\setminus\{e_8+e_1\}\) and \(C_8=C\cup\{u\}\). For a point \(v\) in the simplex set \(\delta(v)=1-\|v\|^2=1-d(v,B)^2\). The excess cost of using site \(b\) is the affine function \(L_b(v)=\|b\|^2-2\langle b,v\rangle\). Let \(A_6,A_7,A_8\) denote the maxima of \(L_b\) on \(C_6,C,C_8\), respectively. Throughout the simplex,
\[
                 6A_6(v)+A_7(v)+A_8(v)\le1+15\delta(v).
\]
The left side is convex and the right side is strictly concave, so checking the vertices suffices. At \(0\) the sides are both 16, and at \(h\) both are one. At the other seven vertices the ratios \((6A_6+A_7+A_8-1)/\delta\), in the order \(v_1,\ldots,v_7\) of Bachoc et al., are \(0,10,-9,11,12,13,14\), respectively. Thus equality occurs only at zero and \(h\). The [alcove certificate](Alcove.lean) checks the finite inequalities with exact arithmetic using the published simplex coordinates.

The seven nonzero elements of \(C\) are independent modulo \(2B\). A sum indexed by a nonempty proper subset has both even and odd coordinates. The sum of all seven has coordinate sum 14. Elements of \(2B\) have coordinates of uniform parity and coordinate sum divisible by four. Thus \(C\) spans the hyperplane \(D_8/2B\) in the eight-dimensional binary vector space \(G\); adding \(u\) spans \(G\). Transport by an affine lattice isometry gives three allowable residue sets of respective affine dimensions six, seven and eight at each input. Translation may change their common residue offset; it preserves dimensions and excess costs.

Choose six coordinates to use the first set, a seventh to use the second, and an eighth to use the third. Their allowable residues sum to all of \(G\). Translate each set to contain zero. From each of the first six sets take a vector outside the span of those already chosen; these spans have dimensions zero through five. Use the seventh set to extend to dimension seven, then the eighth to reach dimension eight. Choosing each vector or zero realizes every checksum. Translating back preserves surjectivity. The [checksum certificate](Checksum.lean) treats the finite-group argument.

## Radius and equality

For arbitrary \(x\), set \(\delta_i=1-d(x_i,B)^2\) and \(\Delta=\sum_i\delta_i\). Assign the eight roles uniformly to distinct coordinates. Averaging the three costs over these assignments and applying the simplex inequality shows that some assignment costs at most \(1+15\Delta/n\) in excess of independent nearest-site choices. Fix nearest sites on the remaining coordinates and use the eight assigned coordinates to get checksum zero. It gives the deterministic bound
\[
 d(x,D_n\otimes E_8)^2\le n+1-(1-15/n)\Delta,\qquad n\ge8 .
\]
For \(n\ge15\) the right side is at most \(n+1\). In the example at the start, every closest site lies in \(D_8\) in the last \(n-1\) coordinates and in \(u+D_8\) in the first. Their sum cannot belong to \(2B\subset D_8\). At least one coordinate pays the next-shell penalty of at least one, proving the matching lower bound. For \(n>15\), equality in the global bound forces \(\Delta=0\).

When \(n=15\), equality still requires equality in each simplex inequality. Each coordinate must therefore be a hole or a lattice point. If there are one to seven lattice-point coordinates, at least eight hole coordinates remain. They can fix the checksum at cost at most one, strictly below the target of 16 after accounting for the lattice-point coordinates. If at least eight coordinates are lattice points, use just one of them to fix the checksum at squared cost at most four, since the covering radius of \(2E_8\) is two. The total is again strictly below 16. Thus all coordinates of every maximizer are base-lattice deep holes for \(n\ge15\).

It remains to determine when the nearest sites at such a tuple can achieve checksum zero. At each coordinate their residues affinely span a hyperplane \(H_i\). If two hyperplanes differ, reserve one, \(H_k\), for the last step. From the other distinct hyperplane's normalized support take a vector outside \(H_k\); six other coordinates can successively extend this vector to seven independent choices. Their span differs from \(H_k\), so the reserved support supplies an eighth independent vector. The nearest residues then realize every checksum. If every \(H_i=H\), seven coordinates suffice to fill \(H\) after normalization, so the complete sum of nearest supports is exactly one coset of \(H\). If it excludes zero, the next-shell penalty gives distance squared at least \(n+1\). This proves the residue characterization in both directions.

For a representative \(h\) nearest zero, \(H=(2h)^\perp\) for the lattice pairing modulo two. For \(h=e_8\), pairing with \(2e_8\) detects exactly the half-integral coset, and orthogonal lattice symmetries carry this identity to every such representative. Unimodularity makes the pairing on \(B/2B\) nondegenerate. A nonzero binary functional is determined by its kernel, and \(2h\equiv2h'\pmod{2B}\) is equivalent to \(h-h'\in B\). Thus the hyperplanes coincide exactly when all hole coordinates are translates of the same hole by lattice vectors. For a common representative \(h\) nearest zero, the sum of nearest supports is \((\sum_i b_i)+H\). This gives the odd-pairing test above.

Finally the Voronoi cell of \(E_8\) has 2,160 deep vertices, and every deep vertex belongs to 16 cells, one per nearest lattice site. Double counting incidences modulo \(B\) gives \(2160/16=135\) hole classes. For each such class the residue of \(\sum_i b_i\) distinguishes the \(256=|B/2B|\) possible lifts modulo \(D_n\otimes B\). Exactly 128 give odd pairing. The total is \(135\cdot128=17,280\). [Conway and Sloane, §III.E](https://neilsloane.com/doc/Me82.pdf#page=9)

## A cutoff of twelve

The same eight supports give a smaller sufficient cutoff after dividing the simplex by \(v_8=1/2\). Use nested sets consisting of zero and the last \(k\) sites in the list \(e_8+e_1,\ldots,e_8+e_7\) for roles \(k=1,\ldots,7\). Use \(C_8\) for the eighth. The successive dimensions still suffice for the independent-vector argument. Let \(F(v)\) be the sum of the eight maximum excess costs. The chamber coordinates satisfy \(v_1\le\cdots\le v_7\), and zero is nearest, so
\[
 F(v)=\sum_{j=1}^7 L_{e_8+e_j}(v)+\max\{L_{e_8+e_1}(v),L_u(v)\}.
\]
Every nonzero original vertex lies in \(v_8\ge1/2\). Each new cut vertex is the intersection of an edge from the origin to a nonzero vertex with the cutting plane. On the upper part, \(F\le1+12\delta\), with equality only at \(h\) and \(p=(0,0,0,0,0,0,1/2,1/2)\). On the lower part, \(\|v\|^2\le1/2\), with equality only at \(p\). These inequalities follow by convexity from their values at the clipped vertices; strict convexity of squared norm excludes further equality points. The exact vertex tests are \(\texttt{upper_vertices}\) and \(\texttt{cut_vertices}\) in the [alcove certificate](Alcove.lean).

Call a coordinate good when \(\delta_i\le1/2\). It lies in the upper part after transport. If at least eight coordinates are good, use eight distinct roles chosen just among those. The mean deficit among good coordinates is at most \(\Delta/n\). Averaging the nested costs gives squared distance at most \(n+1-(1-12/n)\Delta\). If fewer than eight are good and \(n\ge12\), at least five have deficit greater than \(1/2\). Use nearest sites except in one minimum-deficit coordinate, which can fix the checksum at squared cost at most four. The resulting total is at most \(n+3-(\Delta-\min_i\delta_i)<n+1\), because at least four of the other deficits exceed \(1/2\).

At \(n=12\), equality in the averaging argument forces every coordinate to be good (a bad coordinate strictly raises the overall average), and every simplex inequality to be an equality. Hence only the two types \(h,p\) remain. If one to four coordinates have type \(p\), eight holes remain to fix the checksum at cost at most one and the \(p\)-deficits make the bound strict. With five or more coordinates of type \(p\), removing a minimum deficit leaves total deficit greater than two, and the single-coordinate bound is strict again. This proves the claimed radius and the same complete list of deep holes for \(n\ge12\).

