# Which Gaussian split maximizes Wasserstein separation?

Let $\gamma$ be the standard Gaussian law on $\mathbb R^n$, $n\ge1$. Among Borel sets $A$ of Gaussian mass $1/2$, the maximizers of $W_2(2\gamma|_A,2\gamma|_{A^c})$ are exactly the half-spaces through the origin, up to null sets. More generally, if $\mu,\nu$ are probability laws with $\mu+\nu=2\gamma$, the maximizers are precisely the same pairs of complementary half-space restrictions. This answers both questions in the [original MathOverflow post](https://mathoverflow.net/questions/288563).

Write $\Phi$ for the standard normal distribution function, and put

$$
R(u)=\Phi^{-1}\!\left(\frac{1+u}{2}\right)-\Phi^{-1}\!\left(\frac{u}{2}\right), \qquad 0<u<1.
$$

The maximum **squared** distance is $\int_0^1 R(u)^2\,du$ (approximately $2.65022$). The maximum distance is approximately $1.62795$ in every dimension.

## Gaussian separation of two sets

Fix $u\in(0,1)$, $a=(1-u)/2$, $b=u/2$ and $R=R(u)>0$. If $\gamma(E)\ge a$ and $\gamma(F)\ge b$ for Borel sets $E,F$, their Euclidean set distance is at most $R$. Otherwise choose $R<r<\operatorname{dist}(E,F)$. The open $r$-neighborhood $E_r$ would miss $F$, whereas Gaussian isoperimetry gives

$$
\gamma(E_r)\ \ge\ \Phi\bigl(\Phi^{-1}(a)+r\bigr)\
>\ \Phi\bigl(\Phi^{-1}(a)+R\bigr)=1-b.
$$

If their distance equals $R$, then $F$ misses $E_R$. Every inequality in

$$
1-b\ \ge\ \gamma(E_R)\
\ge\ \Phi\bigl(\Phi^{-1}(\gamma(E))+R\bigr)\
\ge\ \Phi\bigl(\Phi^{-1}(a)+R\bigr)=1-b
$$

is an equality. Hence $\gamma(E)=a$, $\gamma(F)=b$, and the enlargement inequality is sharp at a positive radius. Replacing $E$ by its closure preserves $E_R$ and the same inequalities force $\gamma(\overline E)=a$. The equality case for closed sets now gives that $\overline E$ is a half-space, so $E$ agrees with it almost everywhere. [Gaussian isoperimetric inequality and its equality case, Chapter 3, Theorem 1](https://math.iisc.ac.in/~manju/GP20/GP20.pdf#page=42)

## Bounding the transport and attaining the bound

Both marginals are dominated by $2\gamma$. Let $f,g$ be integrable dual potentials satisfying $f(x)+g(y)\le |x-y|^2$. Let $s(u)$ be the usual generalized inverse of the distribution function of $f$ under $\mu$ and let $t(u)$ be the corresponding quantile of $g$ under $\nu$. For each $0<u<1$ put

$$
E_u=\{f\ge s(u)\},\qquad F_u=\{g\ge t(1-u)\}.
$$

The weak level inequalities give $\mu(E_u)\ge1-u$ and $\nu(F_u)\ge u$, including when either distribution has atoms. Thus $\gamma(E_u)\ge a$ and $\gamma(F_u)\ge b$. If the potentials are represented on full marginal measure sets, take the indicated level sets within those Borel sets. Dual feasibility and the separation bound give

$$
s(u)+t(1-u)\le \operatorname{dist}(E_u,F_u)^2\le R(u)^2.
$$

Integration in $u$ bounds $\int f\,d\mu+\int g\,d\nu$ by $\int_0^1R^2$. Kantorovich duality gives the same upper bound for $W_2^2$. An integrable maximizing pair of potentials exists because both marginals have finite second moments and $|x-y|^2\le 2|x|^2+2|y|^2$. [Villani, *Optimal Transport: Old and New*, Theorem 5.10(i), (iii)](https://elenaher.dinauz.org/B07D.StFlour.pdf#page=76)

For half-spaces cut at $x_1=0$, the first-coordinate conditional laws have quantiles $\Phi^{-1}(u/2)$ and $\Phi^{-1}((1+u)/2)$. Their increasing quantile coupling attains the stated one-dimensional integral, which is finite because each conditional coordinate has second moment one. Couple the other coordinates identically and independently. Conversely every coupling projects to a first-coordinate coupling, whose squared cost lower-bounds the full cost. Thus the bound is sharp. [Panaretos and Zemel, *Statistical Aspects of Wasserstein Distances*, §1.2.3](https://gwern.net/doc/statistics/probability/2019-panaretos.pdf#page=6)

## All equality cases

Suppose the transport bound is sharp and take an attaining pair of dual potentials. The pointwise nonnegative deficit $R(u)^2-s(u)-t(1-u)$ integrates to zero. For almost every $u$, the set distance above therefore equals $R(u)$. For these $u$, $E_u$ agrees with a half-space of Gaussian mass $(1-u)/2$, and $\mu(E_u)=1-u$ by domination.

Choose a decreasing sequence of such $u$ tending to zero. The sets $E_u$ increase along this sequence because $s$ is nondecreasing. Their closures are nested half-spaces. Nested proper half-spaces have the same normal direction, so their union agrees up to a boundary with a half-space $H$ of Gaussian mass $1/2$. Since $\mu(E_u)\to1$, $\mu(H)=1$. Domination by $2\gamma$ and $2\gamma(H)=1$ imply $\mu=2\gamma|_H$. Finally $\mu+\nu=2\gamma$ gives $\nu=2\gamma|_{H^c}$.

The [Lean certificate](GaussianSplit.lean) proves the opposite-quantile inequality from an enlargement bound in a general metric space and proves the measure-domination step. The Gaussian enlargement theorem, transport duality, sharpness and equality classification are used or proved in the mathematical argument above.
