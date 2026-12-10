# The three-cone spherical orbifold in Euclidean space

The curvature-one sphere with three cone angles $\pi$ in the [MathOverflow question](https://mathoverflow.net/questions/425709) has a unique convex isometric realization in $\mathbb R^3$, up to a rigid motion. Its boundary is smooth with curvature one away from the three cone points. The realization argument does not give particular Cartesian coordinate functions for the embedded surface.

## Realization and the parametrization question

Let $G$ consist of the identity and the three half-turns about the coordinate axes of the unit sphere. Its quotient $S^2/G$ is two spherical octants glued along their boundaries. To see the two sheets, take the three absolute coordinates of a lift and remember the sign of their product. The signs coalesce where a coordinate vanishes. At an octant vertex two angles $\pi/2$ meet, giving cone angle $\pi$. The three vertices are mutually at intrinsic distance $\pi/2$. Equivalently, the order-two spherical triangle orbifold has orientation-preserving group $G$.

This supplies an existing intrinsic metric, so it suffices to apply the realization part of the proof of Theorem 15 of Gálvez, Hauswirth and Mira. A spherical cone metric with these positive angle deficits has nonnegative Alexandrov curvature on a topological sphere. Alexandrov's realization theorem gives a convex surface; a doubled planar convex body is excluded because its face interiors are flat. Pogorelov's rigidity and regularity theorems give uniqueness up to rigid motion and smoothness wherever the prescribed metric has smooth positive curvature. [Gálvez, Hauswirth and Mira, §4, proof of Theorem 15, pp. 21–22 of the preprint](https://arxiv.org/pdf/1007.2523#page=21) · [Published paper](https://doi.org/10.1016/j.aim.2012.11.019)

The authors give an implicit harmonic Gauss-map reconstruction in §5, Theorem 16. The displayed rotational parametrization in §2 treats two cone points. I did not locate explicit coordinate functions, or an explicit Gauss map, for this equal three-cone case. [Gálvez, Hauswirth and Mira, §5](https://arxiv.org/pdf/1007.2523#page=22)

## An explicit conformal coordinate for the intrinsic metric

In stereographic coordinate $z$ on the covering round sphere, the four transformations are $z,-z,1/z,-1/z$. Their invariant rational parameter

$$
w=\tfrac12(z^2+z^{-2})
$$

has degree four, with branch values $-1,1,\infty$. Away from these three points the quotient metric in the $w$-plane is explicitly

$$
ds^2=\frac{|dw|^2}{|w^2-1|\,\bigl(2+|w-1|+|w+1|\bigr)}.
$$

Indeed $dw/dz=z-z^{-3}$, $|w^2-1|=|z^4-1|^2/(4|z|^4)$, and $|w-1|+|w+1|=|z|^2+|z|^{-2}$. Substitution gives $4|dz|^2/(1+|z|^2)^2$, the curvature-one round metric. Thus the formula supplies an explicit first fundamental form for a Euclidean parametrization sought in the question.

## Exact intrinsic distances and centers

For unit lifts $x,y$, set $a=x_1y_1$, $b=x_2y_2$, $c=x_3y_3$. The intrinsic distance is

$$
d([x],[y])=\arccos M,\qquad
M=\max\{a+b+c,\ a-b-c,\ -a+b-c,\ -a-b+c\}.
$$

Indeed the quotient distance is the minimum over the four spherical distances $d_{S^2}(x,gy)$, and arccosine reverses order. The four dot products sum to zero. Their maximum vanishes exactly when all four vanish, equivalently $a=b=c=0$. Thus the diameter is $\pi/2$, and a pair is diametrical exactly when its lifts have disjoint coordinate supports. In particular a generic point has eccentricity strictly less than the diameter.

For any $x$ with three nonzero coordinates its eccentricity, the maximum distance from $[x]$, is

$$
\operatorname{ecc}([x])=
\arccos\!\left(\frac{1}{\sqrt{x_1^{-2}+x_2^{-2}+x_3^{-2}}}\right).
$$

To prove the formula, let $T$ be the convex hull of $Gx$ and let $y$ run over the unit sphere. The maximum dot product above is the support function $h_T(y)$. Its minimum is the radius of the largest origin-centered ball in $T$, since $T$ is the intersection of its supporting half-spaces. The four vertices of $T$ are the images of $(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)$ under the diagonal map with entries $x_i$. The tetrahedron before scaling has face inequalities $v\cdot z\ge-1$ for those same four vertices $v$. After scaling, all four face planes are at distance $(\sum_i x_i^{-2})^{-1/2}$ from zero. If any $x_i=0$, a coordinate axis missing from its support gives eccentricity $\pi/2$.

Finally $(\sum_i x_i^2)(\sum_i x_i^{-2})\ge9$, with equality precisely when the three absolute coordinates are equal. The intrinsic radius is therefore $\arccos(1/3)$. There are exactly two centers, represented by $(1,1,1)/\sqrt3$ and its antipode; they label the two octant sheets.

The [Lean certificate](OctantMetric.lean) checks the diameter, all pairs attaining it, the tetrahedral inequality $\sum a_i^2\le3M^2$, the eccentricity of the positive octant center, and the polynomial identities used in the conformal coordinate. The proof for the eccentricity of an arbitrary point and the application of the realization theorem are given above.
