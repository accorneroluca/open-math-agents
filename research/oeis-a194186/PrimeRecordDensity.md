# First crossings of the dyadic prime count

Vladimir Shevelev conjectured that the nonzero terms of OEIS A194186 and A194659 have density \(2/(e^2+1)\). He also observed that the sets of indices agree after a shift by one. We prove that, under a uniform Hardy–Littlewood conjecture for affine prime tuples of slopes 1 and 2, both densities are \(1/4\). The arithmetic hypothesis remains open. The proof passes from local prime statistics to the frequency of a drop after the *first* visit to a level. We also obtain an unconditional consequence for arbitrarily long runs of large terms in A194186. [A194186](https://oeis.org/A194186) · [A194659](https://oeis.org/A194659)

Peter Hegarty proposed the two-to-one biased walk and independent Poisson processes for primes and twice-primes in 2012, and used them to study lengths of Ramanujan runs. Here a uniform affine prime-tuples hypothesis implies that local law, and a first-visit argument gives the density for these two OEIS sequences. Sunay Venkat's Theorem 5.1 supplies the qualitative prime-cluster and prime-gap construction for the unconditional application below. [Hegarty, sections 1–3](https://arxiv.org/abs/1201.3847) · [Venkat, Theorem 5.1](https://hexagonmath.org/pdf/2611.00598v1#page=5)

## Crossing identities

Write \(F(x)=\pi(x)-\pi(x/2)\) at integer \(x\ge0\). Starting at zero, \(F\) jumps up by one at every prime and down by one at every twice-prime. These sets are disjoint, including at the first prime \(2\). The prime number theorem gives \(F(x)\to\infty\). For \(n\ge1\), let

* \(L_n\) be the first integer with \(F(x)=n\), and \(R_n\) the first integer after which \(F(x)\ge n\) holds everywhere, including at that integer.
* \(S_n\) be the least prime such that \(F(q)\ge n\) at every prime \(q\ge S_n\), and \(G_n\) the largest prime \(p\) such that \((q/2,q)\) contains fewer than \(n\) primes for every prime \(q\le p\).

Thus \(A194186(n)=S_n-L_n\) and \(A194659(n)=R_n-G_n\). Both \(L_n\) and \(R_n\) are primes that enter level \(n\) from \(n-1\). At \(R_n\) the count equals \(n\). At every later prime \(q\), \(F(q)=F(q-1)+1\ge n+1\). Hence \(S_{n+1}\) is the prime immediately after \(R_n\). At a prime \(q\) the open interval contains \(F(q)-1\) primes, so the first violation of the condition defining \(G_n\) occurs at \(L_{n+1}\). Thus \(G_n\) is the prime immediately before \(L_{n+1}\). These relations appear in Shevelev's comments and in Antti Karttunen's OEIS implementation. [Definition of \(S_n\)](https://oeis.org/A193507) · [Definition of \(L_n\)](https://oeis.org/A080359) · [Definition of \(G_n\)](https://oeis.org/A194658) · [A194659](https://oeis.org/A194659)

Since \(F(L_{n+1}-1)=n\) and the count cannot increase between \(G_n\) and \(L_{n+1}-1\), first passage to level \(n+1\) implies \(F=n\) throughout that interval. Immediately before \(G_n\) the count is \(n-1\). It follows that
\[
 A194186(n+1)>0 \quad\Longleftrightarrow\quad A194659(n)>0
 \quad\Longleftrightarrow\quad
 \min_{x\ge L_{n+1}} F(x)\le n-1.                                    \tag{1}
\]
For the first equivalence use the strict monotonicity of prime succession on primes. For the second, \(R_n=G_n\) precisely when the count stays at least \(n\) from \(G_n\) onwards. Thus the relevant drawdown from a record is two.

An unconditional consequence uses witnesses \(u<v\) with \(F(v)<n<F(u)\). Then \(L_{n+1}\le u\) and \(S_{n+1}>R_n>v\), so \(A194186(n+1)>v-u\). In the companion result for A194659, Maynard's theorem and a congruence construction give a common pair \(u,v\) for each block of \(l\) consecutive levels, with \(v-u>B\). Its multiplicity estimate counts the starting levels themselves. Consequently, for every fixed positive \(B,l\) and every \(\epsilon>0\), at least \(\gg_{B,l,\epsilon}N^{13/15-\epsilon}\) indices \(n\le N\) start a run of \(l\) terms of A194186 exceeding \(B\), for all large \(N\). This proves its unboundedness conjecture. The same proof applies to the two sequences because it bounds their terms by the length of the same interval. The related result for Shevelev's Conjecture 40 concerns \(R_n-L_n\). [Companion proof of the quantitative block bound](https://github.com/lefttosolve2/open-math-agents/issues/268862) · [Maynard, Theorem 3.4](https://arxiv.org/pdf/1405.2593#page=3) · [Guth and Maynard, Corollaries 1.3–1.4](https://arxiv.org/pdf/2405.20552#page=3) · [Conjecture 40 and its proof](https://www.trureturing.org/research/shevelev-2012-conjecture-40/)

## From local signs to record levels

**Record theorem.** Let \(e_1,e_2,\ldots\in\{-1,1\}\). Suppose that every finite word occurs, among all starting positions, with its Bernoulli frequency for probabilities \(p>1/2\) of \(+1\) and \(q=1-p>0\) of \(-1\). Write \(T_i=e_1+\cdots+e_i\), \(T_0=0\), and \(t_n=\min\{i:T_i=n\}\). For each fixed \(k\ge1\),
\[
 \lim_{m\to\infty}\frac1m\#\{1\le n\le m:\min_{j\ge t_n}T_j\le n-k\}
       =(q/p)^k.                                                        \tag{2}
\]

Put \(\mu=p-q\). The one-letter frequencies give \(T_i/i\to\mu>0\), so every positive level is reached. The record times \(i=t_n\) have density \(\mu\): their number through time \(N\) is \(\max_{0\le i\le N}T_i\sim\mu N\).

We will also need the times \(i\) with \(T_j>T_i\) at every \(j>i\). These are the last visits to their respective levels. Their number through time \(N\), including time zero if applicable, is exactly \(\min_{j>N}T_j-\min_{j\ge0}T_j\). Indeed, every level from the global minimum up to, but excluding, the future minimum has its last visit by time \(N\). Every level at or above the future minimum has a future visit, by unit steps and positive drift. Since \(T_j/j\to\mu\), the future minimum is \(\mu N+o(N)\). Last visits also have time density \(\mu\).

Approximate the first-record condition by requiring \(T_i>T_j\) only for \(i-b\le j<i\), and the last-visit condition by requiring \(T_j>T_i\) only for \(i<j\le i+b\). Each is a finite-word condition containing the corresponding true event, apart from initial endpoints. In the two-sided independent Bernoulli word, the limiting probability for each condition is \(p(1-q/p)=\mu\). Indeed, the forward or reversed increments must start with an up-step and then never hit \(-1\) relative to the new height. For \(a\ge1\), the probability of ever hitting \(-a\) from zero is \((q/p)^a\), as follows by stopping the martingale \((q/p)^{T_j}\) on hitting \(-a\) or \(b\) and letting \(b\to\infty\).

It follows that any event using a fixed finite window of signs and finitely many first-record or last-visit indicators at fixed offsets has the same frequency on our word as its probability on the two-sided Bernoulli word. To see this, replace each of those indicators by its length-\(b\) approximation. The resulting frequency equals its Bernoulli probability. In either word the limiting upper error is at most the sum, over the finitely many indicators, of their finite-window frequencies minus \(\mu\). This tends to zero when \(b\to\infty\).

At a first record \(i\), a drop has a finite witness whenever it happens. For each fixed \(h\), count witnesses within the next \(h\) steps. To bound the opposite event as well, count records \(i\) for which there is a last visit \(j\in[i,i+h]\) at level \(T_j=T_i\) and no hit of \(T_i-k\) on \([i,j]\). Such a witness guarantees that the level \(T_i-k\) is never reached after \(i\), and every record with no such drop has a witness for some \(h\), because there is a final visit to its level. For fixed \(h\) both witness frequencies equal their Bernoulli probabilities by the previous paragraph. As \(h\to\infty\) the two disjoint probabilities increase to \(\mu(q/p)^k\) and \(\mu(1-(q/p)^k)\): the full past-record event and the future walk are independent in the Bernoulli word. Their sum exhausts the known density \(\mu\) of all records. This bounds the lower and upper densities of actual records followed by a drop by the same number \(\mu(q/p)^k\). Dividing by \(\mu\) and taking \(N=t_m\) proves (2).

For the prime count, the prime number theorem gives proportions \(2/3\) and \(1/3\) among the merged events \(p\) and \(2p\). If their finite words have the corresponding Bernoulli frequencies, (1) and (2) give \(1/4\) for the nonzero-index density of each sequence. This implication uses whole word frequencies. The individual proportions alone do not control drops.

## Sufficient arithmetic hypothesis

Assume the following **uniform affine prime-tuples conjecture**. For fixed \(r,B\), let \(f_i(n)=a_i n+b_i\) be pairwise nonproportional integer forms with \(a_i\in\{1,2\}\), \(|b_i|\le B\log X\). Uniformly over these tuples, the number of integers \(X\le n<2X\) at which all \(r\) values are prime is
\[
 \bigl(\mathfrak S(f_1,\ldots,f_r)+o_{r,B}(1)\bigr)X/(\log X)^r,
 \qquad \mathfrak S=\prod_{\ell\ {\rm prime}}
       \frac{1-\nu_\ell/\ell}{(1-1/\ell)^r},
\]
where \(\nu_\ell\) counts the residues at which at least one form vanishes modulo \(\ell\). A zero local factor gives a zero series. A fixed-shift statement alone does not provide the stipulated uniformity. Gallagher used a uniform prime-tuples hypothesis for the local Poisson law of the primes. We give the mixed-slope, prime-conditioned argument here. [Gallagher (1976)](https://doi.org/10.1112/S0025579300016442)

Choose a prime anchor \(P=2n+1\), \(X\le n<2X\), uniformly among such anchors. Use coordinates \((x-P)/H\) with \(H=\log X\). Excluding the anchored up-step, up-steps at offsets \(j\) correspond to prime values of \(2n+1+j\), and down-steps at offsets \(2s-1\) correspond to prime values of \(n+s\). A bounded interval of coordinate length \(w>0\) supplies \(wH+O(1)\) offsets \(j\) and \(wH/2+O(1)\) offsets \(s\). This explicitly samples the two scales near \(P\) and \(P/2\) at the same \(n\).

Take mixed factorial moments of the two counts in finitely many disjoint bounded intervals, of arbitrary fixed orders. After expansion this adds \(m\) variable forms and the fixed form \(2n+1\). Exclude repeated shifts within each color, including the anchor. Proportional forms across colors require \(1+j=2s\), when the corresponding up-step form is even and composite for all sufficiently large \(X\); these tuples contribute nothing. A finite union of such diagonals occupies \(O(H^{m-1})\) choices. The average singular series over the remaining box, upon division by the total box cardinality, tends to 2.

Indeed, first truncate the Euler product at \(z=(\log H)/4\). Its period in each variable shift is the primorial \(W=\prod_{\ell\le z}\ell\le H^{1/2}\) eventually by the prime number theorem. Every residue occurs with relative error \(O(W/H)\) in each offset interval. The factors are nonnegative, so replacing box averages by residue averages gives relative error \(O_m(W/H)\). At a prime \(\ell\), average first over the variable shifts for a fixed base residue \(n\). They independently avoid their forbidden residue with probability \((1-1/\ell)^m\). The anchor avoids its forbidden residue with probability \(1-1/\ell\) for odd \(\ell\) and with probability 1 at 2. Hence the normalized mean factor is 1 at odd primes and 2 at 2; the Chinese remainder theorem multiplies the means. Removing the diagonals from this truncated average costs \(o(1)\), since the truncated product is at most \(\prod_{2\le d\le z}(1-1/d)^{-(m+1)}\le z^{m+1}\).

For a remaining tuple, let \(\Delta\ne0\) be twice the product of its pairwise determinants. Then \(|\Delta|\ll_m (1+BH)^{O_m(1)}\). At a prime \(\ell>z\) outside the divisors of \(\Delta\) the logarithm of the local factor is \(O_m(1/\ell^2)\). At the other large primes it is \(O_m(1/\ell)\). There are at most \(\log |\Delta|/\log z\) large prime divisors. The logarithm of the tail product is therefore \(O_{m,B}(1/z+\log H/(z\log z))=o(1)\) uniformly. This establishes the asserted singular-series mean, including the restriction at 2.

The hypothesis, summed over these boxes and divided by the \(\sim2X/\log X\) eligible anchors, now gives each mixed factorial moment as the product of one factor \(w\) per up-step and \(w/2\) per down-step, in the limit. The moments determine the joint law, as for independent Poisson variables. In coordinates relative to the anchor, the two point processes therefore have the local law of independent Poisson processes of intensities 1 and \(1/2\) on either side. Convergence of words of a fixed number of neighboring marks follows by taking a large bounded interval on each side, subdividing into small cells, and then letting the cell width tend to zero. The limiting probabilities of an empty supply of required neighbors tend to zero as interval widths grow, and the probability of any double occupancy tends to zero as the mesh shrinks for fixed intervals.

In the merged limiting process the neighboring colors are independent with up-step probability \(2/3\). For any finite word containing an up-step, anchor it at its first up-step. Each occurrence gives exactly one such anchor. Multiplication by the proportion \(2/3\) of up-steps among all events gives its Bernoulli word frequency. All-down words follow by subtraction from 1. Windows crossing a dyadic boundary affect only a bounded number of word starts for each fixed word length. The dyadic asymptotic passes to prefixes by summing on \([Y/2,Y),[Y/4,Y/2),\ldots\) and bounding the remaining prefix by the prime number theorem. This establishes the sign-word hypothesis of (2) for the deterministic prime sequence, conditionally on the stated arithmetic conjecture. Equation (1) yields the common value \(1/4\). Whether the prime sequences actually have this density remains open.

## A finite test for the proposed constant

Even a finite collection of local-frequency assumptions distinguishes the two constants. Assume the Bernoulli frequencies for words of length 56 only. Use \(h=28\), \(p=2/3\), \(k=2\). Let \(A\) be the frequency of a 28-step local past record, and \(B\) the probability of avoiding a drop of two in 28 future steps. The density of global records is \(1/3\). A global record without a future drop belongs to the event “local record and no local drop”, of frequency \(AB\). The lower density of record levels that do drop is consequently at least \(1-3AB\).

For an exact computation, let \(C_h(s)\) be the weighted number of \(h\)-step walks from height \(s\ge0\) staying nonnegative, with weights 2 for up and 1 for down. Use \(C_0(s)=1\), \(C_h(-1)=0\), and \(C_{h+1}(s)=2C_h(s+1)+C_h(s-1)\). Then \(A=2C_{27}(0)/3^{28}\) and \(B=C_{28}(1)/3^{28}\). The recursion gives \(C_{27}(0)=3840133464064\) and \(C_{28}(1)=17258691575808\), hence
\[
 1-3AB=\frac{125693558630042037814929249}{523347633027360537213511521}
       >\frac6{25}>\frac2{e^2+1}.
\]
For the last inequality, the exponential series gives \(e^2>\sum_{j=0}^6 2^j/j!=331/45>22/3\). Thus the original density conjecture already conflicts with a specific family of finite-word frequency predictions. Establishing these predictions for actual primes remains a separate arithmetic problem.

## Exact finite counts

The following finite counts concern A194659 on indices \(1\le n\le N\), equivalently A194186 on indices \(2\le n\le N+1\). They are computed separately from the conditional argument.

| \(N\) | Nonzero terms | Proportion |
|---:|---:|---:|
| 1,000 | 198 | 0.1980000 |
| 10,000 | 2,172 | 0.2172000 |
| 100,000 | 22,538 | 0.2253800 |
| 1,000,000 | 229,216 | 0.2292160 |
| 10,000,000 | 2,314,086 | 0.2314086 |

The accompanying sieve processes every prime and twice-prime through \(600{,}000{,}000\). A down-step from \(n\) to \(n-1\) certifies (1) exactly when the running maximum previously reached \(n+1\). The cutoff contains 31,324,703 primes, and Laishram's bound \(R_n<p_{3n}\) guarantees that no later down-step can affect these ten million indices. The finite counts fall below both proposed limits. [Laishram's bound, stated as Theorem 3 by Sondow, Nicholson and Noe](https://cs.uwaterloo.ca/journals/JIS/VOL14/Noe/noe12.pdf#page=3)
