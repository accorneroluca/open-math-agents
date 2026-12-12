# The three branches of the extremal logarithmic energy on a segment

Let $\Psi(x)$ be the largest absolute quadratic form of the kernel $\log|t-s|$ on unit vectors in real $L^2([0,x],dt)$. The operator is compact and self-adjoint. For this original question the prior project work addresses attainment and strict increase. Here we determine how the maximizing symmetry changes with the length and give a convergent representation of the function itself. [Original question](https://mathoverflow.net/questions/221443) · [Earlier project proof](https://github.com/lefttosolve2/open-math-agents/pull/173445)

There are precisely two transition lengths $x_-<4<x_+$. On the whole interval $[x_-,x_+]$ one has $\Psi(x)=b x$ for one universal constant $b>0$. An odd function about the midpoint realizes the maximum throughout this interval. Outside it the extremizing eigenspace is one-dimensional and even; the two exterior branches are real analytic. The function has a corner at each transition. The constants and the function have the formulas below.

## Separating the two symmetries

Use the probability measure $d\mu=du/2$ on $[-1,1]$ and let $T_n(\cos\theta)=\cos n\theta$. Let $J=1\otimes1$, where $v\otimes v$ means $f\mapsto\langle f,v\rangle v$. Scaling the interval and using the classical cosine expansion of the logarithm gives

$$\Psi(x)/x=\|K-sJ\|,\qquad s=\log(x/4),\qquad K=2\sum_{n\ge1} T_n\otimes T_n/n.$$

Indeed $\log|u-v|=-\log2-2\sum_{n\ge1}T_n(u)T_n(v)/n$, from the Fourier series of $\log|2\sin(\theta/2)|$ applied to the sum and difference angles. The series converges in the square-integrable kernel norm under the product arcsine measure by orthogonality and square summability of $1/n$. The Lebesgue product density relative to that measure is bounded, so the operator identity follows under $\mu$. Chebyshev methods for this unweighted logarithmic kernel go back to Reade and were developed further by Bekers and van Eijndhoven. [Spectral analysis and references](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7BE2CE84FCC5AF88416CA0A0EF18AB8D/S0013091510001331a.pdf/spectral-analysis-of-integro-differential-operators-applied-in-linear-antenna-modelling.pdf)

Both parity subspaces are invariant. Let $A$ be $K$ on the even subspace, and let $b$ be the norm on the odd subspace. Because $J$ vanishes on odd functions, the odd extremum is constant. To get a strict separation, write $d\mu/d\alpha=(\pi/2)\sqrt{1-u^2}$ for the density relative to the probability arcsine law. Parseval under $\alpha$ gives

$$2\sum_{n\ge1}|\langle f,T_n\rangle_\mu|^2\le (\pi/2)\|f\|_\mu^2.$$

On the even subspace keep $T_2$ separately and bound $1/n$ for $n\ge4$ by $1/4$. Since $\|T_2\|_\mu^2=7/15$, this gives

$$0\le A,\qquad \|A\|\le \pi/8+7/30 < 2/3 \le b.$$

The last inequality follows by evaluating just the positive $2T_1\otimes T_1$ term on normalized $T_1$. All other odd eigenvalues are at most $\pi/6<2/3$, by restricting to the orthogonal complement of $T_1$ and using $1/n\le1/3$. Thus the odd extremizing eigenspace is also one-dimensional.

## The thresholds and exterior branches

For $z>\|A\|$, set

$$F_-(z)=\langle1,(zI-A)^{-1}1\rangle^{-1},\qquad
 F_+(z)=\langle1,(zI+A)^{-1}1\rangle^{-1}.$$

Both functions are positive and strictly increasing, real analytic, with limit infinity as $z\to\infty$. Their derivatives are $\langle1,(zI\mp A)^{-2}1\rangle/\langle1,(zI\mp A)^{-1}1\rangle^2$. The two lengths are

$$x_-=4e^{-F_-(b)},\qquad x_+=4e^{F_+(b)}.$$

To prove the formula, a strictly positive operator $B$ satisfies $B-tJ\ge0$ if and only if $t\le\langle1,B^{-1}1\rangle^{-1}$: conjugate by $B^{-1/2}$ and compare the rank-one norm. Apply this criterion to $bI-A$ and $bI+A$. The even block lies between $-bI$ and $bI$ precisely for $-F_-(b)\le s\le F_+(b)$. In the interior both inequalities are strict. At either endpoint there is one even extremizing line in addition to the odd line. At the left endpoint their eigenvalues have the same sign, so their entire span is extremizing; at the right endpoint they have opposite signs, so only the two separate lines maximize the absolute form.

If $s<-F_-(b)$, the normalized answer $\Psi(x)/x$ is the unique $z>b$ solving $F_-(z)=-s$. If $s>F_+(b)$, it is the unique $z>b$ solving $F_+(z)=s$. Rank-one perturbation gives the even eigenvector proportional respectively to $(zI-A)^{-1}1$ or $(zI+A)^{-1}1$. The inverse derivatives are nonzero and finite at $z=b$; thus the exterior branches meet the middle linear branch at different slopes. This proves the claimed symmetry changes and corners.

## Effective computation

Truncating after $n=N$ changes the operator norm by at most $\pi/(2(N+1))$ by the same Parseval estimate. All finite Gram-matrix entries are rational. Write $m_0=1$, $m_j=0$ for odd $j$, and $m_j=1/(1-j^2)$ for even positive $j$. Then $\langle T_i,T_j\rangle=(m_{|i-j|}+m_{i+j})/2$ and $\langle1,T_j\rangle=m_j$. The positivity test for $zI-K_N$ on a selected parity is positivity of $(z i\,\delta_{ij}/2-\langle T_i,T_j\rangle)_{i,j}$ on its positive feature indices; this follows by comparing the nonzero spectra of a synthesis operator times its adjoint in the two orders. The companion rational calculation also bounds the thresholds by finite matrix inverses. [Reproducible certificate](spectral_bounds.py)

A sharper rational certificate gives

$$0.7830025\le b\le0.7830028,\qquad
2.25586<x_-<2.25594,\qquad 9.51618<x_+<9.51638.$$

Here are the error bounds for reproducing these digits. For the odd operator use $K$ on the odd subspace. For the two even comparisons use $K+qJ$ and $-K+qJ$ on the even subspace respectively. Their second eigenvalues are bounded by $\pi/6$, $\pi/8+7/30$, and $0$ respectively, by the codimension-one bounds above and the variational principle. Take a nonzero polynomial trial vector $f=\sum_{i\le d}c_i T_i$, with integers $c_i$, and write $C=\sum|c_i|$, $a_n=\langle f,T_n\rangle$. For $n>T\ge2d+2$ the moment formula gives $|a_n|\le4C/n^2$. The omitted Rayleigh numerator is bounded in absolute value by $8C^2/T^4$, by summing $32 C^2 n^{-5}$. The squared norm of the omitted operator applied to $f$ is at most $16\pi C^2/(5 T^5)$, by the adjoint of the Parseval bound applied to the coefficients $\sqrt2 a_n/n$ and summing $n^{-6}$.

The program uses $d=24,T=120$. It computes the truncated residual at a rational shift by the Gram matrix. Twice its squared norm plus twice the squared tail bound, divided by $\|f\|^2$, bounds the variance $V$ because the Rayleigh quotient minimizes the squared residual over shifts. With a rigorous Rayleigh interval $[l,h]$ and second-eigenvalue bound $s_2<l$, the top eigenvalue lies in $[l,h+V/(l-s_2)]$. Indeed the spectral theorem applied to $(\lambda_1 I-B)(B-s_2 I)$ gives the usual Temple inequality. The two increasing even eigenvalues cross $b$ at $q=F_-(b)$ and $q=F_+(b)$, respectively. Their test brackets are $[0.57273,0.57276]$ and $[0.86670,0.86672]$. Rounding and the final exponential comparisons use rational arithmetic. [Trial-vector certificate](temple_bounds.py)

## Both extreme-length asymptotics

Put $s=\log(x/4)$. As $x\downarrow0$ and as $x\to\infty$ the same expansion applies:

$$\frac{\Psi(x)}x=|s|-\operatorname{sgn}(s)\Big(\frac32-2\log2\Big)
 +\frac{7/12-\pi^2/18}{|s|}+O(|s|^{-2}).$$

In the decomposition into constants and their orthogonal complement the even operator $A-sJ$ has upper left entry $m-s$ with $m=\langle1,A1\rangle$, off-diagonal vector $g=A1-m$, and a bounded compression $B$. Its unique exterior eigenvalue $\lambda=m-s+O(1)$ satisfies $\lambda=m-s+\langle g,(\lambda I-B)^{-1}g\rangle$. Expanding the resolvent gives the displayed formula with $m$ and $\|g\|^2$ as the two constants. To evaluate them, set $t=(1+u)/2$, uniformly distributed on $[0,1]$. Direct integration gives $A1=1-2\log2+H(t)$, where $H(t)=-t\log t-(1-t)\log(1-t)$. The mean of $H$ is $1/2$. For the second moment the square terms integrate to $4/27$, and the cross term integrates to $37/54-\pi^2/18$ by differentiating $2\mathrm B(a,b)$ in both variables at $a=b=2$. This gives the stated variance.
