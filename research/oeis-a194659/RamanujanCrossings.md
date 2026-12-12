# Large consecutive terms of OEIS A194659

Vladimir Shevelev asked whether the differences \(a(n)=R_n-G_n\) are unbounded and whether their nonzero terms have density \(2/(e^2+1)\). Here \(R_n\) is the \(n\)-th Ramanujan prime and \(G_n\) is the largest prime \(p\) for which every prime \(q\le p\) has fewer than \(n\) primes in the open interval \((q/2,q)\). [Original question](https://oeis.org/A194659) · [Definition of \(G_n\)](https://oeis.org/A194658)

**Theorem.** For every pair of positive integers \(B,L\) and every \(\varepsilon>0\), the number of starting indices \(n\le N\) satisfying
\[
             \min_{0\le j<L} a(n+j)>B
\]
is \(\gg_{B,L,\varepsilon}N^{13/15-\varepsilon}\) for all sufficiently large \(N\). In particular, Shevelev's first conjecture holds, even for arbitrarily long runs of consecutive large differences. The exact density in his second conjecture remains open.

## A drop in the dyadic prime count

Set \(F(x)=\pi(x)-\pi(x/2)\). The prime number theorem gives \(F(x)\sim x/(2\log x)\), so \(R_n\) exists for each \(n\ge1\). Suppose \(u<v\) are positive integers and
\[
                          F(v)<n<F(u).
\]
By the defining property of \(R_n\), we have \(R_n>v\). Let \(p\) be the largest prime at most \(u\). All \(F(u)\) primes in \((u/2,u]\) are at most \(p\), and all except \(p\) lie in \((p/2,p)\). Since \(F(u)-1\ge n\), the prime \(p\) violates the defining condition for \(G_n\). Thus \(G_n<p\le u\) and \(a(n)>v-u\). This argument uses the open upper endpoint in the definition of \(G_n\). For example \(F(9551)=542\) and \(F(9583)=539\). There is no prime in \((9551,9583]\), and the half-sized interval contains \(4783,4787,4789\). The two indices \(540,541\) therefore both have differences exceeding 32.

Sunay Venkat proved the qualitative prime configuration used below in Theorem 5.1 of his November 18, 2026 preprint. His Corollary 5.2 applies it to successive non-Ramanujan primes. The crossing argument above transfers that configuration to A194659. The final section counts distinct level indices by an almost-all short-interval estimate. [Venkat, Theorem 5.1 and Corollary 5.2](https://hexagonmath.org/pdf/2611.00598v1#page=5)

## Counting a prime cluster opposite a gap

For fixed \(m\ge2\) and \(B\), there is a fixed integer \(H>B\) and an integer \(k=k(m)\) such that, for every large \(X\), at least \(\gg_{B,m}X/(\log X)^k\) integers \(t\in[X,2X-H]\) satisfy
\[
  \pi(2t+H)=\pi(2t),\qquad \pi(t+H/2)-\pi(t)\ge m.             \tag{1}
\]
We use Maynard's theorem for admissible collections of affine linear forms, Theorem 3.4 of *Dense clusters of primes in subsets*. For every fixed \(m\) it gives a size \(k\) such that every admissible fixed \(k\)-tuple of distinct positive-slope forms takes at least \(m\) prime values at \(\gg Y/(\log Y)^k\) integers in \([Y,3Y/2]\), by taking the theorem's interval length \(Y/2\). [Maynard, Theorem 3.4](https://arxiv.org/pdf/1405.2593#page=3)

Choose \(h_i=i k!\), \(1\le i\le k\), and a fixed even \(H\ge 2h_k\) with \(H>B\). For every odd \(d\) between 1 and \(H\), choose a different prime \(\ell_d>2H+2h_k\). The Chinese remainder theorem gives \(0\le c<Q=\prod_d \ell_d\) such that \(2c+d\equiv0\pmod{\ell_d}\) for all these \(d\). At \(t=Qs+c\) with \(s\) large, all \(2t+d\), \(1\le d\le H\), are composite. For even \(d\) this follows by parity.

The forms \(Qs+c+h_i\) are admissible. At \(\ell_d\mid Q\) the double of the \(i\)-th constant term is congruent to \(2h_i-d\), a nonzero odd integer of absolute value below \(\ell_d\). At a prime \(\ell\nmid Q\), translating and scaling the residue variable reduces admissibility to that of the \(h_i\). For \(\ell\le k\) all offsets vanish modulo \(\ell\), and for \(\ell>k\) they occupy at most \(k<\ell\) classes. Applying Maynard with \(Y=\lceil X/Q\rceil\) produces the asserted number of distinct \(t\). For large \(X\), the range of \(t\) lies in \([X,2X-H]\). Every prime produced lies in \((t,t+H/2]\), proving (1).

Take \(m=L+1\), \(u=2t\), and \(v=2t+H\). Then \(F(v)\le F(u)-L-1\). All \(L\) indices starting at \(n(t)=F(2t)-L\) lie strictly between \(F(v)\) and \(F(u)\). Since \(F(2t)\to\infty\), this already proves the assertion about arbitrarily late blocks, without short-interval estimates.

## Counting distinct starting indices

Many \(t\) can give the same \(n(t)\), so (1) does not by itself count runs. We bound this multiplicity using Corollaries 1.3 and 1.4 of Guth and Maynard, *New large value estimates for Dirichlet polynomials*. Corollary 1.4 gives the prime number theorem in intervals of length \(y\in[X^{2/15+\delta},X^{0.99}]\) at all but \(O_\delta(X\exp(-c(\log X)^{1/4}))\) integer basepoints in \([X,2X]\), for any fixed \(\delta>0\). Corollary 1.3 is uniform in every basepoint for lengths at least \(x^{17/30+\delta}\) up to \(x^{0.99}\). [Guth and Maynard, Corollaries 1.3–1.4](https://arxiv.org/pdf/2405.20552#page=3)

Fix \(2/15<\theta<0.7\) and let \(D=\lceil X^\theta\rceil\). Outside a set of \(o(X/(\log X)^k)\) integers \(t\in[X,2X]\), we have
\[
     F(2t+2h)>F(2t)\qquad(D\le h\le X,\ h\in\mathbb Z).       \tag{2}
\]
To see this first for \(D\le h\le X^{0.8}\), use the geometric mesh \(d_j=\lceil D(5/4)^j\rceil\), ending at the first \(d_j\ge X^{0.8}\). Apply Corollary 1.4 at basepoints \(2t\) and \(t\), with lengths \(2d_j\) and \(d_{j+1}\) respectively, for each adjacent pair of mesh points. These lengths lie in its range for \(X\) large, on taking \(0<\delta<\theta-2/15\). Requiring the estimate at the even points \(2t\) discards at most the total number of exceptional integer points on \([2X,4X]\). The union over \(O(\log X)\) pairs is smaller than \(X/(\log X)^A\) for every fixed \(A\). For any remaining \(t\), if \(d_j\le h\le d_{j+1}\), monotonicity of \(\pi\) gives
\[
\begin{aligned}
 F(2t+2h)-F(2t)
 &\ge \pi(2t+2d_j)-\pi(2t)
        -\bigl(\pi(t+d_{j+1})-\pi(t)\bigr) \\
 &\ge (2-5/4-o(1))d_j/\log X>0.
\end{aligned}
\]
For \(X^{0.8}\le h\le X\), (2) holds at every \(t\in[X,2X]\). Partition each of the intervals \((t,t+h]\) and \((2t,2t+2h]\) into pieces of integer length between \(X^{0.7}\) and \(3X^{0.7}\), allowing floors at the endpoints. Every piece satisfies Corollary 1.3 with a fixed sufficiently small \(\delta\), uniformly for basepoints in \([X,6X]\). Summing gives \((1+o(1))h/\log X\) and \((2+o(1))h/\log X\) primes respectively, proving (2).

Remove the exceptional \(t\)'s from (1). At least \(\gg X/(\log X)^k\) witnesses survive. If two remaining \(t<t'\) have \(t'-t\ge D\), (2) implies \(n(t')>n(t)\). Consequently a given \(n\) arises from at most \(D\) remaining integers \(t\). There are \(\gg X^{1-\theta}/(\log X)^k\) different starts. Taking \(X=N/5\) puts all these starts below \(N\) since \(n(t)\le 2t\le4X\). Taking \(\theta\) sufficiently close to \(2/15\) and absorbing the fixed power of \(\log X\) gives the claimed exponent.

## Formal scope

The accompanying Lean reduction proves the crossing argument for the project's exact definitions, including the existence of \(R_n\) from a prime cluster in every sufficiently large dyadic window. It proves the long-block conclusion assuming the arithmetic interval property supplied by (1), and derives the full canonical statement from that property and Shevelev's density conjecture. The application of Maynard's theorem and the quantitative counting argument above are paper proofs. The earlier work of Shevelev and of Sondow, Nicholson and Noe studies how runs of Ramanujan primes constrain gaps. [Shevelev](https://arxiv.org/abs/0909.0715) · [Sondow, Nicholson and Noe](https://cs.uwaterloo.ca/journals/JIS/VOL14/Noe/noe12.html)
