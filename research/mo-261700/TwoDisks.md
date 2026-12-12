# Visibility in a union of two disks or two homothetic ellipses

For a bounded planar region $K$, let $P(K)$ be its isoperimetric ratio $4\pi |K|/L(K)^2$ times the probability that the segment between two independent uniform points leaves $K$. O'Rourke and Paseman proposed the limiting figure made of two equal tangent disks as an optimizer among Jordan regions. Its limiting value is $1/4$. We prove that it is optimal over **all unions of two overlapping homothetic ellipses**, allowing arbitrary common eccentricity, sizes, relative positions and orientation. For two disks we also compute the exact invisible-pair measure. The conjecture for arbitrary Jordan regions remains open. [Original question and discussion](https://mathoverflow.net/questions/261700/shape-that-balances-isoperimetric-ratio-with-invisibility)

More precisely, if the two ellipses have scale ratio $r_1:r_2$, then

$$ P(K)<\frac{2r_1^2r_2^2}{(r_1^2+r_2^2)(r_1+r_2)^2}\le\frac14. $$

The first constant is sharp at every fixed ratio: let two circular disks of those radii approach external tangency through overlapping positions. Actual external tangency gives a non-Jordan limiting boundary. If one ellipse contains the other, the product is zero.

## Counting the invisible pairs

First take two disks with radii $r_1,r_2$ and center separation $d$ satisfying $|r_1-r_2|<d<r_1+r_2$. Let $S\in(0,\pi)$ be the angle opposite $d$ in the triangle of the two centers and either intersection point, so $\cos S=(r_1^2+r_2^2-d^2)/(2r_1r_2)$. The four-dimensional measure of **ordered** invisible pairs is

$$ I=r_1^2r_2^2 J(S),\qquad J(S)=2S^2+S\sin(2S)-4\sin^2 S. $$

Choose the line of centers as the horizontal axis, pointing from disk 1 to disk 2. Parametrize unoriented lines by the direction angle $-\pi/2<\theta<\pi/2$ and signed normal offset $t$. Write $z_i$ for the signed normal displacement from center $i$ to the line. On a line meeting both disks their chord lengths are $\ell_i=2\sqrt{r_i^2-z_i^2}$ and their chord midpoints have longitudinal separation $d\cos\theta$. Invisible pairs occur exactly when the two chord intervals are disjoint, with one endpoint of the pair in each. Boundary coincidences have measure zero.

For points on a line with longitudinal coordinates $p,q$, the planar pair integral has Jacobian $|p-q|\,dp\,dq\,d\theta\,dt$, by differentiating the parametrization of the two points. Integrating over the two disjoint intervals gives $2d\cos\theta\,\ell_1\ell_2$ for the two orders. The change $(t,\theta)\mapsto(z_1,z_2)$ has absolute Jacobian $d\cos\theta$, canceling the separation factor.

Put $z_i=r_i\cos\phi_i$, $0<\phi_i<\pi$. The chords are disjoint exactly when

$$ (r_1\sin\phi_1+r_2\sin\phi_2)^2+(r_1\cos\phi_1-r_2\cos\phi_2)^2<d^2, $$

since the normal separation of the centers is $|z_1-z_2|$. This inequality also guarantees a line with those signed displacements. Expansion gives $\cos(\phi_1+\phi_2)>\cos S$. The two triangles $\phi_1+\phi_2<S$ and $\phi_1+\phi_2>2\pi-S$ make equal contributions by reflection. The resulting integral is

$$ J(S)=16\int_{\phi,\psi>0,\ \phi+\psi<S}\sin^2\phi\,\sin^2\psi\,d\phi\,d\psi. $$

Indeed the convolution in the integrand at $\phi+\psi=s$ integrates to $s/4+s\cos(2s)/8-3\sin(2s)/16$. Integration up to $S$ gives the displayed formula. In particular $0<J(S)\le2S^2$: the correction to $2S^2$ is $2\sin S(S\cos S-2\sin S)\le0$, as $\sin S-S\cos S$ starts at zero and has derivative $S\sin S\ge0$.

