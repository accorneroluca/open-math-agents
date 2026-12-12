# A three-dimensional Lyapunov optimum with Galois group S₉

Ludwig asks for a closed form for the maximum of $F_A(X)=\operatorname{tr}(P_X X)$ over real positive semidefinite $X$ of trace one, where $A P_X+P_X A^T=-X$. **No formula using arithmetic operations and radicals in the entries of $A$ can give that maximum in general.** An upper triangular integer matrix with the three rational eigenvalues $-1,-2,-3$ already has an optimal value of degree nine with Galois group $S_9$. This gives a precise obstruction for the interpretation of closed form by radicals. [Original question](https://mathoverflow.net/questions/286696)

Take

$$ A=\begin{pmatrix}-1&1&1\\0&-2&1\\0&0&-3\end{pmatrix}.$$

The answer is the unique root between $447/703$ and $337/530$ of the polynomial $V(t)=\sum_{j=0}^9 c_jt^j$ with the following integer coefficients in increasing order:

```text
-553013811957577
34046441306911374
-920123214708070812
14259188684824077384
-138992333114010988800
879232995092066112000
-3586285983792015360000
9012024340834959360000
-12471029730902016000000
7036591977529344000000
```

## From positive semidefinite matrices to a ternary quartic

The leading principal minors of $-(A+A^T)$ are $2,7,34$, so this matrix is positive definite. The Lyapunov map $P\mapsto-AP-PA^T$ on symmetric matrices is invertible, since $A$ is Hurwitz. For every nonzero symmetric $H$, cyclicity of trace gives

$$F_A(H)=\operatorname{tr}(-(A+A^T)P_H^2)>0.$$

Consequently $F_A$ is a strictly convex quadratic form. Every feasible matrix is a convex combination of unit-trace rank-one projectors by spectral decomposition. Its score is bounded by the maximum over those projectors. For $v=(x,y,z)^T$ define $f(v)=60 F_A(vv^T)$. Solving the six scalar Lyapunov equations gives

$$\begin{aligned}
f={}&30x^4+20x^3y+20x^3z+45x^2y^2+20x^2yz+35x^2z^2\\
&+10xy^3+14xy^2z+10xyz^2+6xz^3\\
&+15y^4+6y^3z+25y^2z^2+4yz^3+10z^4 .
\end{aligned}$$

We maximize $f(v)/(60(v^Tv)^2)$ over real projective directions. At a stationary direction the gradient of $f$ is proportional to $v$. The checks that follow are exact polynomial operations. The general relationship with eigenvalues of symmetric tensors is classical. [Cartwright and Sturmfels](https://arxiv.org/abs/1004.4953)

## Elimination and isolation

There are no stationary directions on $z=0$. In the chart $y=1,z=0$, the univariate polynomials $f_z$ and $xf_y-yf_x$ have constant greatest common divisor. At $(1,0,0)$, $f_z=20$. Set $z=1$ elsewhere and put $P=f_x-x f_z$, $Q=f_y-y f_z$. Their resultant in $y$, after removing its scalar factor, is $R_4(x)R_9(x)$ with

$$\begin{aligned}
R_4={}&50x^4+55x^3+30x^2-2x+2,\\
R_9={}&2420x^9+5610x^8-7786x^7-46711x^6-124354x^5\\
&-102074x^4-68312x^3-27992x^2-8256x-896.
\end{aligned}$$

The quartic has no real roots. Subtracting $50(x^2+11x/20)^2$ leaves $119x^2/8-2x+2>0$. The linear subresultant in $y$ is $a(x)y+b(x)$, with $a$ coprime to both factors. In the quotient by each factor, set $y=-b/a$ and compute $f(x,y,1)/(60(1+x^2+y^2)^2)$. The denominator is invertible there. The resultant of the coordinate factor with $t$ minus this rational function gives $(12t-1)^4$ for the quartic and the displayed $V(t)$ for the nonic, up to rational constants. In particular every real stationary value is a root of $V$.

Sturm isolation gives precisely three real roots of $V$, one in each of $(107/715,22/147)$, $(172/777,29/131)$ and $(447/703,337/530)$. At $(1,0,0)$ the value is $1/2$. Compactness guarantees a maximum, so it must be the third root, the only one above $1/2$.

## Why radicals cannot express the answer

Modulo 31 the reduction of $V$ is irreducible of degree nine. Modulo 23 it has two distinct irreducible factors of degrees two and seven. The leading coefficient is a unit at both primes. Thus $V$ is irreducible over $\mathbb Q$, its Galois group acts transitively on nine roots, and Dedekind's theorem gives the group an element of cycle type $(2,7)$. [Dedekind's theorem, Milne §8.23](https://www.jmilne.org/math/CourseNotes/ANT.pdf#page=147)

The group is primitive. Any nontrivial block system on nine points would consist of three blocks of size three. Its stabilizing permutation group has order $(3!)^4$, indivisible by seven. The seventh power of the $(2,7)$ element is a transposition. The graph of all conjugates of that transposition has components forming a block system and has at least one edge. Primitivity makes it connected, so its edge transpositions generate $S_9$. The Galois group is therefore $S_9$, which is not solvable. Since the polynomial is irreducible, the normal closure of the optimal value has this same Galois group, ruling out expression by radicals.

Dimension three is sharp. In dimension two, writing $s=\operatorname{tr}A$, $d=\det A$ and $\ell=\lambda_{\min}((A+A^T)/2)$, the optimum is $(d+\ell^2)/(-2ds)$, which uses only arithmetic and square roots. The obstruction extends to every dimension at least three. Append the scalar blocks $-4,-5,\ldots,-n$ to the displayed matrix. Each new block has optimum at most $1/8$, and the maximum for an orthogonal direct sum equals the largest of the block maxima. This preserves the same degree-nine optimum and keeps all eigenvalues distinct and integral. [Two-dimensional formula](https://github.com/accorneroluca/open-math-agents/blob/63d49b6aa887daf3682ebe24408f472f2a0354d2/research/mo-286696/Optimum.md) · [Direct-sum proof](https://github.com/accorneroluca/open-math-agents/blob/3e9f78692a9c19eb6a8e890325110c0c4d639435/research/mo-286696/GeneralBound.md)

## Reproducibility

The [symbolic verifier](critical_values.py) derives both subresultants, checks the recovery denominators, eliminates the values and isolates their real roots. It uses SymPy. The [standard-library verifier](verify_radicals.py) independently computes the stationary resultant by interpolating exact Sylvester determinants and checks the modular factor degrees by polynomial arithmetic in the two finite fields. Keep the two scripts in one directory and run each with Python. An [independent proof](Audit.md) and its [homogeneous computation](homogeneous.py) obtain the same critical-value polynomial from spectral projectors and three determinants, covering all projective directions at once.
