# Every proper elliptical arc contains a longer complete ellipse in its convex hull

Let $\Gamma$ be a nontrivial proper arc of a nondegenerate planar ellipse. Its convex hull contains a complete nondegenerate ellipse whose perimeter is **strictly greater** than the length of $\Gamma$. In particular no convex region can contain an elliptical arc longer than every full ellipse it contains. This answers the ellipse question at the end of Nandakumar's post. The earlier project result concerns circular arcs. [Original question, final paragraph](https://mathoverflow.net/questions/460021/to-find-the-longest-circular-arc-that-can-lie-inside-a-given-convex-polygon)

## The ellipse to use

Represent the given arc as an invertible affine image of the unit-circle arc $\gamma(t)=(\cos t,\sin t)$ for $-\alpha\le t\le\alpha$, where $0<\alpha<\pi$. Put

$$ a=\frac{1-\cos\alpha}{2},\qquad c=1-2a=\cos\alpha,\qquad d=\sin\alpha. $$

Use the same affine transformation on the full ellipse

$$ e(t)=(1-a+a\cos t,\ \sqrt a\sin t),\qquad 0\le t\le2\pi. $$

This ellipse lies in the circular segment $\operatorname{conv}\gamma=\{(x,y):x\ge c,\ x^2+y^2\le1\}$. Indeed $x\ge1-2a=c$ and, with $w=\cos t$,

$$ x^2+y^2=1-a(1-a)(1-w)^2\le1. $$

Affine maps preserve this containment. Comparing lengths after a general affine map requires control of projections in all directions.

## A directional comparison

For a real-valued path let $V$ denote total variation. Normalize a nonzero projection vector to unit length. Reflection symmetry of the two curves about the horizontal axis, and invariance of variation under sign changes of the entire projection, let us write this vector as $(u,v)$ with $u,v\ge0$ and $u^2+v^2=1$. The variation of the projection of the complete ellipse is

$$ W=4\sqrt{a^2u^2+av^2}. $$

For the original arc the projected path is $u\cos t+v\sin t=\cos(t-\phi)$, where $0\le\phi\le\pi/2$ and $\cos\phi=u$. Counting its turning points gives the following identities, using $d^2=4a(1-a)$.

| Condition | Variation $V$ of the arc | $W^2-V^2$ |
|---|---:|---:|
| $u<c$ | $2vd$ | $16a^2$ |
| $u<-c$ and $u\ge c$ | $4-2vd$ | $16(a^2-1+vd)$ |
| $u\ge c$ and $u\ge-c$ | $2(1-uc)$ | $4(1-u)(1+u-2c)$ |

In the first case the projection is monotone. In the second it passes both its maximum and minimum, and the complementary arc has monotone projection with variation $2vd$. In the third it reaches its maximum and returns toward the other endpoint. The formulas agree when a turning point coincides with an endpoint.

The first difference is positive. In the second case $a>1/2$ and $v\ge d$ because $u<-c$ and $u^2+v^2=c^2+d^2=1$. Hence

$$ a^2-1+vd\ \ge\ a^2-1+d^2=(1-a)(3a-1)>0. $$

In the third case $1+u-2c\ge1-c>0$. This gives $W\ge V$ in all directions, with strict inequality whenever $v>0$. The horizontal projection has equal variation.

## Passage to length

For a continuously differentiable planar curve $g$,

$$ \operatorname{length}(g)=\frac14\int_0^{2\pi} V\big((\cos s,\sin s)\cdot g\big)\,ds. $$

This follows by integrating the absolute projected velocity. For every vector $v$, the integral of $|v\cdot(\cos s,\sin s)|$ from zero to $2\pi$ is $4|v|$. If $L$ is the linear part of the affine transformation, projecting $Lg$ on $w$ amounts to projecting $g$ on $L^Tw$. Since $L$ is invertible, that covector is nonhorizontal except at two directions. Integration of the strict directional comparison proves that the displayed full ellipse has greater perimeter than the given elliptical arc.

The uniform factor one is sharp. For a fixed $0<\alpha<\pi$, apply $(x,y)\mapsto(x,\varepsilon y)$ and let $\varepsilon\downarrow0$. Both lengths tend to the variation of their horizontal projections, which is $2(1-\cos\alpha)$. In fact no full ellipse in the flattened segment can have a larger limiting perimeter: its horizontal variation is at most twice the segment's horizontal width, and its vertical variation is at most twice the vertical width, which tends to zero.

The [Lean certificate](ArcBounds.lean) checks the segment containment and the three squared projection comparisons, including strictness away from the horizontal direction.

## A convex polygon where the supremum is never attained

The distinction between the supremum and a maximum matters even for triangles. Fix $0<h<1$ and let $T$ have vertices $(-1,0),(1,0),(0,h)$. The supremum of perimeters of its full ellipses is exactly $4$, and every nondegenerate ellipse has smaller perimeter. The same supremum applies to all of its elliptical arcs.

Write an ellipse as $(x_0+A\cdot w,y_0+B\cdot w)$ with $w=(\cos t,\sin t)$ and row vectors $A,B$. The three side inequalities, applied for every $w$, give

$$ y_0\ge |B|,\qquad \pm x_0+y_0/h+|\pm A+B/h|\le1. $$

Adding the last two and using the triangle inequality gives $|A|\le1-y_0/h\le1-|B|/h$. The perimeter is at most the sum of the variations of the two coordinates, hence at most $4(|A|+|B|)\le4-4(1/h-1)|B|<4$ for a nondegenerate ellipse. Conversely, for $0<\varepsilon<h/2$ take the ellipse centered at $(0,\varepsilon)$ with horizontal and vertical semiaxes $1-2\varepsilon/h$ and $\varepsilon$. Its enclosing rectangle lies in $T$, and its perimeter is at least $4(1-2\varepsilon/h)$. This proves the claimed supremum. Removing an arbitrarily short open subarc gives the same limiting value among proper arcs.
