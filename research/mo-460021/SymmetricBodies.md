# A longest elliptical arc in a centrally symmetric body

Every compact centrally symmetric planar convex body with interior has a unique ellipse of greatest perimeter. Its center is the center of the body. By the [arc comparison](LongerEllipse.md) this full ellipse also beats every proper elliptical arc in that body. For a centrally symmetric polygon, the problem is a concave maximization over a convex set of symmetric $2\times2$ matrices, and at most three pairs of sides suffice to certify the optimum.

Center the body at zero and let $h(u)$ be its support function. Write an ellipse, including possible limits, as $m+S^{1/2}B_2$, where $B_2$ is the Euclidean unit disk and $S$ is positive semidefinite. Containment in the body is equivalent to

$$ |u\cdot m|+\sqrt{u^TSu}\ \le\ h(u) \qquad (|u|=1). $$

The perimeter, extended to count a segment twice, is given by the width integral

$$ F(S)=\int_0^{2\pi}\sqrt{u(t)^TSu(t)}\,dt,\qquad u(t)=(\cos t,\sin t). $$

This follows from the projection-length identity in the arc comparison, since a full ellipse has projected variation four times its projected radius. If $m\ne0$, replacing the ellipse by the centered ellipse with matrix $S+mm^T$ still gives a feasible ellipse, since $\sqrt{a^2+b^2}\le a+b$ for $a,b\ge0$. This strictly increases $F$: its integrand increases in all directions with $u\cdot m\ne0$. Thus every maximizing ellipse is centered.

The feasible centered matrices satisfy the linear inequalities $u^TSu\le h(u)^2$ and $S\succeq0$, giving a compact convex set. The objective $F$ is strictly concave: for distinct matrices their quadratic forms differ on an open set of directions, where strict concavity of the square root gives strict inequality. Continuity and compactness now give a unique maximizer.

It is a genuine ellipse. Some $\delta I$ with $\delta>0$ is feasible, so the zero matrix cannot maximize. For a nonzero rank-one $S$, write $q(t)=a\cos^2t$, $a>0$, in principal axes. Along the feasible segment $S_s=(1-s)S+s\delta I$ the difference quotient of the integrand converges away from the two zeros to

$$ \frac{\delta-q(t)}{2\sqrt{q(t)}} . $$

Its negative part is bounded uniformly in $s\in(0,1)$, since $\sqrt{(1-s)q+s\delta}\ge\sqrt{1-s}\sqrt q\ge(1-s)\sqrt q$. The positive part of the limiting quotient has a divergent integral near $t=\pi/2$, by comparison with $1/|t-\pi/2|$. Fatou's lemma gives an infinite positive right derivative, ruling out this candidate.

For a polygon given by $|n_i\cdot x|\le h_i$, use just the constraints $n_i^TSn_i\le h_i^2$. At the positive definite optimum the gradient is

$$ G=\tfrac12\int_0^{2\pi}\frac{u(t)u(t)^T}{\sqrt{u(t)^TSu(t)}}\,dt. $$

The first-order condition is that $G$ belong to the cone spanned by $n_i n_i^T$ over the tight pairs of sides. This is equivalent to the supporting-hyperplane condition by the finite-dimensional theorem of alternatives. Conversely any feasible positive definite $S$ obeying the condition is the unique maximizer by concavity. Conic Carathéodory in the three-dimensional space of symmetric matrices requires at most three of those sides' normal matrices. Thus the corresponding two or three strips alone already certify the same answer.

For a rectangle of side lengths $a,b$, reflection in either coordinate axis preserves the unique maximizer. The maximizing matrix is therefore diagonal in the side directions, and coordinatewise increase of the integral gives $S=\mathrm{diag}(a^2/4,b^2/4)$. Its ellipse touches all four side midpoints. By contrast, the [thin triangle example](LongerEllipse.md) has only a supremum.