An equivalent probabilistic consequence is that if one point is sampled uniformly in each disk, their probability of being invisible in the union is $J(S)/(2\pi^2)$. This depends only on the intersection angle, even for arbitrarily different radii. It is strictly increasing from zero to one as $S$ goes from zero to $\pi$, by the positive triangle integral. The [direct-sampling check](check_pairs.py) tests segments against the actual opening between the disks, including examples in which the smaller disk's center lies inside the larger disk.

## Area, perimeter and an arbitrary affine deformation

Let $\delta_i$ be the angles of the same triangle at the centers, let $u_i=\pi-\delta_i$, and let $h=r_1\sin\delta_1=r_2\sin\delta_2$ be half the common chord. Put $x=\pi+S=u_1+u_2$ and $y=\sin S$. The exposed circular arcs have lengths $2r_i u_i$. The area $A$ of the union and its perimeter $2U$ are

$$ A=r_1^2 u_1+r_2^2 u_2+r_1r_2 y,\qquad U=r_1u_1+r_2u_2. $$

The extra area term is $dh=r_1r_2\sin S$, by the triangle area formula. The larger radius has the larger $u_i$, since the angle at its center is opposite the smaller radius. Thus, writing $a=(r_1^2+r_2^2)/2$, $b=(r_1+r_2)/2$, and $c=r_1r_2$, we have $A\ge ax+cy$ and $U\ge bx$.

Visibility probability is invariant under invertible affine maps. To bound the isoperimetric ratio after such a map, normalize its absolute determinant to one by a dilation; translations and orthogonal factors do not affect lengths. Its positive symmetric part $T$ now has determinant one. If $v$ is a unit boundary tangent, $|Tv|\ge v^T T v$. Consequently the transformed perimeter satisfies

$$ L_T\ge\operatorname{tr}(TM)\ge2\sqrt{\det M},\qquad M=\int_{\partial K} vv^T\,ds. $$

The second step is the arithmetic-geometric mean inequality for the eigenvalues of $T^{1/2}MT^{1/2}$. In the horizontal and vertical coordinates $M$ is diagonal with entries $U+C,U-C$, up to order, where

$$ C=\tfrac12\sum_i r_i\sin(2\delta_i)=h(\cos\delta_1+\cos\delta_2). $$

This follows by integrating the squared sine and cosine of the tangent direction along each exposed arc. Since $\delta_1+\delta_2=\pi-S$, the identities for sums of cosines and products of sines give

$$ 0\le C/\sqrt c
 =\sqrt{\sin\delta_1\sin\delta_2}\,(\cos\delta_1+\cos\delta_2)
 \le 2\cos(S/2)\sin(S/2)=y. $$

It follows that

$$ A\det M \ge (ax+cy)(b^2 x^2-c y^2)\ \ge\ a b^2 x^3. $$

For the last inequality, set $t=y/x<1/3$. After expansion and cancellation it suffices that $b^2\ge at+ct^2$. This holds since $c\le a$, $b^2\ge a/2$, and $t+t^2<4/9$. All multiplied factors are positive.

Finally the elementary identity $(\pi+S)^3-8\pi S^2=(\pi-S)(\pi^2+4\pi S-S^2)>0$ holds for $0<S<\pi$. Combining the bounds gives

$$ P(TK)=\frac{4\pi I}{A L_T^2}
\le \frac{2\pi c^2 S^2}{ab^2(\pi+S)^3}
<\frac{c^2}{4ab^2}
=\frac{2r_1^2r_2^2}{(r_1^2+r_2^2)(r_1+r_2)^2}. $$

Every pair of homothetic ellipses is an affine image of such a pair of disks. At external tangency $S\to\pi$, $I\to2\pi^2r_1^2r_2^2$, $A\to\pi(r_1^2+r_2^2)$ and $L\to2\pi(r_1+r_2)$ for the circular family, giving equality in the limit. The final bound $1/4$ and its strictness for unequal radii follow by two applications of arithmetic-geometric mean.

The [Lean certificate](DiskBounds.lean) evaluates the full angular double integral and verifies its upper bound, the affine perimeter estimate in scalar form and the strict final angle inequality. The passage from planar point pairs to the angular integral and the boundary tangent matrix are proved above.
