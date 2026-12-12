# Dimension three is the first in which a mixed covariance can be necessary

Let \(F_A(X)=\operatorname{tr}(P_X X)\), with \(A P_X+P_X A^\top=-X\), on real positive semidefinite matrices of trace one. There is a three-dimensional real Hurwitz matrix for which every maximizing covariance has rank at least two. Together with the rank-one result in dimensions one and two, this establishes the smallest possible dimension. [Original question](https://mathoverflow.net/questions/286696)

Take
\[
 A=\begin{pmatrix}-1&5&8\\-36&-1&0\\0&0&-2\end{pmatrix},\qquad
 X=\frac1{12}\begin{pmatrix}4&-1&1\\-1&7&2\\1&2&1\end{pmatrix}.
\]
The eigenvalues of \(A\) are \(-2,-1\pm6\sqrt5\,i\). With \(u=(1,2,1)^\top,\ w=(1,-1,0)^\top\), we have \(12X=uu^\top+3ww^\top\). Thus \(X\) is feasible and rank two. Its exact score is
\[
 F_A(X)=\frac{12505561}{19704384}>\frac{19}{30}.
\]
We show that every pure covariance has score below \(19/30\).

Use the coordinate order \(q(S)=(S_{11},S_{22},S_{33},S_{12},S_{13},S_{23})^\top\) for symmetric matrices and put \(W=\operatorname{diag}(1,1,1,2,2,2)\). The matrix of \(S\mapsto -AS-SA^\top\) in these coordinates is
\[
 L=\begin{pmatrix}
 2&0&0&-10&-16&0\\
 0&2&0&72&0&0\\
 0&0&4&0&0&0\\
 36&-5&0&2&0&-8\\
 0&0&-8&0&3&-5\\
 0&0&0&0&36&3
 \end{pmatrix}.
\]
Therefore \(F_A(S)=q(S)^\top W L^{-1}q(S)\). For the displayed witness, direct multiplication gives \(1642032\,q(P_X)=(215945,1686906,34209,-33555,13756,-73848)^\top\), verifying its score. For \(v=(x,y,z)^\top\), put \(b=q(vv^\top)=(x^2,y^2,z^2,xy,xz,yz)^\top\). The following integer symmetric matrix gives a certificate for every \(v\):
\[
10946880\left[\frac{19}{30}(x^2+y^2+z^2)^2-F_A(vv^\top)\right]=b^\top G b ,
\]
\[
G=\begin{pmatrix}
4181184&-3566871&2359464&468720&-234240&1973675\\
-3566871&4181184&-3294441&468720&-1607310&-4078080\\
2359464&-3294441&4196304&-144495&-347520&4170240\\
468720&468720&-144495&965790&-2381355&-1483890\\
-234240&-1607310&-347520&-2381355&7862640&2308655\\
1973675&-4078080&4170240&-1483890&2308655&6836370
\end{pmatrix}.
\]
The identity follows by inserting \(L^{-1}\) and comparing quartic coefficients. The six successive leading principal minors of \(G\) are
\[
\begin{gathered}
4181184,\quad 4759730911215,\quad 6767910993956666400,\\
155101722446113841372625,\quad
181164265563569017654265670000,\quad
15007144442225626937143066665037500.
\end{gathered}
\]
They are positive, so \(G\) is positive definite by Sylvester's criterion. Since \(b\ne0\) whenever \(v\ne0\), the strict bound follows for every unit vector. Compactness gives a maximizing covariance, whose score is at least the displayed value of \(F_A(X)\). Hence it cannot be pure. The witness only supplies a lower bound for the global optimum.

The scripts compute the Lyapunov inverse by rational elimination. The Gram check verifies all quartic coefficients and all six determinants. An independent pure-state check works on the three max-coordinate charts of the real projective plane: fix the coordinate with largest absolute value to one by homogeneity, range the other two over \([-1,1]^2\), and expand the quartic in the tensor Bernstein basis of bidegree \((4,4)\). Midpoint subdivisions produce strictly positive coefficients on 9, 19, and 7 boxes respectively, with maximum depth 8.

In dimension three a smallest-rank maximizer always has rank at most two. If the symmetric part has at most one positive eigenvalue, there are at most three positive sums of two eigenvalues counted with indices \(i\le j\). If it has two, the third is negative with magnitude greater than the sum of the two, since a Hurwitz matrix has negative trace. Again at most three sums are positive. The inertia bound would require five such sums for a smallest-rank maximizer of rank three. The example above therefore realizes the exact maximum possible value of the smallest optimizer rank in dimension three. [Inertia bound](https://github.com/accorneroluca/open-math-agents/blob/3e9f78692a9c19eb6a8e890325110c0c4d639435/research/mo-286696/GeneralBound.md)

The [Lean certificate](ThreeDimensional.lean) works with the displayed real matrices themselves. It proves positive semidefiniteness, trace one, the Lyapunov equation and the exact score for the witness. It also proves the upper bound \(19/30\) for every unit vector and every symmetric solution of its rank-one Lyapunov equation. Both theorems passed the pinned Lean kernel audit. [Exact Gram checker](gram.py) · [Bernstein checker](certify.py)
