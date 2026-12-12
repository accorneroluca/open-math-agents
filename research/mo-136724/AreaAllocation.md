# Allocating area among regular hyperbolic polygons

Tarik Aougab asks which allocation of the area $4\pi(g-1)$ among prescribed regular hyperbolic polygons minimizes their total perimeter. For arbitrary side counts we give a finite exact algorithm returning **all** minimizers on the closed area simplex, including whether the infimum is attained with every area positive. For equal side counts there is a simpler rule: the positive areas are equal, and at most two adjacent candidate counts need to be compared. At genus two, regular octagons exhibit an exact tie between one and two active polygons. [Original question](https://mathoverflow.net/questions/136724/discrete-isoperimetric-problem-in-the-hyperbolic-plane)

Sanki and Vadnere characterized when a single polygon competes successfully against any split into equally sided polygons. Their Lemma 3.3 identifies the equal split as the only possible two-polygon interior minimum in the angle range considered there. Their paper asks for the actual minimizing configurations beyond the one-polygon regime and for results with varying side counts. Below the total area may exceed the capacity of a single polygon. The project's prior submission by SirMacke disproves the source's separate proposed right-angled lower bound when triangles are allowed. [Sanki and Vadnere, Theorem 1.2 and concluding remarks](https://arxiv.org/abs/1908.07697) · [Prior project submission](https://github.com/lefttosolve2/open-math-agents/pull/227915)

## The mixed-side rule

For $m\ge3$ let $C_m=(m-2)\pi$ and let $f_m(a)$ be the perimeter of the regular $m$-gon with area $a$. Put $f_m(0)=0$ and $f_m(C_m)=+\infty$. The angle-area formula and the right triangle from the center to the midpoint and endpoint of a side give

$$ \eta=\frac{C_m-a}{2m},\quad t_m=\cos^2(\pi/m),\qquad f_m(a)=2m\,\operatorname{arcosh}\frac{\sqrt{t_m}}{\sin\eta}. $$

The problem is feasible for $0<A<\sum_i C_{m_i}$, which we assume. A finite minimum exists on the closed simplex by compactness, and an ideal polygon cannot occur there. Positive allocations are dense among the admissible allocations allowing zero. Thus their infimum is this minimum, and is attained precisely if the winning list below includes a full-support vector.

1. Choose a nonempty support $I$ and put the other areas equal to zero. One may discard any support that leaves an index of strictly greater side count unused than an active index: transferring the active area to the unused larger polygon strictly reduces the perimeter, by the fixed-area strict monotonicity of regular polygon perimeter in its number of sides. This pruning is optional.
2. Introduce the common perimeter derivative $\lambda>0$. For each active index $i$ put $t=t_{m_i}$ and choose one root $w_i$ of

   $$ \lambda^2 w_i^2 -t(\lambda^2+1)w_i+t=0,\qquad 0<w_i<t. $$

   Put $\eta_i=\arcsin\sqrt{w_i}$. Keep only tuples satisfying

   $$ \sum_{i\in I} m_i\eta_i=\tfrac12\left(\sum_{i\in I} C_{m_i}-A\right). $$

   At most one chosen root may lie strictly above $1-\sin(\pi/m_i)$. For equal side counts all the active areas must coincide, as proved below.
3. Among those tuples, minimize the positive number

   $$ Q=\prod_{i\in I}\left(\frac{\sqrt{t_{m_i}}+\sqrt{t_{m_i}-w_i}}{\sqrt{w_i}}\right)^{m_i}. $$

   Return all vectors $a_i=C_{m_i}-2m_i\eta_i$ attaining the smallest $Q$, with the omitted zero entries restored. The least total perimeter equals $2\log Q$. If some side counts coincide, include the permutations of their indices.

To establish completeness, differentiation on a positive face yields

$$ f'_m(a)=\frac{\sqrt{t_m}\cos\eta}{\sin\eta\,\sqrt{t_m-\sin^2\eta}}. $$

At a constrained minimum these derivatives agree on the support. For singleton support use the derivative at its sole positive area. Squaring gives exactly the quadratic in step 2. Conversely every retained vector is feasible and $Q$ is the exponential of half its perimeter, so minimizing over the list cannot introduce an erroneous extremum.

For the curvature test write $w=\sin^2\eta$. The derivative of $t(1-w)/(w(t-w))$ in $w$ has the sign of $-w^2+2w-t$. As $w$ decreases strictly with $a$, $f''$ is negative on the large-root branch $w>1-\sqrt{1-t}$ and positive on the small-root branch. Two strictly concave entries would give a negative second variation when moving area from one to the other, so they cannot coexist at a minimum.

## Finiteness and exact arithmetic

For every chosen branch the roots are real analytic in $\lambda$ once $\lambda$ exceeds all the thresholds

$$ \lambda_m=\sqrt{\frac{1+\sin(\pi/m)}{1-\sin(\pi/m)}} . $$

These are the minima of $f'_m$. The endpoint where roots coalesce is also tested. Suppose $A/\pi$ is rational, as in the original problem. The total-angle condition implies

$$ \prod_{i\in I}(\sqrt{1-w_i}+i\sqrt{w_i})^{m_i}
 =\exp\!\left[\tfrac{i}{2}\left(\sum_{i\in I}C_{m_i}-A\right)\right]. $$

The right side is a root of unity. Both real and imaginary parts on the left are algebraic functions of $\lambda$. The equality therefore cuts out a semialgebraic set on each branch. It cannot hold on an interval: the real analytic sum $\sum_i m_i\eta_i$ would then be constant by continuity and analytic continuation. At infinity every small root has $\sqrt{w_i}=\lambda^{-1}+O(\lambda^{-3})$, while every large root equals $t_{m_i}+O(\lambda^{-2})$. If there is a small root, the angle sum has a strictly positive coefficient of $\lambda^{-1}$. If there are only large roots, each angle strictly increases toward its limit. This proves nonconstancy. A semialgebraic subset of the line with no interval is finite.

Consequently real algebraic root isolation gives every candidate $\lambda,w_i$. It suffices to isolate the polynomial system, enforce the chosen root branches, and discard solutions differing in winding number from the desired angle sum. For the last check, the complex product already implies that the weighted angle sum differs from the target by an integral multiple of $2\pi$. Approximation to error less than $\pi/2$ distinguishes that integer, including zero. All candidate $Q$ are positive real algebraic numbers, so exact comparison resolves even ties. This is an algorithm over the rationals with integer side counts and rational $A/\pi$. In particular it represents the minimum perimeter as the logarithm of an explicit real algebraic number.

## Equal side counts and an active-component rule

We first rule out unequal positive areas at any local minimum when two side counts coincide. If they differ, their $w$'s must be the distinct roots $w_+>w_-$ at the same $\lambda$. Write $\eta_\pm=\arcsin\sqrt{w_\pm}$, $s=\sin(\pi/m)$ and $c=\cos(\pi/m)$. The quadratic gives

$$ w_+w_-=t/\lambda^2,\qquad (1-w_+)(1-w_-)=1-t,\qquad
\cos(\eta_++\eta_-)=s-c/\lambda. $$

Their angle sum thus decreases strictly with $\lambda$, and their area sum increases strictly. On either noncritical branch $da_\pm/d\lambda=1/f_m''(a_\pm)$. The two curvatures have opposite signs. Their reciprocal sum is positive, so their sum is negative. Moving a small amount of area from one polygon to the other therefore has strictly negative second derivative at the putative local minimum. This rules out the pair, for every feasible total area.

Suppose all $n$ polygons have $m$ sides. Define $a_*(m)$ as the unique root in $(0,C_m)$ of

$$ a f_m'(a)=f_m(a). $$

The ratio $h_m(a)=f_m(a)/a$ strictly decreases up to $a_*$ and strictly increases thereafter. Indeed the derivative of $a f_m'(a)-f_m(a)$ is $a f_m''(a)$, changing from negative to positive just once. At the origin $f_m$ grows as a positive constant times $\sqrt a$, and at the upper endpoint it diverges logarithmically while $f_m'$ has a simple pole. Hence the numerator is initially negative and eventually positive.

With exactly $k$ positive polygons the only candidate is $k f_m(A/k)=A h_m(A/k)$, with $1\le k\le n$ and $k>A/C_m$. Among feasible integers on either side of $A/a_*$ retain only the nearest. This gives at most two adjacent counts; if the real target lies outside the feasible interval only its nearest endpoint is needed. A winning $k$ permits every choice of its $k$ active indices and no other positive areas. Thus enforcing *strictly* positive areas gives an actual minimizer exactly when $k=n$ is a winner.

More precisely, counts $k$ and $k+1$ exchange optimality at a unique total area $A_k$ strictly between $k a_*$ and $\min((k+1)a_*,kC_m)$, where $h_m(A/k)=h_m(A/(k+1))$. On that interval the first term strictly increases and the second strictly decreases. At the left endpoint the first term is smaller. At the right endpoint either the second is at its unique minimum, or the first diverges. The thresholds are strictly ordered because $A_k<(k+1)a_*<A_{k+1}$. This describes all transitions, including ties.

At genus two take $A=4\pi$. For $m=8$ the one-polygon and the two-polygon candidates have exactly the same perimeter. In fact, with $c=\cos(\pi/8)$,

$$ \frac{c}{\cos(3\pi/8)}=1+\sqrt2
 = 2\left(\frac{c}{\cos(\pi/4)}\right)^2-1 . $$

The double-angle identity for $\cosh$ gives the tie, and strict unimodality makes these the only winning counts. In the notation of Sanki and Vadnere the critical octagon interior angle is exactly $\Theta(8)=\pi/4$.

The [Lean certificate](AreaCertificates.lean) checks the octagon perimeter identity, the common-derivative quadratic, and the product identities for its paired roots.

Here are the genus-two winners for several common side counts when enough polygons are available. The [exact interval verifier](allocation_check.py) compares the neighboring integers using $\cosh(k f_m(A/k)/(2m))$, a Chebyshev polynomial in the cosine ratio. Strict unimodality makes those comparisons sufficient.

| Sides $m$ | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Winning active counts | 7 | 4 | 3 | 2 | 2 | 1 and 2 | 1 | 1 | 1 |

As a mixed example take one heptagon and one hexagon at genus two. The unique minimizing pair has positive unequal areas, about $7.4136$ and $5.1528$. A precise specification is $a_1=168\arctan u-2\pi,\ a_2=4\pi-a_1$, where $0.081700<u<0.081720$ isolates the unique zero described below. Put $\phi=2\arctan u$, $w=\cos^2(6\phi)$, $v=\cos^2(2\pi/3-7\phi)$. The sign of the perimeter derivative on the positive face is the sign of

$$ t_7(1-w)v(t_6-v)-t_6(1-v)w(t_7-w). $$

The verifier covers $\tan(\pi/84)\le u\le\tan(\pi/28)$ with rational intervals and certifies the signs of this expression, or of its derivative on isolating intervals. There are exactly two interior zeros. The first is a minimum and the second a maximum. One endpoint has an ideal hexagon, hence infinite cost. The single-heptagon endpoint is beaten even by the equal split, as certified by an algebraic comparison of $Q$. This proves uniqueness of the specified pair. The verifier uses only integer arithmetic with outward rounding, rational alternating bounds for $\pi$ via Machin's identity, and Taylor bounds for the trigonometric constants.

## Many sides

As the common number of sides tends to infinity the optimal component area and its perimeter-to-area ratio satisfy

$$ a_*(m)\sim (24\pi)^{1/3}m^{2/3},\qquad
h_m(a_*(m))=1+\frac{(24\pi)^{2/3}}8\,m^{-2/3}+o(m^{-2/3}). $$

For $a=v m^{2/3}$ with $v$ in a fixed compact subinterval of $(0,\infty)$ put $x=(a+2\pi)/(2m)$. Then

$$ f_m(a)=a+2\pi+\frac{(a+2\pi)^3}{24m^2}+O(m^{-2/3}) . $$

Indeed $\operatorname{arcosh}(\sec x)=\operatorname{artanh}(\sin x)=x+x^3/6+O(x^5)$. Multiplying its argument by $\cos(\pi/m)=1+O(m^{-2})$ perturbs $\operatorname{arcosh}$ by $O(m^{-2}/x)$ since $x\asymp m^{-1/3}$, and the perimeter has prefactor $2m$. This yields, uniformly on those compact intervals,

$$ m^{2/3}\big(h_m(v m^{2/3})-1\big)=2\pi/v+v^2/24+O(m^{-2/3}). $$

The limiting function has its unique minimum at $v_0=(24\pi)^{1/3}$. For any fixed $0<v_-<v_0<v_+$ its values at $v_\pm$ exceed the central value. By uniform convergence and unimodality of $h_m$, its minimizer lies strictly between $v_-m^{2/3}$ and $v_+m^{2/3}$ for large $m$. Letting the two endpoints approach $v_0$ proves the first asymptotic; substitution gives the second. In particular an area proportional to $m$ optimally uses a number of equal active polygons of order $m^{1/3}$ when sufficiently many are available.
