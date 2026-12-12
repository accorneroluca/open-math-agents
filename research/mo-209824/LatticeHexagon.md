# A lattice hexagon requiring an enclosing parallelogram of area \(32/15\) times its area

Fedor Petrov asks for the least universal area ratio for enclosing a convex lattice polygon in a lattice parallelogram. The six vertices
\[
 (6,1),\ (0,8),\ (1,8),\ (8,7),\ (8,6),\ (7,0)
\]
in boundary order give a lower bound of \(32/15\). Their convex hexagon \(F\) has area 30 by the shoelace formula. Its smallest enclosing lattice parallelogram has area 64, attained by \([0,8]^2\). [Original question](https://mathoverflow.net/questions/209824/lattice-parallelogram-of-minimal-area-containing-convex-lattice-polygon)

To establish minimality, suppose \(P=O+[0,1]u+[0,1]v\) contains \(F\), with \(O,u,v\) lattice vectors. Choose signs and order so the vectors are in the upper half-plane (include the positive horizontal ray) and \(N=\det(u,v)>0\). Changing the signs moves \(O\) to another lattice corner. The triangle with vertices \((0,8),(8,7),(7,0)\) has doubled area 57. A triangle contained in a parallelogram has area at most half the parallelogram's area: after an affine transformation to the unit square the determinant is affine in each vertex separately, so a maximum is attained at three square corners. Thus \(N\ge57\).

For either side \(z=(x,y)\), the range of \(\det(z,p)\) over \(p\in P\) has length \(N\). Applying this to the three indicated vertices gives \(|x+8y|\le N\) and \(|8x+7y|\le N\). If \(N\le63\), inversion gives \(|x|\le15N/57<17\), \(|y|\le9N/57<10\). There are 105 nonzero sign-normalized vectors in this box whose determinant range on all six vertices has length at most 63.

For a candidate side \(z\), let \(l_z,h_z\) be the minimum and maximum of \(\det(z,p)\) over the six vertices. For each unordered pair of different candidate sides, put them in positive determinant order \(u,v\) and retain it precisely when \(57\le N=\det(u,v)\le63\) and both ranges \(h_u-l_u,h_v-l_v\) are at most \(N\). The complete count is

| \(N\) | 57 | 58 | 59 | 60 | 61 | 62 | 63 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Admissible side pairs before translation | 0 | 3 | 3 | 3 | 3 | 3 | 3 |
| Lattice origins giving containment | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

For the second row, put \(b=\det(u,O)\), \(c=\det(O,v)\). Containment is precisely
\[
h_u-N\le b\le l_u,\qquad -l_v-N\le c\le-h_v.
\]
The origin satisfies \(NO=cu+bv\). Enumerate these short integer intervals and test divisibility of both coordinates by \(N\). The accompanying program reproduces the table using only integer arithmetic.

One can also see the obstruction from the hexagon's cyclic symmetry \((x,y)\mapsto(y,15-x-y)\). At each \(N=56+r\), \(2\le r\le7\), the three candidate pairs are the symmetry images, up to signs and ordering, of \(u=(1,7),v=(-8,r)\). For this pair the intervals reduce to \(c=7r\), \(-48-r\le b\le-50\), so
\[
 O_y=\frac{r(49+b)}{56+r}.
\]
Its numerator lies between \(-r(r-1)\) and \(-r\), strictly between \(-N\) and 0. No lattice origin is possible. This proves the claimed minimum, and the optimal universal constant is at least \(64/30=32/15\).

The Lean file checks the determinant obstruction by kernel reduction and proves that changing the lattice generators' signs and order preserves the argument. Its square witness attains determinant 64. [Lean certificate](LatticeHexagon.lean) · [Integer enumeration](CheckHexagon.mjs)
