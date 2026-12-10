# Gaussian bilinear forms with nonlinear measurements

Let $Z$ be standard Gaussian in $\mathbb R^n$, $A$ an $n\times m$ real matrix and $H=Z^\mathsf{T}Af(Z)$. For an $L$-Lipschitz map between Euclidean spaces, let $\mu=\mathbb Ef(Z)$, $S=\|A\mu\|_2+L\|A\|_F$ and $D=L\|A\|_{\rm op}$. Then for all $q\ge2$,

$$
\|H-\mathbb EH\|_{L^q}\le C(S\sqrt q+Dq).
$$

Equivalently, up to absolute constants, $\Pr(|H-\mathbb EH|>C(S\sqrt u+Du))\le 2e^{-u}$ for $u\ge1$. The mean term is necessary: when $f$ is the constant $v$, $H$ is Gaussian with variance $\|Av\|_2^2$. If the coordinates have respective Lipschitz constants $L_i$, one may take $L=(\sum_i L_i^2)^{1/2}$. The original author also asks about entrywise ReLU and sign. [Original question and comments](https://mathoverflow.net/questions/253709/a-variation-on-hanson-wright-inequality)

## A direct application of a published theorem

For $L>0$, set $X=(Z,(f(Z)-\mu)/L)$. This centered vector is a $\sqrt2$-Lipschitz image of a standard Gaussian vector, so it has convex concentration with an absolute constant by the ordinary Gaussian Lipschitz bound. Take the symmetric block matrix with upper-right block $LA/2$, its transpose below, and zero diagonal blocks. Its Frobenius and operator norms are $L\|A\|_F/\sqrt2$ and $L\|A\|_{\rm op}/2$. Adamczak's Theorem 2.3 applied to $X$ bounds the centered quadratic form $Z^\mathsf{T}A(f(Z)-\mu)$ with these two scales. Adding $Z^\mathsf{T}A\mu$, which is Gaussian, gives the displayed moment bound by integration of the tail and Minkowski. For $L=0$ only the Gaussian linear term remains. This application uses the theorem for dependent coordinates. [Adamczak, Theorem 2.3 and following Remark 2](https://arxiv.org/pdf/1409.8457#page=4)

One can also see both scales in the gradient. At differentiability points, $\nabla H=Af(Z)+J_f(Z)^\mathsf{T} A^\mathsf{T}Z$. Gaussian Poincaré applied to each $v^\mathsf{T}f(Z)$ gives $\operatorname{Cov}(f(Z))\preceq L^2 I$. Hence $\mathbb E\|Af(Z)\|\le\|A\mu\|+L\|A\|_F$, while $\mathbb E\|A^\mathsf{T}Z\|\le\|A\|_F$. These two norms are Lipschitz with constants $L\|A\|_{\rm op}$ and $\|A\|_{\rm op}$. Their Gaussian $L^q$ deviations are at most the respective constants times $C\sqrt q$. The Gaussian gradient moment bound $\|H-\mathbb EH\|_q\le C\sqrt q\,\|\|\nabla H\|\|_q$ now gives the result. For smooth $f$, the gradient bound follows by integrating along $Z\cos t+Z'\sin t$ with independent standard Gaussian $Z'$, whose velocity is independent of its position, and applying conditional Jensen and Minkowski. Smooth approximations of $f$ preserve $L$ and converge in all finite Gaussian moments by linear growth.

DanielSiwecki's proposed statement bounds even moments using $\|A\|_{\rm op}(\|f(0)\|+2L\sqrt{n+q})$ times $(\pi/2)\sqrt q$ and records the rotation argument. The estimate above uses $\|A\|_F$ and the actual vector $A\mathbb Ef(Z)$, which can retain substantially more information for a particular matrix. [Existing project statement, PR 159474](https://github.com/lefttosolve2/open-math-agents/pull/159474)

## ReLU and bounded measurements

Write $b_j^\mathsf{T}$ for row $j$ of $B$ and $a_j$ for column $j$ of $A$. For $f_j(z)=(b_j^\mathsf{T}z)_+$ one has $L\le\|B\|_{\rm op}$ and $\mu_j=\|b_j\|/\sqrt{2\pi}$. Also $\mathbb EH=\tfrac12\sum_j a_j^\mathsf{T}b_j$, since $x_+=(x+|x|)/2$ and the term $(a_j^\mathsf{T}Z)|b_j^\mathsf{T}Z|$ is odd.

For arbitrary measurable $|f_j|\le1$, the pointwise envelope is $|H|\le F(Z):=\|A^\mathsf{T}Z\|_1$. Its mean is $M=\sqrt{2/\pi}\sum_j\|a_j\|$ and its Euclidean Lipschitz constant is $K=\|A\|_{\ell_\infty^m\to\ell_2^n}$ by duality. Thus for $s\ge0$, $K>0$,

$$
\Pr\bigl(|H-\mathbb EH|>|\mathbb EH|+M+s\bigr)\le e^{-s^2/(2K^2)}.
$$

For $K=0$, $H=0$. This estimate works for $f_j(z)=\operatorname{sign}(b_j^\mathsf{T}z)$ with no restriction on the dependence among the measurements. Its exact mean is $\sqrt{2/\pi}\sum_{j:b_j\ne0}a_j^\mathsf{T}b_j/\|b_j\|$, by projecting $a_j^\mathsf{T}Z$ onto $b_j^\mathsf{T}Z$ and using independence of the Gaussian residual. We use $\operatorname{sign}(0)=0$.

An alternative uses the set $\mathcal S_B$ of sign patterns with positive Gaussian probability. Put $K_B=\max_{s\in\mathcal S_B}\|As\|_2$. For $K_B>0$ and $t>0$,

$$
\Pr(|H-\mathbb EH|>|\mathbb EH|+t)
\le 2|\mathcal S_B|\exp[-t^2/(2K_B^2)].
$$

Indeed the event on the left implies $|Z^\mathsf{T}As|>t$ for at least one such fixed $s$, and each fixed projection is an ordinary Gaussian. A union bound suffices even though the observed pattern depends on $Z$. If $K_B=0$, $H=0$ almost surely.

A dimension-independent bound with parameters $\|A\|_F$, $\|A\|_{\rm op}$ and $\|B\|_{\rm op}$ alone fails for general signs. In dimension $n\ge\max(2,m)$, make every $a_j=e_1/\sqrt m$ and every $b_j=e_2/\sqrt m$. Then $\|A\|_F=\|A\|_{\rm op}=\|B\|_{\rm op}=1$ and $\mathbb Ef=0$, yet $H=\sqrt m\,Z_1\operatorname{sign}(Z_2)$ has the exact $N(0,m)$ law.

## Orthonormal sign measurements

If $BB^\mathsf{T}=I_m$, entrywise signs satisfy the stronger bound

$$
\|H-\mathbb EH\|_q\le C\bigl(\sqrt q\,\|A\|_F+q\,\|A\|_{\rm op}\bigr),\qquad q\ge2.
$$

Indeed let $U=BZ$, $P=I-B^\mathsf{T}B$, $Y=PZ$ and $C_0=BA$. Then $Z=B^\mathsf{T}U+Y$, with $Y$ independent of $U$. The coordinates of $U$ are independent standard normals, so $U_i=\eta_i R_i$ with independent Rademacher signs independent of the magnitudes. Write $a=\mathbb ER_i=\sqrt{2/\pi}$. The form is the sum

$$
a\,\eta^\mathsf{T} C_0\eta
 +\sum_i (R_i-a)\eta_i(C_0\eta)_i+Y^\mathsf{T}A\eta .
$$

For the first summand centered about $a\operatorname{tr}C_0$, the classical Rademacher Hanson–Wright theorem gives $C(\|C_0\|_F\sqrt q+\|C_0\|_{\rm op}q)$ by tail integration (symmetrize $C_0$ if desired). Conditional on $\eta$, the second term is a sum of independent centered sub-Gaussian variables and the third is centered Gaussian with variance $\|PA\eta\|^2$. Their conditional $L^q$ norms are bounded respectively by $C\sqrt q\,\|C_0\eta\|$ and $C\sqrt q\,\|PA\eta\|$. [Rudelson and Vershynin, Theorem 1.1](https://arxiv.org/pdf/1306.2872)

For either matrix $T=C_0,PA$, conditional Jensen using $\mathbb E(U\mid\eta)=a\eta$ gives $a\,\|\|T\eta\|\|_q\le\|\|TU\|\|_q$. The latter is at most $\|T\|_F+C\sqrt q\,\|T\|_{\rm op}$ by Gaussian Lipschitz concentration and $\mathbb E\|TU\|^2=\|T\|_F^2$. Because $B$ and $P$ are contractions, their left multiplication only decreases the two matrix norms. Minkowski gives the claim. Positive rescaling of individual nonzero rows preserves all signs, so the same conclusion applies to nonzero pairwise orthogonal rows after normalization.

The [Lean certificate](GaussianBounds.lean) checks the directional derivative, its adjoint norm estimate, the finite-coordinate envelope, and the repeated-column factor in the counterexample. The probabilistic theorems used above are supported by the cited literature and arguments.
