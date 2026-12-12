# A sharp bound for the longest circular arc in terms of diameter and inradius

Let a compact convex planar body have diameter $D$, inradius $r>0$, and longest circular arc length $M$, allowing a complete circle. If $4r\ge D$, then $M=2\pi r$. If $x=4r/D<1$, then

$$ M\ \le\ D\,\frac{1+x^2}{x}\arctan x. $$

The second bound is attained by a circular segment. Thus the two parameters suffice to determine the best universal upper bound, even though different bodies with the same parameters can have different longest arcs. The motivating polygon question asks for the longest arc in a specified body. [Nandakumar's question](https://mathoverflow.net/questions/460021/to-find-the-longest-circular-arc-that-can-lie-inside-a-given-convex-polygon)

An arc of radius $R$ and half-angle $\alpha\in(0,\pi]$ has length $2R\alpha$. Its hull contains a disk of radius $R(1-\cos\alpha)/2$: place it halfway between the chord and the arc midpoint on the symmetry axis. The disk touches the chord and is internally tangent to the original circle. This radius is also the inradius of the segment, by its width in the symmetry direction. For $\pi/2\le\alpha\le\pi$, concavity of $1-\cos\alpha$ on that interval gives $\pi(1-\cos\alpha)\ge2\alpha$. The length of any such arc is therefore at most $2\pi r$.

For $0<\alpha\le\pi/2$, the chord length and the disk containment give two bounds

$$ 2R\alpha\ \le\ \min\!\left(D\frac{\alpha}{\sin\alpha},\,4r\frac{\alpha}{1-\cos\alpha}\right). $$

The first entry increases with $\alpha$, since $\sin\alpha-\alpha\cos\alpha$ starts at zero and has positive derivative $\alpha\sin\alpha$. The second decreases, since $\alpha\sin\alpha-(1-\cos\alpha)$ starts at zero and has derivative $\alpha\cos\alpha>0$ in the interior. If $4r\ge D$, the first entry never exceeds $\pi D/2\le2\pi r$. A full incircle attains $2\pi r$.

If $x<1$, the entries meet exactly at $\alpha_*=2\arctan x$. On either side the smaller entry is at most its value there, namely the asserted bound. It also exceeds the full-incircle length: strict convexity of $1-\cos\alpha$ on $(0,\pi/2)$ gives $\pi(1-\cos\alpha_*)<2\alpha_*$. Take the circular segment with chord $D$ and half-angle $\alpha_*$. Its inradius is $r$, and its diameter is $D$ since the largest distance between points of its generating arc occurs at its endpoints. This proves sharpness. Circumscribed polygons converging to the segment give sharpness in the limit for polygons as well: diameter and inradius converge, and every approximant contains the extremal arc.

The thick-body case is sharp for every admissible pair $D/4\le r\le D/2$, for example on the radius-$r$ neighborhood of a segment of length $D-2r$.
