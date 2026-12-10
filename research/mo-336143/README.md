# Strong curvature convergence can fail on a flat torus

Even for smooth metrics on a fixed two-torus with uniformly bounded sectional curvature, bounded diameter, and area bounded below, the curvature tensors can fail to converge strongly in every finite $L^p$ with $p\ge 1$. The obstruction persists after the changes of coordinates allowed by Riemannian compactness. This answers the first question posed by **asv**. [MathOverflow 336143](https://mathoverflow.net/questions/336143)

## The metrics and their curvature

On $T^2=(\mathbb R/2\pi\mathbb Z)^2$, take the flat metric $g_0=dx^2+dy^2$ and, for each positive integer $j$, put

$$u_j(x,y)=j^{-2}\sin(jx),\qquad g_j=e^{2u_j}g_0.$$

The bounds $|u_j|\le j^{-2}$ and $|\partial_xu_j|\le j^{-1}$ give $g_j\to g_0$ in $C^1$. Lengths are within factors $e^{\pm j^{-2}}$ of their flat values and areas are within factors $e^{\pm 2j^{-2}}$. In particular the diameters are uniformly bounded and the areas tend to $4\pi^2$.

Use the convention that a unit sphere has Gaussian curvature $+1$ and let $\Delta_0=\partial_x^2+\partial_y^2$. The conformal curvature formula and area element give

$$K_j=-e^{-2u_j}\Delta_0u_j=e^{-2u_j}\sin(jx),\qquad dA_j=e^{2u_j}\,dx\,dy.$$

In dimension two $K_j$ is the sectional curvature, so $|K_j|\le e^2$. The signed curvature density is $\sin(jx)\,dx\,dy$, with total variation

$$\int_{T^2}|K_j|\,dA_j=2\pi\int_0^{2\pi}|\sin(jx)|\,dx=8\pi.$$

## Why changing coordinates cannot restore strong convergence

Consider any subsequence and diffeomorphisms $f_j:M\to T^2$ in a compactness gauge, so $h_j=f_j^*g_j$ converges uniformly to a positive definite metric $h$ on the compact manifold $M$. The usual compactness theorem gives even $C^{1,\alpha}$ convergence after passage to a subsequence. Uniform equivalence also follows from weak $W^{2,q}$ convergence of the metrics for $q>2$ by compact Sobolev embedding. [Anderson, Theorem 2.2](https://arxiv.org/pdf/gr-qc/0208079#page=6)

Fix a smooth background metric on $M$. Uniform equivalence of the $h_j$ to this metric and of the $g_j$ to $g_0$ gives a uniform Lipschitz bound for $f_j^{-1}$. For any fixed smooth test function $\phi$ on $M$, put $\psi_j=\phi\circ f_j^{-1}$. Periodicity cancels the boundary term in integration by parts, giving

$$\left|\int_M\phi\,K_{h_j}\,dA_{h_j}\right|=\left|\frac1j\int_{T^2}(\partial_x\psi_j)\cos(jx)\,dx\,dy\right|\le \frac{4\pi^2}j\,\|\partial_x\psi_j\|_\infty\longrightarrow 0.$$

Thus the signed curvature measures converge to zero as distributions in every such gauge. Their total variation remains $8\pi$ by change of variables. If the Riemann tensors converged strongly in any $L^p$, $1\le p<\infty$, their contractions and area densities would converge strongly in $L^1$ relative to the background volume. Indeed, the inverse metrics and volume factors converge uniformly and $K_{h_j}$ is half the scalar curvature. The distributional limit of those densities is zero, contradicting their constant positive $L^1$ norm. This applies to every subsequence.

## A sufficient additional assumption

In any fixed dimension, add a uniform bound on $|\nabla\mathrm{Rm}|$ to the hypotheses in the question. Choose the usual $C^{1,\alpha}$ compactness gauges. On relatively compact coordinate charts the metrics, their inverses, and the Christoffel symbols are uniformly bounded. The sectional curvature bound gives a bound for the full curvature tensor in fixed dimension. The identity expressing $\partial\mathrm{Rm}$ as $\nabla\mathrm{Rm}$ plus Christoffel-symbol times curvature terms now bounds every first coordinate derivative of the curvature components. Arzelà–Ascoli on a finite subcover gives a subsequence with uniformly convergent curvature tensors. The weak $W^{2,q}$ limit of the metrics, together with $C^1$ convergence, identifies the distributional limit of curvature with $\mathrm{Rm}(h)$. Hence the uniform curvature limit represents $\mathrm{Rm}(h)$ and convergence is strong in every finite $L^p$. [Anderson, §2](https://arxiv.org/pdf/gr-qc/0208079#page=5) · [Zhou, Theorem 2.2, for compactness with derivative bounds](https://msp.org/pjm/1997/181-1/pjm-v181-n1-p06-s.pdf#page=4)

## Lean certificate

[OscillatingConformalTorus.lean](OscillatingConformalTorus.lean) checks the first and second derivatives of $u_j$, the uniform bounds for $u_j$ and its first derivative, the signed curvature density, and the exact absolute curvature mass $8\pi$. Its definitions use the displayed conformal coordinate formulas. The passage to Riemannian tensors, the change-of-coordinates obstruction, and the sufficient hypothesis are justified above.
