# Exact lattice enclosures of a family of hexagons

For every integer \(k\ge3\), let \(F_k\) be the convex lattice hexagon whose vertices, in boundary order, are
\[
 (k-2,1),\ (0,k),\ (1,k),\ (k,k-1),\ (k,k-2),\ (k-1,0).
\]
Write \(M_k\) for the least area of a lattice parallelogram containing \(F_k\). Then
\[
       2A(F_k)=k^2-k+4,\qquad M_k=k^2.
\]
In particular \(F_8\) gives the ratio \(32/15\) by a direct geometric and arithmetic argument.

The shoelace sum gives the first identity. The square \([0,k]^2\) contains all six vertices. For the lower bound suppose \(P=O+[0,1]u+[0,1]v\) is a lattice parallelogram containing them with integer area \(N<k^2\). The three vertices
\[
 A=(0,k),\qquad B=(k,k-1),\qquad C=(k-1,0)
\]
form a triangle of doubled area \(D=k^2-k+1\), so \(D\le N\). Indeed, after mapping a parallelogram to a unit square, the oriented triangle determinant is affine in each vertex separately and reaches its maximum at three square corners.

For a vector \(z=(x,y)\), put \(\|z\|=\max(|x|,|y|,|x+y|)\). The unit ball is a hexagon with vertices \(\pm(1,0),\pm(0,1),\pm(1,-1)\). Checking pairs of these vertices gives
\[
                 |\det(z,z')|\le\|z\|\|z'\|.
\]
The affine lattice symmetry \(S(x,y)=(y,2k-1-x-y)\) cyclically permutes \(A,B,C\) and separately the other three vertices of \(F_k\). Its linear part is \(T(x,y)=(y,-x-y)\). The maps \(T\) and sign reversal generate the six rotations of the hexagonal unit ball. Reversing the sign of a parallelogram generator simply changes its choice of origin to another lattice corner.

Let \(z\) be either generator of \(P\). The range of \(\det(z,p)\), \(p\in F_k\), has length at most \(N\). This length is unchanged by applying \(T\) to \(z\), since \(F_k\) has the affine symmetry \(S\) and \(\det T=1\). It is also unchanged by replacing \(z\) by \(-z\). We may therefore check it in the sector \(x,y\ge0\), where \(\|z\|=x+y\). The two vertices \(A,C\) alone give a range of at least
\[
                kx+(k-1)y=(k-1)\|z\|+x.
\]
If \(\|z\|\ge k+1\) and \(x\ge1\), this is at least \(k^2\). If \(x=0\), the width in the first coordinate is \(k\), giving determinant range \(ky\). Thus both generators have norm at most \(k\). If either had norm at most \(k-1\), the determinant inequality above would give \(N\le k(k-1)<D\). Both have norm exactly \(k\). None is a corner of the radius-\(k\) hexagon, since the width in a corner direction is \(k^2\) by the same symmetry and the coordinate width \(k\).

If the two generators were on the same boundary edge up to sign, they could both be written \((a,k-a),(a',k-a')\) with \(1\le a,a'\le k-1\). Their determinant has absolute value \(k|a-a'|\le k(k-2)<D\). There remain three unoriented edge classes, cyclically permuted by \(T\). By rotating, reordering and choosing signs, any two distinct classes can be represented as
\[
 u=(a,k-a),\qquad v=(-t,k),\qquad 1\le a,t\le k-1.
\]
Now \(N=k^2-(k-a)(k-t)\). The width from \(A,C\) for the side \(u\) is already \(k^2-(k-a)\), so \(k-t=1\). If \(a=1\), then \(N=D\), but \(\det(u,A)-\det(u,(k,k-2))=D+1\). Consequently \(2\le a\le k-1\).

Apply \(T^2\), reverse the second original generator and reorder. The two sides become
\[
              U=(1,k-1),\qquad V=(-k,r),\qquad 2\le r=a\le k-1,
              \qquad N=k(k-1)+r .
\]
Let \(c=\det(O,V)\) and \(b=\det(U,O)\) for the corresponding lattice corner \(O\). The values \(\det(p,V)\) at \(C\) and \(B\) are \((k-1)r\) and \(k(k-1)+kr\); their difference is exactly \(N\). Since every \(\det(p,V)\) must lie in \([c,c+N]\), it follows that \(c=(k-1)r\). Likewise, using \(A\) and \((k,k-2)\) in \([b,b+N]\) gives
\[
                    k-N\le b\le -(k-1)^2-1 .
\]
From \(NO=cU+bV\) we obtain \(NO_y=r((k-1)^2+b)\). The numerator lies between \(-r(r-1)\) and \(-r\), strictly between \(-N\) and zero. This contradicts integrality of \(O_y\), proving \(M_k=k^2\).

The ratios within this family satisfy the exact identity
\[
 \frac{32}{15}-\frac{M_k}{A(F_k)}
      =\frac{2(k-8)^2}{15(k^2-k+4)}.
\]
The maximum within the family is attained precisely at \(k=8\). The additive excess \(M_k-2A(F_k)=k-4\) also shows
\[
 \lim_{k\to\infty}\sqrt{A(F_k)}
                \left(\frac{M_k}{A(F_k)}-2\right)=\sqrt2 .
\]
Thus the order \(A^{-1/2}\) in the uniform asymptotic upper estimate cannot be improved to \(o(A^{-1/2})\). [Upper estimate and finite certificate](UpperCertificate.md)
