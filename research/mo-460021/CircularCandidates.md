# A finite candidate list for the longest circular arc in an algebraic polygon

For every bounded convex polygon $P$ with interior and real algebraic vertices, one can compute a finite list containing the length of a longest circular arc in $P$. The largest entry is the answer. Each entry is either the incircle circumference or comes with a feasible minor arc. Each nonalgebraic interior candidate parameter is specified by a unique zero of a computable strictly monotone function on an interval with algebraic endpoints. The list is independent of the requested numerical accuracy. Evaluating it gives certified enclosures of the optimum to arbitrary precision. This is a finite critical-point algorithm for the [original question](https://mathoverflow.net/questions/460021/to-find-the-longest-circular-arc-that-can-lie-inside-a-given-convex-polygon). Its algebraic decomposition can be costly. The question's proposed linear running time remains open.

## A compact algebraic envelope

A circular arc with half-angle $\alpha\in[\pi/2,\pi]$ cannot improve on an incircle, by the disk in its hull as in the [diameter and inradius bound](CircularBounds.md). Compute the incircle radius by maximizing $r$ under the half-plane constraints $a_i\cdot m+r|a_i|\le b_i$. Include $2\pi r$ in the candidate list.

For $0<\alpha\le\pi/2$ use $u=\tan(\alpha/2)\in(0,1]$ and write $q$ for the half-chord. For unit half-chord, with the chord on the horizontal axis, the circular segment is precisely

$$ K_u=\{(X,Y): -1\le X\le1,\quad Y\ge0,\quad
 u(X^2+Y^2-1)+(1-u^2)Y\le0\}. $$

Completing the square gives the circle with center $(0,-(1-u^2)/(2u))$ and radius $(1+u^2)/(2u)$. The same inequalities at $u=0$ give the segment $[-1,1]\times\{0\}$. Define $q(u)$ to be the greatest $q\ge0$ for which $m+qUK_u\subset P$ for some translation $m$ and planar rotation $U$. The admissible data are bounded: $q\le D/2$, where $D$ is the polygon diameter, $m\in P$, and $U$ is orthogonal. The sets $K_u$ vary continuously in Hausdorff distance on $[0,1]$. Their height is bounded by the sagitta $u$, which tends to zero at the segment limit. Away from zero their circular upper graphs are continuous jointly in $(u,X)$. Thus the feasible set is closed and compact, and every $q(u)$ is attained. It is positive since $P$ contains a disk and each $K_u$ lies in the unit disk.

The graph of $q(u)$ has a real closed field formula. Use variables $m$, the sine and cosine of a rotation, and the two coordinates of a universally quantified point of $K_u$ to express containment in the listed half-planes. Add that no larger $q$ is feasible. All data are algebraic. Real quantifier elimination and cylindrical algebraic decomposition compute the graph as finitely many algebraic points and analytic algebraic function branches on open intervals with algebraic endpoints. On each branch implicit differentiation computes $q'$ after removing finitely many singular or ramified points. These operations only use real algebraic geometry. [Collins and standard references on real quantifier elimination](https://www.karlin.mff.cuni.cz/~stovicek/index.php/en/1516zs-nmag498)

At a given $u>0$ the greatest length is

$$ f(u)=p(u)\arctan u,\qquad p(u)=2q(u)(1+u^2)/u. $$

At zero the continuous length factor multiplying $q$ has value $2$. Compactness therefore gives a maximizing feasible parameter for the extended problem. The zero-angle chord cannot be a winner. Take diameter endpoints $A,B$ and an interior point $C$ off their line. Its orthogonal projection is strictly between them (by the diameter property). A sufficiently shallow minor arc from $A$ to $B$ towards $C$ fits in their triangle: its endpoint tangent slopes have absolute value $\tan\alpha$, smaller than the absolute slopes of both triangle sides at $A,B$. The arc lies below its two endpoint tangents and has length strictly greater than $D$. Hence zero may be omitted.

## Isolating all critical points

Include the values $f(u)$ at the positive endpoints of the decomposition. Divide each analytic branch further at the finitely many isolated zeros of $p'$, adding those values as well. If $p'$ vanishes identically then $f$ is increasing there. Elsewhere define

$$ H(u)=\arctan u+\frac{p(u)}{(1+u^2)p'(u)},\qquad f'(u)=p'(u)H(u). $$

The derivative $H'$ is algebraic on the branch. Subdivide by the sign of $H'$, again including all positive isolated subdivision points. If $H'\equiv0$, evaluate $H$ at an interior rational sample. Its algebraic summand is finite and $\arctan u$ is transcendental at every nonzero algebraic $u$, so $H$ is a nonzero constant. On the other subintervals $H$ is strictly monotone and can have only one zero. Decide whether this zero exists from the two one-sided limits. The limits of the algebraic summand can be computed in the extended real algebraic numbers. At a positive algebraic endpoint the addition of $\arctan u$ cannot yield zero if the limit is finite; certified numerical refinement decides its sign. At zero its sign is simply that of the algebraic limit, including possible equality, and strict monotonicity handles a zero endpoint limit. These transcendence statements follow from $e^{2i\arctan u}=(1+iu)/(1-iu)$ and [Lindemann's theorem](https://encyclopediaofmath.org/wiki/Lindemann_theorem).

Include $f$ at each resulting isolated zero. Bisection with rational interior points computes nested enclosures of that zero, since there is no equality at a positive rational sample. Interior maxima appear in the list by the derivative test. At endpoints we use the actual value of $q$ from its graph, so the procedure does not need to assume continuity of the maximizing placements. Algebraic cell selection gives maximizing placements for algebraic parameters. For a transcendental isolated parameter, a cell decomposition of the feasible placements over the graph gives a section defined there by successive algebraic root functions of the parameter, hence an isolatable placement as well. The signs in the base variable are decided by its isolating interval, because it cannot equal a real algebraic subdivision endpoint.

Taking the largest of the finitely many lower bounds and of the corresponding upper bounds produces a narrowing interval for the answer, even in case of tied values. A candidate whose lower bound is within a prescribed positive tolerance of the largest upper bound gives a feasible arc to that accuracy. The output is an exact finite maximum expression and isolating data for its entries; it does not require an exact comparison oracle for unrelated transcendental critical values.
