# Four prescribed radii on the rim of a wheel

Hooman asked whether the radii of the outer circles in a primal–dual circle packing can be prescribed. Ori Gurel-Gurevich suggested the wheel with four rim vertices and radii $1,1,1,0.01$ as an obstruction. For this graph, the positive radii that can be prescribed are **exactly those for which the opposite reciprocal-radius sums agree**. In particular three equal radii force the fourth to equal them. The primal tangencies alone also give the bound $s>1/16$ when the other three radii are $1$. [Original question and clarification](https://mathoverflow.net/questions/110141#comment283959_110141) · [Gurel-Gurevich's example](https://mathoverflow.net/questions/110141#comment284234_110141)

## Opposite pairs in a primal–dual packing

Write $r_1,r_2,r_3,r_4$ for the rim radii in cyclic order. Every planar primal–dual packing of the four-rim wheel with bounded primal disks satisfies

$$\frac1{r_1}+\frac1{r_3}=\frac1{r_2}+\frac1{r_4}.$$

For example, the cyclic radii $(1/2,1/3,1/2,1)$ are realizable: each opposite curvature sum is $4$. Once three positive radii are fixed, the equation gives the fourth uniquely if its reciprocal is positive.

To see this, start with four unit rim disks centered at $\sqrt2,i\sqrt2,-\sqrt2,-i\sqrt2$ and a hub of radius $R=\sqrt2-1$ centered at zero. In the dual packing the four inner face disks have radius $R$ and centers $(\pm R,\pm R)$. The unit circle centered at zero bounds the exterior dual disk. Adjacent primal circles and their corresponding dual circles touch at the same point with perpendicular tangents. For example, the right and top rim disks touch at $(1/\sqrt2,1/\sqrt2)$, where the inner face circle centered at $(R,R)$ touches the outer dual circle. The hub and the right rim disk touch at $(R,0)$, where two neighboring inner face circles touch. Symmetry gives every other edge.

The spherical uniqueness theorem of Felsner and Rote now gives every marked realization by a Möbius transformation, allowing a reflection for reversed orientation. For $T(z)=(az+b)/(cz+d)$, a unit disk with center $z$ whose image remains a bounded disk has image curvature (reciprocal radius)

$$K(z)=\frac{|cz+d|^2-|c|^2}{|ad-bc|}.$$

Indeed, substitution of the inverse map in the unit-circle equation gives $|(d+cz)w-(b+az)|^2=|a-cw|^2$. Completing the square gives the stated radius. Boundedness of the image disk ensures the numerator of $K$ is positive. The cross terms cancel in $K(z)+K(-z)$, leaving $2(|c|^2|z|^2+|d|^2-|c|^2)/|ad-bc|$. This depends only on $|z|$. Both opposite pairs in the square model have $|z|=\sqrt2$. Reflection preserves the same calculation. [Felsner and Rote, Theorem 1](https://doi.org/10.4230/OASIcs.SOSA.2019.8)

### Constructing a packing with the prescribed radii

Conversely, suppose the four positive curvatures in cyclic order are $K+x,K+y,K-x,K-y$. Their positivity implies $|x|,|y|<K$, so $L=\sqrt{x^2+y^2}<q=\sqrt2 K$. Set

$$c=\frac{x-iy}{q+\sqrt{q^2-L^2}},\qquad t=|c|,\qquad a=\frac{1+t^2}{K}.$$

Apply $T(z)=az/(cz+1)$ to the square model. The real number $t=L/(q+\sqrt{q^2-L^2})$ satisfies $0\le t<1$ and $2qt=L(1+t^2)$. Consequently $2\sqrt2 c/a=x-iy$, also when $L=0$. On a rim center $z$ with $|z|=\sqrt2$, the curvature formula reads $K(z)=K+2\operatorname{Re}(cz)/a$. At the four centers in order these are precisely the prescribed curvatures.

The pole is outside the closed unit circle since $|c|<1$ (for $c=0$ the map is a similarity). This keeps the hub and all four bounded dual disks finite and the outer dual disk exterior. Positivity of each prescribed rim curvature puts the pole outside each corresponding closed rim disk as well. The transformed configuration is therefore a planar primal–dual packing with the same outer face.

## A bound using only the primal disks

Translate the hub center to the origin and write $R$ for its radius. Let $a,b,c$ be the centers of the three unit disks, in rim order. Their pairwise distances are at least 2 and their norms are $R+1$. The identity

$$\|a-b\|^2+\|a-c\|^2+\|b-c\|^2+\|a+b+c\|^2
=3(\|a\|^2+\|b\|^2+\|c\|^2)$$

gives $12\le 9(R+1)^2$, hence $R>2/13$.

Write $d$ for the center of the fourth disk and $m=(a+c)/2$. The fourth disk touches the hub and the unit disks at $a$ and $c$. Thus $\|d\|=R+s$ and $\|a-d\|=\|c-d\|=1+s$. Set $u=\|m-d\|$. The parallelogram identity at $d$ gives

$$u^2+\tfrac14\|a-c\|^2=(1+s)^2.$$

If $s\le 1/16$, it follows that $u^2\le 33/256<(23/64)^2$. Subtracting the same midpoint identity at $d$ from the identity at the origin gives

$$\|m\|^2-u^2=(1+R)^2-(1+s)^2.$$

The triangle inequality gives $\|m\|\le u+R+s$. After squaring and simplifying, the preceding equality implies

$$R-s\le (R+s)(s+u)\le \tfrac{27}{64}(R+s).$$

This would force $R\le 91s/37\le 91/592<2/13$, a contradiction.

[The Lean file](WheelObstruction.lean) verifies the image-circle discriminant, the opposite-curvature identity, the real parameter for the constructive converse, and the $1/16$ bound in every real inner-product space. The primal argument permits the two unit disks neighboring the fourth disk to be separated.
