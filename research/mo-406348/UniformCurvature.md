# Closed surfaces with uniformly distributed curvature

**Theorem.** A closed connected smooth surface admits a Riemannian metric whose Gaussian curvature, sampled according to normalized area, is uniform on a nondegenerate interval if and only if the surface is diffeomorphic to $S^2$. Every prescribed interval $[a,b]$ with $0<a<b$ occurs on a strictly convex real-analytic sphere in $\mathbb R^3$. For each dimension $n\ge3$ there is also a closed real-analytic Riemannian $n$-manifold with uniformly distributed scalar curvature.

Throughout, the measure on the underlying manifold is its normalized Riemannian volume; uniformity refers to its pushforward under the curvature function. [Original MathOverflow question](https://mathoverflow.net/questions/406348/curvature-function-as-a-random-variable-with-uniform-distribution)

## Balancing the prescribed curvature on the sphere of normals

Let $\omega$ be round area on the unit sphere, and write its points as $u=(x,y,z)$. The classical Minkowski problem, with Lewy's analytic regularity theorem, says that a positive analytic function $k(u)$ is the Gaussian curvature at the point of outward normal $u$ on a closed strictly convex analytic surface provided

$$\int_{S^2}\frac{u}{k(u)}\,d\omega(u)=0.$$

The inverse Gauss map sends $d\omega/k$ to surface area. This Jacobian is essential when prescribing the law observed by sampling the surface. [Cheng and Yau, introduction, including the two-dimensional analytic theorem](https://math.jhu.edu/~js/Math646/cheng-yau.minkowski.pdf#page=1)

Define the increasing function

$$L(s)=\sqrt{\frac{a^2+b^2+(b^2-a^2)s}{2}},\qquad -1\le s\le1,\qquad w(s)=1/L(s).$$

For any real-analytic odd function $\theta(z)$, set

$$f_\theta(x,y,z)=x\cos\theta(z)+y\sin\theta(z).$$

Rotating each circle of constant $z$ by the angle $-\theta(z)$ is an analytic, area-preserving diffeomorphism of the sphere: in longitude-height coordinates it is $(\varphi,z)\mapsto(\varphi-\theta(z),z)$ and $d\omega=d\varphi\,dz$. Thus $f_\theta$ has precisely the same distribution as $x$, uniform on $[-1,1]$ for normalized round area. The half-turn $(x,y,z)\mapsto(x,-y,-z)$ preserves $f_\theta$; hence the $y$ and $z$ components of $\int u\,w(f_\theta)\,d\omega$ vanish.

To cancel the $x$ component, first take $\theta=0$. Since $w$ is strictly decreasing,

$$I_0=\int_{S^2}xw(x)\,d\omega
     =2\pi\int_0^1 s\bigl(w(s)-w(-s)\bigr)\,ds<0.$$

Now put $\theta_M(z)=\pi\tanh(Mz)$. As $M\to\infty$, $f_{\theta_M}\to-x$ away from the equator. Dominated convergence gives

$$\int_{S^2}xw(f_{\theta_M})\,d\omega\longrightarrow
\int_{S^2}xw(-x)\,d\omega=-I_0>0.$$

Fix a finite $M$ making this integral positive. Varying $\theta=t\theta_M$ continuously for $0\le t\le1$ supplies a zero. For this choice, $k=L(f_\theta)$ is positive and real analytic and satisfies all three Minkowski conditions.

## The resulting law

Under normalized round area the random variable $s=f_\theta$ has density $1/2$. On the realized surface, the corresponding area element is weighted by $1/L(s)$. Writing $q=L(s)$ gives

$$\frac{ds}{dq}=\frac{4q}{b^2-a^2},\qquad
 \frac{1}{q}\,\frac{ds}{dq}=\frac{4}{b^2-a^2},\qquad a\le q\le b.$$

After normalization the density of Gaussian curvature is therefore exactly $1/(b-a)$ on $[a,b]$. For example, the resulting total surface area is $8\pi/(a+b)$, as also follows from Gauss–Bonnet.

The same construction realizes any strictly positive real-analytic probability density $h$ on a compact positive interval $[a,b]$, with $h$ analytic in a neighborhood of the interval. Use the increasing analytic inverse defined by

$$\frac{1+s}{2}=
\frac{\int_a^{L(s)} qh(q)\,dq}{\int_a^b qh(q)\,dq}.$$

Then $q^{-1}ds/dq$ is a constant multiple of $h(q)$. The same balancing argument applies unchanged to the strictly decreasing weight $1/L$.

## The obstruction on other closed surfaces

More generally, let $F$ be a nonconstant smooth real function on a closed connected surface equipped with any smooth positive area density. If the pushforward has bounded density then every critical point of $F$ has definite nonsingular Hessian.

Indeed, at a critical point choose smooth coordinates with the point at the origin and write $F(u)=F(0)+Q(u)+o(|u|^2)$, where $Q$ is its quadratic part. If $Q$ is indefinite or singular, the set $\{|Q|<1/2\}$ has infinite Euclidean area. This follows by an invertible linear change of coordinates: in the indefinite case the model is $|u_1u_2|<c$, and in ranks one and zero the model is respectively a strip or the whole plane. Thus there are bounded measurable subsets $E$ of this set of arbitrarily large area. For any one such $E$, uniformly on $E$ as $\delta\downarrow0$,

$$\frac{F(\sqrt{\delta}\,u)-F(0)}{\delta}\longrightarrow Q(u).$$

For small enough $\delta$, the set $\sqrt{\delta}\,E$ lies in the band $|F-F(0)|\le\delta$. Its area for the given density is at least $c_0\delta\,|E|$ for one $c_0>0$ independent of $E$. A pushforward density bounded by $C$ assigns the band mass at most $2C\delta$. Choosing $|E|>2C/c_0$ is a contradiction.

Consequently $F$ is a Morse function having minima and maxima only. Morse's Euler characteristic formula gives $\chi=\#\min F+\#\max F\ge2$. The classification of closed connected surfaces now forces $S^2$, including when orientability was not assumed. Apply this to Gaussian curvature. The boundaryless assumption is used in this topological conclusion.

## Higher-dimensional examples

Equip $S^2\times\mathbb T^{\,n-2}$ with the product of the analytic sphere metric above and an analytic flat torus metric. Product volume projects after normalization to normalized sphere area. Scalar curvature of the product is the sum of those of the factors, hence equals twice the Gaussian curvature of the sphere. Its law is uniform on $[2a,2b]$.
