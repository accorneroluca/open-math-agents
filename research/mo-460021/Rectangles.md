# The longest circular arc in every rectangle

Let a rectangle have side lengths $a\ge b>0$. If $a\le2b$, an incircle is a longest circular arc and its circumference is $\pi b$. If $a\ge2b$, a longest arc joins the endpoints of a long side and touches the opposite side at its midpoint. Its length is

$$ \frac{a^2+4b^2}{2b}\arctan\frac{2b}{a}. $$

At $a=2b$ both constructions apply. This gives a closed formula for a family of polygons in [Nandakumar's longest-arc question](https://mathoverflow.net/questions/460021/to-find-the-longest-circular-arc-that-can-lie-inside-a-given-convex-polygon).

## A bounding-box inequality

Define $G(0)=1$ and

$$ G(t)=\begin{cases}(1+t^2)\arctan(t)/t,&0<t\le1,\\
\pi t/2,&t\ge1,\end{cases}\qquad M(w,h)=wG(2h/w). $$

The function $M$ is nondecreasing separately in $w,h>0$. Indeed $G'(t)=1/t+(1-1/t^2)\arctan t>0$ for $0<t<1$, using $\arctan t<t$. At fixed $h$ the derivative with respect to $w$ in this range is $2\arctan(t)/t-1>0$, since $\arctan t=\int_0^t (1+s^2)^{-1}ds>t/2$. For $t\ge1$, $M=\pi h$, and the two pieces agree. Also $M(w,h)\ge\pi h$: when $0<t<1$, put $\alpha=2\arctan t$ and use $\pi(1-\cos\alpha)<2\alpha$, by strict convexity on $[0,\pi/2]$. This says that the minor arc with chord $w$ and sagitta $h$ is longer than $\pi h$.

A second property will handle tilted arcs. The ratio $G(t)/\sqrt{1+t^2}$ increases on $[0,\infty)$. Up to $1$ it is $\theta/\sin\theta$, where $\theta=\arctan t$, and thereafter it is $\pi t/(2\sqrt{1+t^2})$. Consequently, for $0\le T,z\le1$,

$$ G(T+z)\ \ge\ G(T)\sqrt{1+z^2}, $$

because $1+(T+z)^2-(1+T^2)(1+z^2)=Tz(2-Tz)\ge0$.

## Fitting an arbitrary arc

An arc of half-angle at least $\pi/2$ has length at most the circumference of a circle in its hull, by the [circular-segment disk estimate](CircularBounds.md), so its length is at most $\pi b$. For a minor arc we scale all lengths by its radius, making that radius one. Let $\alpha\in(0,\pi/2]$ be the half-angle, $s=\sin\alpha$, $c=\cos\alpha$, and $T=\tan(\alpha/2)=(1-c)/s$. By reflection take the chord to have inclination $\beta\in[0,\pi/2]$ to the long side. Denote by $w,h$ the horizontal and vertical extents of the arc in these scaled coordinates.

The chord gives $w\ge2s\cos\beta$ and $h\ge2s\sin\beta$. The vertical difference between the arc midpoint and the lower endpoint, after reflecting across the horizontal axis if needed, gives the further bound

$$ h\ \ge\ (1-c)\cos\beta+s\sin\beta. $$

Indeed relative to the chord midpoint the arc midpoint has normal displacement $1-c$, while the endpoints have signed tangential displacements $\pm s$. If $\beta\ge\pi/4$, then $h\ge\sqrt2\sin\alpha\ge(2\sqrt2/\pi)\alpha$ and the length $2\alpha$ is less than $\pi h$. Otherwise put $z=\tan\beta$. Separate monotonicity and the inequality above yield

$$
M(w,h)\ \ge\ 2s\cos\beta\,G(T+z)
\ \ge\ 2sG(T)=2\alpha .
$$

Rescaling and using $w\le a,\ h\le b$ in the original coordinates shows that every arc has length at most $M(a,b)$. If $a\le2b$ the incircle attains $M=\pi b$. If $a\ge2b$ the minor circular segment with chord $a$ and sagitta $b$ fits in the rectangle and its bounding arc has the displayed length. This proves both formulas.
