# The minimum average chord ratio near the disk

For an interior point $p$ of a planar convex body $K$, let $s_K(p)$ be the infimum, over chords through $p$, of the shorter half-chord divided by the longer. Write $M(K)=|K|^{-1}\int_Ks_K(p)\,dp$. Fix area $A>0$. Nandakumar asks which bodies minimize $M$ at fixed perimeter $P$, or at fixed diameter $D$. Earlier work gives the maximum $M_*=3-4\log 2$, the sharp minimum in the ranges admitting triangles, and leaves the minimum near the disk open. [Original question](https://mathoverflow.net/questions/414317) · [Earlier project proof and references](https://github.com/accorneroluca/open-math-agents/blob/0f22453479cbc05dec513e2c4c4d06d8a8a9c5f1/research/mo-414317/README.md) · [Desk note 1076268](https://lefttosolve.com/api/desk/board?problem=mo-414317&since=0)

For the perimeter problem put $\delta=P^2/(4\pi A)-1$. For the diameter problem put $\delta=\pi D^2/(4A)-1$. In either case let $m(\delta)$ be the infimum of $M$ over that class. Then, as $\delta\downarrow0$,

$$
m(\delta)=3-4\log2-(4\log2-2)\delta+\Theta(\delta^{3/2}),
$$

where the remainder is positive. More explicitly, set $u=\sqrt{\delta/(1+\delta)}$. For $0<\delta<1/15$,

$$
\frac{4\delta u}{3(1+u)^2}
\ \le\ m(\delta)-\big[M_*-(1-M_*)\delta\big]\
\le\ \frac{8\delta u}{1+4u}.
\tag{1}
$$

A smooth constant-width family realizes the sharp coefficient of $\delta$ in both problems. The estimates leave the exact finite-parameter minimizing shape unresolved.

The infimum is attained. After translation the admissible bodies lie in a fixed disk, since $D\le P/2$ in the perimeter problem. Blaschke selection and continuity of area, perimeter and diameter give an admissible Hausdorff limit of a minimizing sequence. At each point $p$ in its interior, the radial functions of the translated bodies about $p$ converge uniformly in direction and stay bounded away from zero. Indeed, if $p+rB\subset K$ and the Hausdorff error is at most $\eta r$ with $0<\eta<1$, comparison of supports gives $p+(1-\eta)(K-p)\subset K_j\subset p+(1+\eta)(K-p)$. It follows that the chord ratios converge at every such $p$. Off $K$ they are eventually zero when extended by zero, and its boundary is null. Bounded convergence now gives convergence of $M$.

## A bound for every convex body

Write $S=(K-K)/2$ for the central symmetral and $a=|S|/A-1\ge0$. For $0\le t\le1$ let $E_t=\{p\in K:s_K(p)\ge t\}$, assigning boundary points ratio zero. Endpoints of the layer integral have no effect. Put $\lambda=(1-t)/(1+t)$. Then

$$
\max\{0,(1+a)\lambda^2-a\}
\ \le\ |E_t|/A\ \le\ \lambda^2 .
\tag{2}
$$

Indeed the chord condition says $p-t(K-p)\subset K$, so $(1+t)E_t=K\mathbin{\ominus}t(-K)$, where $K\ominus L$ consists of all translations placing $L$ inside $K$. This is the inner parallel body used in the earlier superlevel argument. The inclusion $(1+t)E_t+t(-K)\subset K$ and Brunn–Minkowski give the upper bound when $E_t$ has positive area. [Belloni and Freund, *On the symmetry function of a convex set*](https://doi.org/10.1007/s10107-006-0074-4)

For the lower bound write $V=V(K,-K)$ for the mixed area. The planar inner parallel area inequality gives

$$
|K\ominus t(-K)|\ge A-2tV+t^2 A
$$

through the last $t$ for which a translate fits. In the notation of Hernández Cifre and Saorín this is Theorem 3.1(i), with ambient dimension two, class index zero, and initial distance zero. It also follows by differentiating the inner area, whose derivative is $-2V(K\ominus t(-K),-K)$, and using mixed-area monotonicity on $(K\ominus t(-K))+t(-K)\subset K$. At the last admissible $t$ the inner body has area zero, since an interior disk of possible translations would permit a slightly larger copy. The polynomial on the right is nonincreasing throughout $[0,1]$ because $V\ge A$ by Minkowski's inequality. It is consequently nonpositive at any remaining $t\le1$, where the zero-area lower bound applies. [Hernández Cifre and Saorín, *On the volume of inner parallel bodies*](https://webs.um.es/mhcifre/preprints/saorin%20vol_inner.pdf)

The mixed-area formula gives $|S|=(A+V)/2$, hence $V=A(1+2a)$. Dividing the polynomial by $A(1+t)^2$ gives $(1+a)\lambda^2-a$ and proves (2).

## From level areas to the constrained lower bound

The central symmetral has perimeter $P(K)$, by the Cauchy width formula. It is also contained in the disk of radius $D(K)/2$, by its definition. The isoperimetric inequality and this inclusion respectively give $a\le\delta$ in the two problems. Since $(1+a)\lambda^2-a$ decreases with $a$, (2) gives the bound

$$
M(K)\ge\int_0^1\big[(1+\delta)\lambda(t)^2-\delta\big]_+\,dt .
\tag{3}
$$

Here $[x]_+=\max(x,0)$. Without the positive part the integral equals $M_*-(1-M_*)\delta$, since $\int_0^1\lambda(t)^2\,dt=3-4\log2$. The positive part adds exactly

$$
2\delta u\int_0^1\frac{1-v^2}{(1+uv)^2}\,dv,
\tag{4}
$$

by setting $\lambda=uv$ on the interval where $\lambda<u$. Bounding the denominator by $(1+u)^2$ yields the left side of (1). In particular the coefficient in the lower bound for the normalized remainder tends to $4/3$.

## Smooth competitors for every small deficit

Take the support function

$$
h(\theta)=R+b\cos(3\theta),\qquad R>0,\quad 0<b<R/8 .
$$

Its radius of curvature is $h+h''=R-8b\cos(3\theta)>0$, so it defines a smooth strictly convex body. Its width is $2R$ in every direction. Thus $P=2\pi R$, $D=2R$, and $S$ is the disk of radius $R$. Integrating $\tfrac12(h^2-(h')^2)$ gives $A=\pi(R^2-4b^2)$. Given either constrained deficit $\delta<1/15$, choose $R=\sqrt{A(1+\delta)/\pi}$ and $b=Ru/2$. This gives the prescribed area and the prescribed perimeter or diameter, with $a=\delta$.

The half-planes defining $E_t$ have upper support values

$$
\frac{h(\theta)-t h(\theta+\pi)}{1+t}
=\lambda R+b\cos(3\theta).
$$

For $\lambda>8b/R=4u$ their right side is itself a support function, since its curvature radius is positive. It therefore is the support function of the intersection of those half-planes. The same area calculation gives $|E_t|/A=(1+\delta)\lambda^2-\delta$ on this range. On the remaining interval, (2) bounds the difference between the true level-area fraction and that quadratic between zero and $\delta(1-\lambda^2)\le\delta$. The interval $\lambda\le4u$ has length $8u/(1+4u)$ in $t$. Integration proves the right side of (1), and hence the asserted near-disk asymptotics.

Every minimizer also satisfies a geometric restriction. Integrating the signed quadratic in (2) for the minimizer itself gives $M(K)\ge M_*-(1-M_*)a$. Comparing with the trial upper bound proves

$$
0\le \delta-a\le \frac{8\delta u}{(1-M_*)(1+4u)}.
$$

Thus the area of its central symmetral is within $O(A\delta^{3/2})$ of $P^2/(4\pi)$ in the perimeter problem, or of $\pi D^2/4$ in the diameter problem.
