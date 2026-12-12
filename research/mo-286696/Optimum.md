# Maximizing the Lyapunov trace functional

Ludwig asks for the maximum of \(F(X)=\operatorname{tr}(P_X X)\) over real symmetric \(X\succeq0\) with trace one, where \(A P_X+P_X A^\top=-X\) and \(A\) is real and Hurwitz. Two classes admit explicit answers. The first includes every real Hurwitz matrix of order two, regardless of its symmetric part. The second includes every real normal Hurwitz matrix, in any positive dimension. [Original question](https://mathoverflow.net/questions/286696)

## All matrices of order two

Write \(s=\operatorname{tr} A<0\), \(d=\det A>0\), and let \(\ell\le r\) be the eigenvalues of \(S=(A+A^\top)/2\). Then

\[
  \max_X F(X)=\frac{d+\ell^2}{-2ds}.
\]

One maximizer is \(X=vv^\top\), where \(v\) is any real unit eigenvector of \(S\) for \(r\).

**Why a maximizer has rank one.** The feasible set is compact and \(F\) is a quadratic form on the real symmetric matrices. Set \(M(t)=e^{At}\). The integral formula for the Lyapunov equation gives \(F(H)=\int_0^\infty\operatorname{tr}(M H M^\top H)\,dt\) for every symmetric \(H\), including indefinite \(H\). [Prior answer deriving the integral](https://mathoverflow.net/a/286760)

Choose an orthonormal basis in which \(A\) has equal diagonal entries. For example, rotate an orthonormal eigenbasis of \(S\) by 45 degrees. In that basis the matrix \(H=\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\) satisfies \(H A^\top H=A\), so \(H M^\top H=M\). Consequently

\[
 F(H)=\int_0^\infty\operatorname{tr}(e^{2At})\,dt
      =-\tfrac12\operatorname{tr}(A^{-1})=-\frac{s}{2d}>0.
\]

If \(X\) is positive definite, then \(X+\epsilon H\) and \(X-\epsilon H\) are feasible for sufficiently small \(\epsilon>0\). Their objective values sum to \(2F(X)+2\epsilon^2F(H)>2F(X)\). Thus every maximizer is singular and has rank one.

**Evaluating a rank-one point.** Put \(X=vv^\top\), \(\|v\|=1\), \(h=v^\top S v\), and \(y(t)=v^\top e^{At}v\). Then \(F(X)=\int_0^\infty y(t)^2\,dt\). Cayley–Hamilton gives \(y''=s y'-d y\) with \(y(0)=1\) and \(y'(0)=h\). Along this equation,

\[
  \frac{d}{dt}\frac{d y^2+(s y-y')^2}{-2ds}=-y^2.
\]

Both \(y\) and \(y'\) tend to zero. Integration gives \(F(vv^\top)=(d+(s-h)^2)/(-2ds)\). For \(h\in[\ell,r]\) and \(s=\ell+r<0\), the difference
\(\ell^2-(s-h)^2=(r-h)(h-\ell-s)\) is nonnegative. Taking \(h=r\) proves the formula.

For example, the stable shear \(A=\left(\begin{smallmatrix}-1&4\\0&-1\end{smallmatrix}\right)\) has \(s=-2\), \(d=1\), \(\ell=-3\), \(r=1\). Its exact maximum is \(5/2\), attained at \(v=(1,1)/\sqrt2\). Direct integration gives \(\int_0^\infty e^{-2t}(1+2t)^2\,dt=5/2\).

## Dissipative and normal matrices in any dimension

Suppose \(A+A^\top\preceq0\). For any real symmetric \(H\), let \(P=P_H\). Substituting \(H=-AP-PA^\top\) shows

\[
  F(H)=-\operatorname{tr}((A+A^\top)P^2)\ge0,
\]

because \(P^2\) is positive semidefinite. Thus \(F\) is a convex quadratic form. A spectral decomposition of any feasible \(X\) expresses it as a convex combination of rank-one projectors. Convexity shows that one of those projectors has value at least \(F(X)\). Hence the maximum is attained at a rank-one projector for this entire class.

If \(A\) is real and normal, use its real orthogonal block decomposition. The blocks have eigenvalues \(\alpha_j\pm i\beta_j\), with \(\beta_j=0\) for a real one-dimensional block and all \(\alpha_j<0\). This decomposition also gives \(A+A^\top\prec0\). For a real unit vector \(v\), let \(p_j\) be its squared norm in block \(j\). Then \(v^\top e^{At}v=\sum_j p_j e^{\alpha_j t}\cos(\beta_j t)\). Convexity of the square and \(\sum_j p_j=1\) bound the integral of the square by the largest single-block integral. A unit vector in a maximizing block gives equality. Therefore

\[
 \max_X F(X)=\max_j\left(-\frac{1}{4\alpha_j}
                    -\frac{\alpha_j}{4(\alpha_j^2+\beta_j^2)}\right).
\]

The two-dimensional formula also applies when dissipativity fails, as the shear illustrates. The general nonnormal, nondissipative case in dimension at least three remains outside these arguments.

The accompanying Lean file checks the polynomial energy identity, the endpoint comparison, and the positive-curvature comparison used in the two-dimensional proof.
