# A singly exponential bit bound for packing unit disks in a square

Let $f(n)$ be the minimum side length of a square containing $n\ge1$ closed disks of radius one with disjoint interiors. There is a nonzero integer polynomial and a rational interval strictly isolating $f(n)$ whose **total dense binary size is at most $2^{30n}$**. The exponent is a convenient upper bound. This improves the $n^{O(n)}$ representation in the question. The estimate concerns the size of one correct representation. [Original question](https://mathoverflow.net/questions/200744)

## A polynomial for the extremum

Use variables $L,x_1,y_1,\ldots,x_n,y_n$. Impose $0\le L\le 2n$, the four wall inequalities $1\le x_i,y_i\le L-1$, and, for $i<j$,

$$
(x_i-x_j)^2+(y_i-y_j)^2-4\ \ge 0.
$$

These are exactly the geometric conditions after aligning the square with the axes. Centers $(2i-1,1)$ for $1\le i\le n$ give a feasible row at $L=2n$. Hence the cap retains the original optimum. The feasible set is closed and bounded, so the coordinate $L$ attains its minimum. The connected component containing any minimizer is compact and has the same minimum. Write

$$
k=2n+1,\qquad m=\binom n2+4n+2,\qquad H=\max(4,2n).
$$

These are respectively the number of real variables, number of inequalities, and a bound on the absolute integer coefficients. All constraints have degree at most two and the objective has degree one.

Jeronimo, Perrucci and Tsigaridas construct a **nonzero integer polynomial vanishing at a component minimum**. For an even degree bound $d$ and $\widetilde H=\max\{H,2k+2m\}$, their Proposition 10 and the proof of Theorem 1 (arXiv numbering) supply one active subset of size $s\le k$ and a polynomial $P$ satisfying

$$
D:=\deg P\le\binom{k}{s}d^s(d-1)^{k-s},\qquad
\|P\|_\infty\le
\big(2^{\,4-k/2}\widetilde H\,d^k\big)^{k2^k d^k}.
$$

Here $\|P\|_\infty$ denotes the largest absolute coefficient. The coefficient estimate is in the proof: Proposition 10 bounds the coefficients by $M_{S,\sigma}$, the proof of Theorem 1 exhibits a vanishing $Q_{S,\sigma}$, and the final estimates bound that same $M_{S,\sigma}$. This matters because a lower bound on the absolute value of a nonzero minimum, standing alone, does not bound its coefficient height. The number of active subsets affects a search over possible outputs. One subset suffices for the size of a representation. [Proposition 10](https://arxiv.org/pdf/1112.0544#page=8) · [Proof and simplification of the coefficient bound](https://arxiv.org/pdf/1112.0544#page=10) · [Published article](https://doi.org/10.1137/110857751)

In the packing system, $\widetilde H=n^2+11n+6$ and $d=2$. With $h=\|P\|_\infty$ this yields

$$
D\le3^k\le2^{5n},\qquad
\log_2 h\le k4^k\left(4+\frac{k}{2}+\log_2(n^2+11n+6)\right)\le 2^{14n}.
$$

The degree inequality follows from summing $\binom{k}{s}2^s$ over $s$. For the height bound, $k\le3n$ and $n^2+11n+6\le18n^2$. The right side before simplification is at most $39n^2\,2^{6n}$, and $39n^2\le2^{8n}$ for $n\ge1$.

## Isolating the correct root

A direct resultant estimate supplies the endpoint sizes, even when $P$ has repeated roots. Set

$$
R(X)=\operatorname{Res}_Y(P(Y),P(Y+X)),\qquad
B=(2D)!\big[(D+1)h\,2^D\big]^{2D}.
$$

The two factors have a common root exactly when $X$ is a difference of two roots of $P$. There are finitely many such differences, so $R$ is a nonzero integer polynomial. Each entry of its $2D$ by $2D$ Sylvester matrix has coefficient $\ell^1$ norm at most $(D+1)h\,2^D$, by binomial expansion. Submultiplicativity of that norm and the determinant expansion bound every coefficient of $R$ by $B$. Divide out its largest power of $X$. The remaining polynomial has a nonzero integer constant coefficient, and any nonzero root $\delta$ satisfies $|\delta|\ge (1+B)^{-1}$: for smaller modulus all nonconstant terms together have absolute value at most $B|\delta|/(1-|\delta|)<1$. This separates distinct roots of the original $P$.

Now $\log_2 B\le 2D[\log_2(2D)+\log_2(D+1)+\log_2 h+D]\le2^{22n}$ by the preceding bounds. Take $e=\lceil\log_2(4(B+1))\rceil\le2^{23n}$ and $K=\lfloor 2^e f(n)\rfloor$. The interval

$$
\left(\frac{K-1}{2^e},\ \frac{K+1}{2^e}\right)
$$

strictly contains the desired root, including when $2^ef(n)$ is an integer. Its width is smaller than the separation bound, so it contains no other distinct root. Since $0\le f(n)\le2n$, each signed endpoint numerator uses at most $e+n+4$ bits, and each denominator uses at most $e+1$ bits. Reducing the fractions can only shorten them.

If a sign-changing bracket is desired, take the primitive irreducible factor $p$ of $P$ containing $f(n)$. Gauss's lemma bounds its leading coefficient by $h$, and every root has modulus at most $1+h$ by Cauchy's bound for $P$. The elementary symmetric coefficient formulas give $\|p\|_\infty\le h[2(1+h)]^D$, hence $\log_2\|p\|_\infty\le2^{21n}$. Its real root is simple in characteristic zero, so its values at the endpoints have opposite signs. The dense coefficient vector costs at most $(D+1)(2+2^{21n})$ bits, counting one sign bit per coefficient. Adding both endpoints still gives less than $2^{30n}$ bits for every $n\ge1$. Self-delimiting binary fields, if needed, change the singly exponential bound only by a constant factor.

The accompanying Lean lemmas verify the row construction, the lower bound of two on every feasible side, and the strict rational isolation step given the numerical separation bound. The extremal polynomial and its coefficient estimate use the cited real-algebraic-geometry theorem. [Lean certificates](PackingCertificate.lean)
