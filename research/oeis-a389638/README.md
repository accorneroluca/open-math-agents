# A two-term counting formula for OEIS A389638

Let $A(X)$ count the positive integers $k\le X$ for which $2k$ is a sum of four prime squares, allowing repeated primes. Then, with the natural logarithm,

$$
A(X)=\frac{3X}{20}+\left(\frac{5\pi}{2}+o(1)\right)\frac{X}{(\log X)^2}.
$$

In particular, the sequence has natural density $3/20$. The second term comes from three disjoint families in other residue classes. [OEIS A389638](https://oeis.org/A389638)

## The nine dense residue classes

Let $D$ consist of $k\equiv2\pmod{12}$ and of $k\equiv6\pmod{12}$ with $k\not\equiv2\pmod5$. This gives the residues $2,6,14,18,26,30,38,50,54$ modulo $60$. For $k\in D$, $k\ge25$, choose a fixed prime $b$ as follows.

| Condition | $b$ |
|---|---:|
| $k\equiv6\pmod{12}$ and $k\not\equiv2\pmod5$ | 3 |
| $k\equiv2\pmod{12}$ and $5\nmid k$ | 5 |
| $k\equiv2\pmod{12}$ and $5\mid k$ | 7 |

In each case $m=2k-b^2$ is positive, $m\equiv3\pmod{24}$ and $5\nmid m$. Harman and Kumchev prove that the number of such $m\le 2X$ failing to be sums of three prime squares is $O_\varepsilon(X^{6/7+\varepsilon})$. Each fixed $b$ yields an injective map from $k$ to $m$. Thus $D$ contributes $3X/20+O_\varepsilon(X^{6/7+\varepsilon})$, an error of order $o(X/\log^2 X)$ on choosing $0<\varepsilon<1/7$. [Harman and Kumchev, *On sums of squares of primes*, Theorem 1](https://tigerweb.towson.edu/akumchev/a19.pdf#page=2)

## Representations outside those classes

Every prime greater than $5$ has square $1$ modulo $24$ and square $\pm1$ modulo $5$. If there is at most one summand from $\{2^2,3^2,5^2\}$, parity rules out a sole $2^2$. With no small prime, or with a sole $5^2$, we get $k\equiv2\pmod{12}$. With a sole $3^2$, we get $k\equiv6\pmod{12}$, and the sum of the three other squares is nonzero modulo $5$, so $k\not\equiv2\pmod5$. Thus every representation outside $D$ uses at least two small primes.

At least three small primes give only $O(\sqrt X)$ values of $k$. With exactly two small primes, write $2k=s+p^2+q^2$ with $p,q>5$ prime. Parity excludes the mixed pairs $(2,3),(2,5)$, and $(5,5)$ lands in $D$. The remaining possibilities outside $D$ are exactly the following.

| Small primes | $s$ | $k\bmod12$ | Condition on $p,q$ |
|---|---:|---:|---|
| $2,2$ | 8 | 5 | All |
| $3,3$ | 18 | 10 | All |
| $3,5$ | 34 | 6 | $5\mid p^2+q^2$ |

## Counting distinct values in the three families

Let $B(Y)$ count distinct integers $m=p^2+q^2\le Y$ with primes $p,q>5$, and let $B_0(Y)$ count those divisible by $5$. The unrestricted two-prime-square theorem gives $B(Y)\sim(\pi/2)Y/\log^2Y$. Excluding primes at most $5$ changes the count by $O(\sqrt Y)$. The scarcity of collisions also follows directly from Sabuncu's unconditional bound $S_2\ll Y(\log\log Y)^2/\log^3Y$ for distinct pairs of representations. [Sabuncu, *Missing digits and sums of two prime squares*, §1, formula before Theorem 1.4](https://arxiv.org/html/2601.20897v1#S1) · [Sabuncu, *On the moments of the number of representations as sums of two prime squares*, Theorem 1.2](https://arxiv.org/pdf/2307.11547#page=4)

For comparison, count unordered pairs with multiplicity. By the prime number theorem in arithmetic progressions, each reduced class modulo $5$ has asymptotically one quarter of the primes in any fixed interval $(a\sqrt Y,b\sqrt Y]$, for $0\le a<b\le1$. Approximating the quarter unit disk by rectangles, its area $\pi/4$ gives $(\pi/4)(2\sqrt Y/\log Y)^2$ ordered pairs asymptotically. Dividing by two gives the same main term as $B(Y)$, since the diagonal contributes $O(\sqrt Y)$. Exactly eight of the sixteen ordered pairs of reduced classes satisfy $p^2+q^2\equiv0\pmod5$, so the restricted unordered count has half this main term. Its excess over $B_0(Y)$ is bounded by the unrestricted excess over $B(Y)$, which is $o(Y/\log^2Y)$. Therefore $B_0(Y)\sim(\pi/4)Y/\log^2Y$.

The three rows are disjoint modulo $12$. They contribute $B(2X-8)+B(2X-18)+B_0(2X-34)$, up to $O(\sqrt X)$ for values with at least three small primes. Substitution gives the second-term coefficient $\pi+\pi+\pi/2=5\pi/2$.

The accompanying Lean proof verifies the nine residue classes, the choice of a fixed prime, the necessity of two small primes outside $D$, and the exact three-family classification with two small primes. The analytic estimates enter through the cited results and the argument above. [Lean congruence proofs](PrimeSquareResidues.lean)
