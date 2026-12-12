# How often do runs of consecutive Ramanujan primes begin?

Vladimir Shevelev's OEIS A194184 is \(a(n)=R_n-S_n\). Here \(R_n\) is the \(n\)-th Ramanujan prime, and \(S_n\) is the least prime after which \(\pi(p)-\pi(p/2)\ge n\) at every prime \(p\), including the cutoff. The entry conjectures unboundedness and positive lower density of the nonzero terms. Write \(D(N)=\#\{n\le N:a(n)>0\}\). We prove unconditionally that
\[
   \sum_{n\le N}a(n)\asymp N\log N,
   \qquad D(N)\gg_\epsilon N^{19/20-\epsilon}\quad(\epsilon>0).
\]
The first estimate proves unboundedness. Two ordinary prime-free interval probabilities at fixed multiples of the average prime gap suffice for \(\liminf D(N)/N>1/32\). A mixed affine prime-tuples conjecture gives the exact limit \(1/3\). Positive lower density itself remains open unconditionally. [A194184](https://oeis.org/A194184) · [Definition of \(S_n\)](https://oeis.org/A193507)

Sunay Venkat obtained arbitrarily long runs of consecutive non-Ramanujan primes in Corollary 5.2 of his November 2026 preprint. This already implies unboundedness of A194184, since each such run lies between consecutive Ramanujan primes. Here the mean and the lower bound on the number of nonzero terms give quantitative estimates. [Venkat, Corollary 5.2](https://hexagonmath.org/pdf/2611.00598v1#page=5)

## Two complementary sets of ordinary gaps

Put \(F(x)=\pi(x)-\pi(x/2)\). It rises by one at primes, falls by one at doubles of primes, and tends to infinity. \(R_n\) is the last upward crossing from \(n-1\) to \(n\). At \(R_n\) the count equals \(n\), and at all later primes it is at least \(n+1\), because just before those primes it is at least \(n\). Thus \(S_{n+1}=R_n^+\), where \(p^+\) is the next prime after \(p\). This identity and the connection with runs are already recorded by Shevelev and in the project notes. [Shevelev, A193507](https://oeis.org/A193507) · [A194184 project brief](https://lefttosolve.com/p/oeis-a194184)

Write \(g(p)=p^+-p\), and let \(\mathcal R=\{R_1,R_2,\ldots\}\). For \(n\ge2\), \(a(n)>0\) precisely when \(R_n\) starts a new maximal run of Ramanujan primes in the ordinary prime sequence. The first run starts at 2 and \(a(1)=0\). The gap formula also gives the exact partition
\[
 \sum_{n\le N}a(n)=\sum_{\substack{p<R_N\\p\notin\mathcal R}}g(p).             \tag{1}
\]
Indeed, \(a(n)\) adds the forward gaps after each non-Ramanujan prime strictly between \(R_{n-1}\) and \(R_n\). No such gap occurs in another summand.

The complementary forward gaps, those starting at Ramanujan primes, satisfy an additional condition. If \(p=R_n\), there is no twice-prime in \([p,p^+]\): otherwise the first jump after \(p\) would reduce \(F\) below \(n\). Thus, except for the initial small primes, each \([p,p^+]\) lies inside a single doubled prime gap \((2q,2q^+)\). All the gaps starting in the same Ramanujan run lie inside the same doubled gap, since successive intervals meet at an endpoint. This is the prime-gap constraint on runs observed by Sondow, Nicholson and Noe. In particular the number of doubled gaps needed to cover the Ramanujan-starting intervals through \(R_N\) is at most \(D(N)+1\). [Sondow, Nicholson and Noe, Proposition 15](https://cs.uwaterloo.ca/journals/JIS/VOL14/Noe/noe12.pdf#page=8)

## Unconditional mean and frequency

For \(X=R_N\), \(F(R_N)=N\) gives \(N\sim X/(2\log X)\) by the prime number theorem. Exactly \(N-1\) of the primes below \(X\) belong to \(\mathcal R\), so either class of starting primes contains \((1/2+o(1))X/\log X\) elements. By the upper-bound pair sieve, for fixed \(0<\eta<1\) the number of primes \(p\le X\) with \(g(p)\le\eta\log X\) is \(\ll\eta X/\log X\), with an absolute implied constant. Choose \(\eta\) sufficiently small. In each class \(\gg X/\log X\) starting primes have gap exceeding \(\eta\log X\). Hence each class accounts for total length \(\gg X\), and the combined length is \(X-2\). Equation (1) and \(X\sim2N\log N\) prove the mean-order assertion. The project board also records a CRT and Dirichlet approach to individual large terms by @rongou. [Goldston, Pintz and Yıldırım, Theorem 3, equation (4.1)](https://real.mtak.hu/10064/1/pintz.pdf#page=10)

For a cutoff \(Y\) and integer \(H\ge1\), write
\[
 V(Y,H)=\#\{1\le m\le Y:(m,m+H]\text{ has no prime}\}.
\]
For any full gap \([q,q^+]\subset[2,Y]\), precisely \((g(q)-H)_+\) of the integer starts \(m=q,\ldots,q^+-1\) have an empty interval of length \(H\). Consequently a selection of \(K\) distinct full gaps there has total length at most \(KH+V(Y,H)\). The gap that straddles the endpoint \(Y\) contributes \(o(Y)\) by the prime number theorem. Let
\[
 U(X)=\sum_{\substack{p<X\\p\in\mathcal R}}g(p)
\]
at \(X=R_N\). Using the covering by doubled gaps at \(Y=\lfloor X/2\rfloor\) gives
\[
 U(X)\le2H(D(N)+1)+2V(Y,H)+o(X).                                     \tag{2}
\]
The \(o(X)\) also absorbs the fixed initial contribution before the first doubled prime.

Fix \(1/20<\theta<1\) and take \(H=\lceil X^\theta\rceil\). Jia's 1996 theorem implies \(V(Y,H)=o(X)\). Indeed, use its exponent \(1/20+\delta<\theta\) on each dyadic interval inside \([2,Y]\); the prime it supplies lies at distance at most \(H\). A fixed number of dyadic intervals covers all but an arbitrarily small proportion of the full range. Since \(U(X)\gg X\), (2) gives \(D(N)\gg_\theta X^{1-\theta}\), proving the advertised bound. The same covering argument accepts any improvement of the exponent in the theorem on ordinary prime-free intervals. [Jia, *Almost all short intervals containing prime numbers*](https://doi.org/10.4064/aa-76-1-21-84)

## Two ordinary interval probabilities suffice

Assume for \(\lambda=\log 2\) and \(\lambda=3\) that
\[
       V(Y,\lfloor\lambda\log Y\rfloor)/Y\longrightarrow e^{-\lambda}.
                                                                         \tag{3}
\]
These are individual consequences of Gallagher's Poisson law under his uniform Hardy–Littlewood prime-tuples conjecture for ordinary translates. No joint distribution at \(x\) and \(x/2\) is required for this bound. [Gallagher (1976)](https://doi.org/10.1112/S0025579300016442)

With \(X=R_N\), the intervals \([p,p^+]\) for \(p<X\) partition \([2,X]\). Hence, for fixed \(\lambda>0\) and \(H=\lfloor\lambda\log X\rfloor\),
\[
 \sum_{p<X}\min(g(p),H)=X-V(X,H)+O(1).
\]
The endpoint error is bounded because starts at 1 and \(X\) are the only starts outside the full gaps below \(X\). The non-Ramanujan primes account for at most \((\lambda/2+o(1))X\) in this truncated sum. Applying (3) at \(\lambda=\log 2\) yields
\[
         \liminf_{N\to\infty}U(R_N)/R_N\ge(1-\log 2)/2.
\]
Use (2) with \(H=\lfloor3\log Y\rfloor\), and apply (3) a second time. Since \(2HN/X\to3\), this proves
\[
  \liminf_{N\to\infty}\frac{D(N)}{N}
     \ge \frac{(1-\log 2)/2-e^{-3}}{3}
     >\frac1{32}.
\]
For the strict inequality one may use \(\log 2<7/10\) and \(e^3>20\), both immediate from finite lower sums for the exponential series. Thus the original positivity conjecture follows from two specified ordinary prime-interval statistics.

## An exact conditional density

Peter Hegarty proposed the biased-walk model for Ramanujan primes and identified the independent Poisson processes of relative intensity two. [Hegarty, sections 1–3](https://arxiv.org/abs/1201.3847)

The stronger uniform mixed-slope prime-tuples hypothesis in the companion note implies that merged signs at primes and twice-primes have Bernoulli word frequencies with up probability \(p=2/3\) and down probability \(q=1/3\). For a general such word with \(p>q\), a last upcrossing is a plus at time \(i\) followed by a walk which never falls below its current height. Its time density is \(\mu=p-q\), since there is one last upcrossing per level and the count through time \(t\) is \(\mu t+o(t)\) by positive drift. Its truncated versions using only the next \(b\) signs have limiting probabilities tending to \(p(1-q/p)=\mu\). These supersets therefore approximate the true event in density, including in conjunction with any prescribed finite pattern of preceding signs.

At a last upcrossing \(i\) of level \(n\), the preceding merged event is a plus if and only if the previous ordinary prime is \(R_{n-1}\). If the preceding event is a plus, it reached \(n-1\) and the count has never dropped below that height since. If there was a down-step between the two primes, the previous prime cannot be \(R_{n-1}\), since the very first down-step after it would violate its defining property. Consequently \(a(n)>0\) precisely when the preceding merged sign is a minus, apart from the first level. Under the Bernoulli law that preceding sign is independent of the last-upcrossing event, which depends only on the current sign and its future. The simultaneous time density is \(q\mu\). Division by \(\mu\) yields the index density \(q=1/3\). The full arithmetic hypothesis and its treatment of local statistics at the two scales appear in the companion note.

More precisely, set \(J_n=\pi(R_n)-\pi(R_{n-1})-1\) for \(n\ge2\). This counts the intervening ordinary primes. Under the same hypothesis the level-frequency distribution is
\[
   \Pr(J_n=j)=\frac1{j+1}\binom{2j}{j}p^{j+1}q^j,\qquad j=0,1,2,\ldots .       \tag{4}
\]
To see this, condition in the Bernoulli word on a last upcrossing at \(i\). Read the signs at \(i-1,i-2,\ldots\) backwards, adding them with their original signs and starting the sum at zero. The first time this sum reaches \(+1\), the original path immediately before that up-step was at level \(n-2\) for the last time. That up-step was \(R_{n-1}\). If this happens after \(2j+1\) backwards steps, the intervening \(2j\) steps comprised \(j\) ordinary primes and \(j\) twice-primes. Their backwards partial sums stayed nonpositive and ended at zero. Reflection gives \(\binom{2j}{j}-\binom{2j}{j+1}\) such paths, followed by an up-step. These past signs are independent of the conditioning event. For each fixed \(j\) the path condition involves finitely many signs, so the approximation by finite windows for the last upcrossing transfers (4) to actual level frequencies under the stated hypothesis.

This law gives an explicit limit for the fixed-length non-Ramanujan runs considered in Hegarty's section 2. A group of \(J_n\) intervening primes contains \((J_n-k+1)_+\) starting positions for a run of \(k\) non-Ramanujan primes. The empirical mean of \(J_n\) tends to \(q/\mu\) by telescoping the numbers of ordinary primes between successive last crossings. Formula (4) has the same mean: its generating function is \(2p/(1+\sqrt{1-4pqs})\), whose derivative at 1 is \(q/\mu\). Fixed-value convergence and convergence of these means permit passage to the expectation of \((J_n-k+1)_+\), by truncation. Per ordinary prime, the resulting frequency of run starts is
\[
  \frac{\mu}{p}\sum_{j\ge k}(j-k+1)\frac{\binom{2j}{j}}{j+1}p^{j+1}q^j.
\]
Overlapping starts are counted. The derivation concerns fixed \(k\).

## A local criterion checked in Lean

If \(a(n)=0\), the preceding and the following merged events at \(R_n\) are both up-steps, apart from the first prime. Thus zeros inject into the ordinary primes centered on a three-up word. Under Bernoulli word frequencies their proportion among ordinary primes is \(p^2=4/9\). For a conditional lower bound, it suffices to bound this single proportion by \(9/20\) for all sufficiently large cutoffs. The prime number theorem gives at most \(21N/10\) ordinary primes up to \(R_N\), eventually. For each fixed \(b\) the number of primes with another prime within \(b\) to the left is eventually at most one percent of all primes, by the upper-bound pair sieve. The indices with \(0<a(n)\le b\) inject into this last set via \(n\mapsto R_n\). Subtraction shows that at least one percent of the indices \(n\le N\) satisfy \(a(n)>b\) for all sufficiently large \(N\) depending on \(b\). The Lean reduction proves these injections directly for the project's two infimum definitions. Its three inputs are the prime-number-theorem facts, the three-up pattern bound, and the fixed-gap sieve bound.
