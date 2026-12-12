# Compact perturbations and simultaneous unitarization

Yemon Choi asks whether a uniformly bounded group of invertible operators on complex ℓ² is similar to a unitary group whenever each element differs from the identity by a compact operator. The following criterion gives an affirmative answer under a condition on the singular values of the multiplicative defects. It also gives an obstruction to choosing a compact perturbation of the identity as the similarity. The general existence of a bounded similarity remains open. [Original question](https://mathoverflow.net/questions/455066)

Let $H$ be a complex Hilbert space, $G\leq GL(H)$, and $M=\sup_{g\in G}\|g\|<\infty$. Write $D_g=g^*g-I$, and assume every $D_g$ is compact. This holds under Choi's hypothesis, since $g=I+C$ gives $D_g=C+C^*+C^*C$. For a compact operator $T$, use the convention

$$
s_j(T)=\inf_{\operatorname{rank}F<j}\|T-F\|,\qquad j\ge1.
$$

## A criterion for a compact unitarizer

The following conditions are equivalent.

1. Some positive invertible $S\in I+K(H)$ makes $SGS^{-1}$ unitary.
2. The defects admit uniform finite-rank approximation in the sense that $\lim_{j\to\infty}\sup_{g\in G}s_j(D_g)=0$.
3. The set $\{D_g:g\in G\}$ is relatively weakly compact in the Banach space $K(H)$.

When these conditions hold, one can take $\|S\|,\|S^{-1}\|\le M$.

The equivalence of 2 and 3 uses the group action. To see the distinction, take projections $P_j$ onto pairwise orthogonal subspaces of dimensions $j$. They converge strongly to zero. Testing against finite-rank operators and then using trace-norm density gives weak convergence to zero in $K(H)$. Thus $\{0,P_1,P_2,\ldots\}$ is weakly compact, while $\sup_j s_r(P_j)=1$ for every $r$. For defect orbits, the implication from 3 to 2 below runs through the invariant positive metric in 1.

**From 1 to 2.** Put $A=S^2=I+C$. Invariance $g^*Ag=A$ gives $D_g=C-g^*Cg$. For every rank-$r$ approximation $F$ of $C$, the operator $F-g^*Fg$ has rank at most $2r$ and approximates $D_g$ within $(1+M^2)\|C-F\|$. The same $r$ works for every $g$.

**From 2 to 3.** Take any point $T$ in the weak operator closure of the defects inside $B(H)$. They have norms at most $M^2+1$. Given $\varepsilon>0$, choose a net of defects converging to $T$ and approximate each within $\varepsilon$ by an operator of rank at most $r(\varepsilon)$. The approximants are uniformly bounded, hence have a subnet converging in the weak operator topology. Its limit $F$ has rank at most $r(\varepsilon)$, since every minor of order $r(\varepsilon)+1$ of its matrix coefficients vanishes. The operator-norm ball of radius $\varepsilon$ is weak-operator closed, so $\|T-F\|\le\varepsilon$. Thus $T$ is compact. On bounded parts of $K(H)$, the weak operator topology agrees with the Banach-space weak topology because $K(H)^*$ is the trace class and finite-rank trace functionals are trace-norm dense. The bounded weak operator closure above is compact and contained in $K(H)$, proving 3.

**From 3 to 1.** In the real Banach space $K(H)_{\mathrm{sa}}$, let $C_0$ be the weakly closed convex hull of the defect orbit. It is weakly compact by the closed-convex-hull theorem. The affine maps

$$
\alpha_g(X)=g^*Xg+D_g
$$

permute $C_0$, since $\alpha_g(D_h)=D_{hg}$. Equip this space with the equivalent norm $\lVert X\rVert_G=\sup_{h\in G}\lVert h^*Xh\rVert$. The identity element and uniform boundedness give $\lVert X\rVert\le\lVert X\rVert_G\le M^2\lVert X\rVert$. Each $\alpha_g$ acts isometrically for this norm. Ryll-Nardzewski's fixed point theorem gives a common fixed point $C\in C_0$. Since each $g^*g$ belongs to the weakly closed order interval $[M^{-2}I,M^2I]$, so does $A=I+C$. The fixed point equation gives $g^*Ag=A$. The positive square root $S=A^{1/2}$ conjugates every $g$ to a unitary and has the claimed bounds. Finally $S-I=C(S+I)^{-1}$ is compact. [Fixed point theorem](https://people.math.harvard.edu/~lurie/261ynotes/lecture26.pdf)

The argument also controls the singular values of the invariant metric. For every $r\ge1$ it gives

$$
\sum_{j=1}^r s_j(A-I)\ \le\ \sup_{g\in G}\sum_{j=1}^r s_j(D_g).
$$

Indeed, the sum on the left is the Ky Fan $r$-norm. This norm is convex and weakly lower semicontinuous on $K(H)$, so the bound on the orbit passes to its weakly closed convex hull. Conversely, for any invariant $A=I+C$ with $C$ compact, the first implication gives $\sup_g s_{2r+1}(D_g)\le(1+M^2)s_{r+1}(C)$.

The Hilbert–Schmidt sufficient condition cited in Choi's question is due to Miglioli and Schlicht. Miglioli later proved that for $1<p<\infty$ a uniform Schatten-$p$ bound on the defects gives a unitarizer in $I+S_p$. The criterion above uses uniform singular-value decay at an arbitrary rate. The cyclic examples below distinguish its hypothesis from a uniform bound in any fixed Schatten class. [Miglioli and Schlicht](https://arxiv.org/abs/1506.06523), [Miglioli, Theorem 3.4](https://arxiv.org/pdf/2002.08922#page=7)

## A local condition and finite-rank perturbations

Suppose that, for every finitely generated subgroup $L\le G$, the defects ${D_h:h\in L}$ satisfy condition 2, with a rate that may depend on $L$. Then $G$ has a positive bounded unitarizer with $\|S\|,\|S^{-1}\|\le M$.

Indeed, each $L$ fixes a positive metric $A_L$ in $[M^{-2}I,M^2I]$ by the criterion. This interval is weak-operator compact. Each constraint $g^*Ag=A$ is weak-operator closed. Any finite list of constraints holds at the metric of the subgroup generated by that list. Compactness gives a simultaneous invariant metric for all of $G$.

This applies when **each $g-I$ has finite rank**, even if the ranks are unbounded on $G$. For finitely many generators $g_1,\ldots,g_m$, put $W=\sum_i\mathrm{ran}(g_i-I)$. The automorphisms acting identically modulo $W$ form a subgroup. For multiplication, split $uvx-x$ as $(u-I)vx+(v-I)x$. For inversion use $(u^{-1}-I)x=-(u-I)u^{-1}x$. Hence every word $h$ in the generators and their inverses satisfies $\mathrm{ran}(h-I)\subseteq W$. From $D_h=(h^*-I)+h^*(h-I)$ we obtain $\operatorname{rank}D_h\le2\dim W$. The algebraic assertion about all words is also verified in Lean 4 in `FiniteRankOrbit.lean`.

## A cyclic example with trace-class perturbations

Ordinary unitarizability and the compact unitarizer in condition 1 already diverge for a cyclic thin group. On $H=\bigoplus_{j\ge1}(\mathbb C^2)^{\oplus j}$, set

$$
B=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
U_j=\operatorname{diag}(1,e^{i\pi/2^j}),\qquad
T=\bigoplus_{j\ge1}(B^{-1}U_jB)^{\oplus j}.
$$

The direct sum of the copies of $B$ simultaneously unitarizes every integer power of $T$, so the group is uniformly bounded. For each fixed $m\in\mathbb Z$, $T^m-I$ is trace class, because $\lvert e^{im\pi/2^j}-1\rvert\le |m|\pi/2^j$ and $\sum_j j2^{-j}<\infty$. However, on the $j$-th summand the power $T^{2^j}$ consists of $j$ copies of the nonunitary reflection

$$
R=B^{-1}\operatorname{diag}(1,-1)B
=\begin{pmatrix}1&2\\0&-1\end{pmatrix}.
$$

Consequently $s_j(D_{T^{2^j}})\ge\lVert R^*R-I\rVert>0$ for every $j$. The criterion rules out a positive unitarizer in $I+K(H)$. More generally any invertible unitarizer in $I+K(H)$ would yield a positive one there by taking its absolute value. Thus even a cyclic example having trace-class perturbations element by element prevents one from deducing compact unitarizability from membership in an operator ideal alone.

For an example in the scope of condition 2 beyond all uniform Schatten bounds, replace the off-diagonal entry of $B$ in block $j$ by $b_j=1/\log(j+1)$. Now the direct sum of these changes of basis differs from the identity by a compact operator, so condition 1 and hence condition 2 hold. Each individual power is still a trace-class perturbation of the identity. But at $m=2^j$ the repeated block of $D_{T^m}$ is

$$
\begin{pmatrix}0&2b_j\\2b_j&4b_j^2\end{pmatrix}.
$$

Its operator norm is at least $2b_j$. The $j$ copies give $\|D_{T^{2^j}}\|_p\ge 2j^{1/p}/\log(j+1)$ for every finite $p>0$. Thus the group satisfies the compact criterion while the defects are unbounded in every Schatten class.
