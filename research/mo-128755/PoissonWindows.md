# Minimum Hamming distance to overlapping windows

Take an independent uniform binary word $A$ of length $n$ and an iid uniform binary text. Let $X$ be the minimum Hamming distance from $A$ to the first $k$ consecutive length-$n$ windows. Both $n$ and $k$ are positive. For $0\le r<n$ write

$$p_r=2^{-n}\sum_{h=0}^r\binom nh,\qquad \lambda_r=kp_r.$$

The following finite formula for approximating the expectation has an absolute error that tends to zero when $k/n^3\to\infty$:

$$\left|\mathbb EX-\sum_{r=0}^{n-1}e^{-\lambda_r}\right|
  \le \sum_{r=0}^{n-1}
  \min\left\{(4n-3)p_r(1-e^{-\lambda_r}),\
            \lambda_r^{-1},\ e^{-\lambda_r/n}\right\}
  \le 2n\sqrt{n/k}.$$

In the exponential regime this gives the full bounded lattice correction to the mean and the distribution throughout its transition. The MathOverflow question asks for the expectation, and Anthony Quas suggested a binomial threshold there. Lee Young Jik's project discussion proves pairwise independence and bounds the mean to additive $O(1)$ in the exponential regime. We use that independence in a Poisson approximation. [Original question](https://mathoverflow.net/questions/128755) · [Earlier project bounds](https://github.com/lefttosolve2/open-math-agents/issues/227145)

## A bound for each threshold

Let $I_i$ be the indicator of distance at most $r$ at start $i$, and put $W=\sum I_i$. Each indicator has mean $p=p_r$. Distinct indicators are pairwise independent, including overlapping starts. One proof draws the bipartite graph of the comparison bits for two starts $i<j$. Its vertices are the independent pattern and text bits. Each start gives a matching and the union has maximum degree two. An alternating walk traversing a pair of edges changes the pattern index by the fixed nonzero offset $j-i$ in one direction, so the union is a forest. The edge XORs of independent uniform vertex labels on a forest are independent uniform bits: specifying them leaves one free label per component. This gives independent Hamming distances at the two starts.

Use the neighborhood $N_i=\{j:|j-i|<n\}$. Conditional on $A$ and all text bits outside window $i$, its $n$ text bits are fresh, and its conditional success probability is exactly $p$. All the indicators outside $N_i$ are measurable under this conditioning. Thus $b_3=0$ in Theorem 1 of Arratia, Goldstein and Gordon. Pairwise independence gives $b_1\le k(2n-1)p^2$ and $b_2\le k(2n-2)p^2$. The theorem's void-probability bound, with $\lambda=kp$, now gives

$$|\Pr(X>r)-e^{-\lambda}|\le (4n-3)p(1-e^{-\lambda}).$$

This argument averages over both the random pattern and the text. [Arratia, Goldstein and Gordon, Theorem 1](https://dornsife.usc.edu/larry-goldstein/wp-content/uploads/sites/221/2023/06/AGG-1.pdf#page=3)

There are two further useful bounds. Pairwise independence gives $\mathrm{Var}(W)=\lambda(1-p)$, so Chebyshev bounds $\Pr(W=0)$ by $1/\lambda$, which also bounds $e^{-\lambda}$. Further, $\lceil k/n\rceil$ of the windows can be chosen disjoint. Given the pattern, their indicators are independent and all have probability $p$. Consequently both void probabilities are at most $e^{-\lambda/n}$. Taking minima and summing the tail probabilities proves the displayed finite estimate, since $\min(4np,1/(kp))\le2\sqrt{n/k}$.

## The lattice correction

Fix $0<\alpha<1$ and let $\log_2 k=\alpha n+O(1)$. Write $D\in(0,1/2)$ for the unique solution of $H_2(D)=1-\alpha$, where $H_2$ is the binary entropy. Put

$$b=\frac{1-D}{D},\quad C=\frac{1-D}{(1-2D)\sqrt{2\pi D(1-D)}},\quad
a_n=nD+\frac{\tfrac12\log n-\log C-\log(k/2^{\alpha n})}{\log b}.$$

Here unmarked logarithms are natural. Write $\phi_n=a_n-\lfloor a_n\rfloor$. For each fixed integer $j$,

$$\Pr(X>\lfloor a_n\rfloor+j)=\exp(-b^{j-\phi_n})+o(1).$$

Moreover,

$$\mathbb EX=\lfloor a_n\rfloor+
 \sum_{j=0}^\infty e^{-b^{j-\phi_n}}-
 \sum_{j=1}^\infty(1-e^{-b^{-j-\phi_n}})+o(1).$$

To see this, Stirling's formula and a Taylor expansion of the entropy give
$2^{-n}\binom nr=(1+o(1))2^{-\alpha n}b^{r-nD}/\sqrt{2\pi nD(1-D)}$
uniformly for $|r-nD|\le K\log n$ for each fixed $K$. Dividing the binomial tail by its last term gives a sum whose successive ratios tend to $1/b$ and are uniformly bounded by some $q<1$. The sum therefore tends uniformly to $b/(b-1)$. Substitution gives $\lambda_{\lfloor a_n\rfloor+j}=b^{j-\phi_n}(1+o(1))$. The finite estimate proves the asserted probability.

For the expectation first replace its exact tail sum by the sum of exponentials, with total error $o(1)$. Fix $D<D'<1/2$. For every $r\le D'n$,
$p_{r-1}/p_r\le r/(n-r+1)\le q<1$, by pairing the terms $\binom{n}{h-1}$ with $\binom{n}{h}$. At $m=\lfloor a_n\rfloor$, $\lambda_m$ stays bounded above and away from zero. The terms $1-e^{-\lambda_{m-j}}$ are bounded by a constant times $q^j$. The terms $e^{-\lambda_{m+j}}$ up to $D'n$ are bounded by $\exp(-c q^{-j})$ for some $c>0$. Beyond $D'n$ their total is at most $n\exp(-\exp(c'n))$ for some $c'>0$. These summable tails justify taking the lattice limits even when $\phi_n$ has no limit.

## Exact finite calculation

For small $n$ an exact calculation is also possible by counting paths on the binary words of length $n-1$. Given $A$ and threshold $r$, initialize each suffix state with count one. Append a bit, discard the transition if its length-$n$ word has distance at most $r$ from $A$, and add surviving counts to the destination suffix. After $k$ rounds the sum counts the texts with $X>r$ for this pattern. Sum over patterns and divide by $2^{2n+k-1}$. The finite expectation is the sum of these probabilities over $0\le r<n$. Complementing both pattern and text halves the pattern enumeration. The accompanying implementation cross-checks this calculation against direct enumeration.
