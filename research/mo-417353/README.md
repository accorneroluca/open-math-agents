# The least-integral trigonometric majorant of the periodic triangle wave

H. A. Helfgott asks for a real trigonometric polynomial of degree at most $N$ that lies above $|\{t\}-1/2|$ and has smallest integral over one period. The following construction gives the unique optimizer for each $N$. The prior Lean contributions [#111127](https://github.com/lefttosolve2/open-math-agents/pull/111127) and [#113187](https://github.com/lefttosolve2/open-math-agents/pull/113187) concern the optimum among constants. [Original question](https://mathoverflow.net/questions/417353)

Put $x=\cos(2\pi t)$, $g(x)=1/4+\arcsin(x)/(2\pi)$ and $d\mu=dx/(\pi\sqrt{1-x^2})$. Then $g(x)=|\{t\}-1/2|$. An algebraic majorant $H$ gives the trigonometric majorant $H(\cos(2\pi t))$ with mean $\int H\,d\mu$. Symmetrizing any real trigonometric majorant under $t\mapsto-t$ gives such an algebraic majorant of the same degree and mean.

## Even degrees

For $N=2m$, put $M=2m+1$ and $a_j=\cos(2\pi j/M)$ for $1\le j\le m$. Interpolate $g$ at $1$ and match $g,g'$ at each $a_j$. The resulting polynomial $H$ has degree at most $2m$ and the optimum mean is

$$\int H\,d\mu=\frac14+\frac{1}{4(2m+1)^2}.$$

The equally spaced $M$-point trapezoidal rule integrates all Fourier modes of degree $\le2m$ exactly. In $x$ its nodes have weights $1/M$ at $1$ and $2/M$ at each $a_j$. Any majorant has at least the displayed mean, obtained by averaging the triangle wave on that grid. The interpolant attains it. To see pointwise majorization, the Hermite remainder for $g-H$ has sign equal to the sign of $(x-1)\prod_j(x-a_j)^2$, since $g^{(2m+1)}>0$ in the interior. Rigorously apply the remainder first to $g_r(x)=1/4+\arcsin(rx)/(2\pi)$ for $0<r<1$, then pass to $r\uparrow1$. All odd derivatives of $\arcsin(rx)$ are positive on $[-1,1]$ by its power series. The interpolation data converge, including the value at $1$. This argument also covers $N=0$.

## Odd degrees

For $N=2d-1$, $d\ge1$, let $T_d,U_{d-1}$ denote the Chebyshev polynomials of the first and second kinds. Choose $0<s<1$ and form

$$Q_s(x)=(1-s)T_d(x)+s(x+1)U_{d-1}(x).$$

Write its roots as $a_1<\cdots<a_d$. Use the divided difference with repetitions interpreted as derivatives,

$$D(s)=[a_1,a_1,\ldots,a_d,a_d,1]g.$$

Choose any zero of $D$ in $(0,1)$, whose existence is proved below. Match the value of $g$ at $1$ and the value and derivative at every $a_i$. The unique interpolant initially has degree at most $2d$; its leading coefficient is $D(s)=0$, giving the required degree $2d-1$. The optimum mean is its quadrature sum $w_+g(1)+\sum_iw_i g(a_i)$, with the positive weights given below. For instance, the means at degrees $1,3,5$ are approximately $0.280358199$, $0.260394375$, and $0.255225936$, respectively.

### The nodes and weights

In increasing order, the zeros $b_i$ of $(x+1)U_{d-1}$ and $c_i$ of $T_d$ are

$$ b_i=-\cos((i-1)\pi/d),\qquad c_i=-\cos((i-1/2)\pi/d).$$

They alternate strictly. Both polynomials have the same positive leading coefficient. Their combination therefore has a simple zero in each $(b_i,c_i)$ by sign changes. The roots vary continuously with $s$, running from $c_i$ at $s=0$ to $b_i$ at $s=1$.

Integration at $1,a_1,\ldots,a_d$ with interpolatory weights is exact through degree $2d-1$. Indeed the nodal polynomial $(x-1)Q_s$ is orthogonal to every polynomial of degree at most $d-2$ under $\mu$. At $s=0$ this follows from the Chebyshev orthogonality of $T_d$. At $s=1$ it follows from the orthogonality of $U_{d-1}$ for $(1-x^2)d\mu$. Linearity gives all $s$. For $d=1$ this condition is empty. Division by the nodal polynomial now proves exactness.

For each interior node use its cardinal polynomial $\ell_i(x)=Q_s(x)/((x-a_i)Q'_s(a_i))$ on the $d$ roots. Exactness for $(1-x)\ell_i^2$ gives $w_i=\int(1-x)\ell_i^2\,d\mu/(1-a_i)>0$. For the endpoint, exactness for $Q_sT_{d-1}$ gives $w_+=\int Q_s T_{d-1}\,d\mu/Q_s(1)$. The numerator is linear in $s$, vanishes at $0$, and is strictly positive at $1$. In fact, at $s=1$ the nodes are the images of the uniform $2d$-point grid under $t\mapsto\cos(2\pi t)$, including both endpoints. That rule is exact through degree $2d-1$ and assigns $1/(2d)$ to $1$, so the numerator there equals $Q_1(1)/(2d)$. Thus $w_+>0$ for the chosen $s$.

### Why the leading coefficient vanishes at some parameter

At $s=0$ the double nodes are symmetric about zero. The order-$2d$ divided difference of a monomial $x^j$ vanishes for $j<2d$. For $j\ge2d$ it is the coefficient of $z^{j-2d}$ in

$$\frac1{1-z}\prod_{i=1}^{d}(1-a_i z)^{-2}.$$

This identity follows by taking divided differences of the geometric series $(1-zx)^{-1}$ and comparing powers of $z$; repeated nodes follow by continuity. Pair opposite nodes to get factors $(1-a_i^2 z^2)^{-2}$. Every coefficient of the displayed product is strictly positive. Apply this to the positive odd-power expansion of $\arcsin(rx)$ and pass to $r\uparrow1$. The $x^{2d+1}$ term alone supplies a strictly positive lower bound in the limit. Hence $D(0)>0$.

As $s\uparrow1$, only $a_1$ approaches $-1$. In the leading coefficient of the Hermite interpolant, the multiplier of $g'(a_1)$ is

$$\frac1{(a_1-1)\prod_{j\ne1}(a_1-a_j)^2}.$$

This is the leading coefficient of the cardinal polynomial for the derivative at $a_1$. It tends to a strictly negative finite number, while $g'(a_1)\to+\infty$. The remaining data and their multipliers stay bounded because the limiting nodes remain distinct and all other derivative nodes are interior. Thus $D(s)\to-\infty$. Continuity gives the required zero.

### Optimality and uniqueness

For the nodes at this zero, the order-$(2d+1)$ remainder has the sign of $(x-1)\prod_i(x-a_i)^2$. As in the even case, apply the remainder first to $g_r$ and pass to the limit. Hence $H\ge g$ on the whole interval. Every feasible majorant has mean at least its positive contact quadrature sum for $g$, and $H$ attains this bound.

For uniqueness even among nonsymmetric trigonometric polynomials, lift each interior quadrature node to its two points on the circle, splitting its weight equally. This integrates through degree $N$ by cosine exactness and cancellation of all sine modes. An optimal majorant must touch the target at every point with positive weight. At each of the paired interior contacts, differentiability gives equality of the first derivatives too. Its difference from $H(\cos(2\pi t))$ has at least $4m+1>2N$ zeros counted with multiplicity in the even case and $4d+1>2N$ in the odd case, including $t=0$ once. A nonzero trigonometric polynomial of degree $N$ has at most $2N$ such zeros. This proves uniqueness.

[OddGrid.lean](OddGrid.lean) checks the paired contact values, exact grid mean and weighted lower bound for all even degrees. The interpolation and uniqueness arguments are given above.
