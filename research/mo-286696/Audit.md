# A projective certificate for the degree-nine optimum

The maximum for \(A=\left(\begin{smallmatrix}-1&1&1\\0&-2&1\\0&0&-3\end{smallmatrix}\right)\) is the unique root in \((0.63,0.64)\) of the degree-nine polynomial below. Its splitting field has Galois group \(S_9\). The calculation in the companion file uses spectral projectors and homogeneous critical equations throughout.

Write \(L(P)=-AP-PA^\top\). For any real symmetric \(P\),
\[
\operatorname{tr}(P L(P))=\operatorname{tr}(-(A+A^\top)P^2).
\]
The leading principal minors of \(-(A+A^\top)\) are \(2,7,34\), so this is strictly positive for \(P\ne0\). Since \(L\) is invertible, \(F(X)=\operatorname{tr}(X\,L^{-1}(X))\) is strictly convex. Spectral decomposition of any trace-one positive semidefinite \(X\) now shows that a maximum occurs at a projector \(vv^\top\) with \(v^\top v=1\).

Let \(N=v^\top v\), \(v=(x,y,z)^\top\). The spectral projectors of \(A\) for eigenvalues \(-j\), \(1\le j\le3\), are \(E_j=\prod_{l\ne j}(A+lI)/(l-j)\). Put \(q_j=v^\top E_jv\). The three quadratics are \(x^2+xy+xz,\ -xy-xz+y^2+yz,\ -yz+z^2\). The Lyapunov integral gives
\[
f(v)=60F(vv^\top)=60\int_0^\infty(v^\top e^{sA}v)^2\,ds
      =60\sum_{j,l=1}^3 q_jq_l/(j+l).
\]
If \(t\) is a real stationary value of \(f/(60N^2)\), the homogeneous cubics \(g_j=\partial_j(f-60tN^2)\) vanish simultaneously at a nonzero real vector.

Index the 36 monomials of degree seven in \(x,y,z\) by their exponent vectors \(m\). For a fixed ordering of \(x,y,z\), let \(j\) be the first coordinate in the ordering with \(m_j\ge3\), which exists because \(7>2+2+2\). Form a matrix \(M(t)\) with one row per \(m\), containing the coefficients of \(v^{m-3e_j}g_j\) in the degree-seven basis. Evaluation at any simultaneous nonzero root supplies a nonzero kernel vector. Hence every stationary value is a zero of each of these determinants, regardless of the ordering.

The entries of \(M(t)\) are affine integral polynomials. Its determinant has degree at most 36, so its values at the integers 0 through 36 determine it exactly. For the orderings \((x,y,z),(x,z,y),(y,x,z)\), the polynomial gcd of the three determinants is proportional to \((12t-1)^4P(t)\), with
\[
\begin{aligned}
P(t)={}&7036591977529344000000t^9-12471029730902016000000t^8\\
 &+9012024340834959360000t^7-3586285983792015360000t^6\\
 &+879232995092066112000t^5-138992333114010988800t^4\\
 &+14259188684824077384t^3-920123214708070812t^2\\
 &+34046441306911374t-553013811957577 .
\end{aligned}
\]
The value at \(v=e_1\) is \(1/2\), and a maximum exists by compactness, so the optimum must be a root of \(P\). Sturm counting gives three real roots, one in each of \((0.14,0.15)\), \((0.22,0.23)\) and \((0.63,0.64)\). Thus the optimum is the largest real root.

Over \(\mathbf F_{11},\mathbf F_{23},\mathbf F_{31}\) the squarefree factor degrees are respectively \((1,1,2,5),(2,7),(9)\). The last reduction gives irreducibility over the rationals. The factorization types give permutations of each indicated type in the Galois group. Its action on nine roots is transitive. Any nontrivial block system would have three blocks of size three. The group preserving this partition has order \((3!)^4\), incompatible with the element of order 14 supplied by the middle prime. Thus the group is primitive. Taking the fifth power of the permutation supplied by the first prime gives a transposition. The graph of all its conjugates has an edge and its components are blocks. Primitivity forces this graph to be connected, and transpositions along a connected graph generate the full symmetric group. The optimum consequently cannot be expressed in radicals over the rationals.
