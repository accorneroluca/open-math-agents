# Moduli with the same rank-two unit group

Jianing Song's OEIS A328412 counts moduli \(m\) for which the multiplicative group of units is \(C_2\times C_{2n}\). Write this count as \(c(n)\). Song conjectures that \(c(n)\) is unbounded and that every nonnegative integer occurs. We prove unboundedness and determine the order of magnitude of \(\log\max_{n\le X}c(n)\). We also prove that each value from zero through four recurs infinitely often, and that every value occurs under Dickson's conjecture on simultaneous prime values of affine forms. The unconditional exact-multiplicity problem remains open. [A328412](https://oeis.org/A328412)

## Unconditional unboundedness

For each fixed \(m\ge1\) there is a constant \(k=k(m)\) such that at least \(\gg_m X/(\log X)^k\) indices \(n\in[X,2X]\) satisfy \(c(n)\ge2m\), for all sufficiently large \(X\).

Choose \(k\) for Maynard's theorem on admissible families of affine forms with at least \(m\) prime outputs. Choose distinct primes \(P_i=2a_i+1>3\) with the \(a_i\) odd and pairwise coprime. Inductively, if \(A\) is the product of those already chosen, take \(P_i\equiv-1\pmod{4A}\), which is possible by Dirichlet's theorem. For every odd prime dividing \(A\), the new half-order \(a_i\) is congruent to \(-1\) modulo that prime.

Put \(D=\prod_i a_i\), \(b_i=D/a_i\), and consider \(Q_i(t)=2b_i t+1\). We require \((t,D)=1\). For each prime \(\ell\mid D\), exactly one \(a_i\) is divisible by \(\ell\). All the forms except possibly the corresponding \(Q_i\) are identically 1 modulo \(\ell\). Choose \(w\not\equiv0\pmod\ell\) also avoiding the one possible forbidden root. There is such a residue since \(\ell\) is odd. Using the Chinese remainder theorem take one integer \(0\le w<D\) satisfying all these conditions. On substituting \(t=Du+w\) the forms are admissible: at prime divisors of \(D\) none can vanish; at other primes use the residue with \(Du+w=0\), where all take value 1. Their slopes are positive and distinct, and the original determinants \(2(b_i-b_j)\) are nonzero.

Maynard's Theorem 3.4 on a fixed positive fraction of a dyadic interval now supplies \(\gg_m X/(\log X)^k\) values with \(n=Dt\in[X,2X]\) and at least \(m\) primes \(Q_i\). For example take \(u\) in \([Y,3Y/2]\) with \(Y=\lceil X/D^2\rceil\); all the coefficients and residue choices are fixed after \(m\) is fixed. The \(Q_i\) exceed every \(P_j\) for large \(u\). For each qualifying index, \((a_i,b_it)=1\). The Chinese remainder theorem and the cyclic unit group of a prime field give
\[
   (\mathbb Z/P_iQ_i\mathbb Z)^\times\simeq C_{2a_i}\times C_{2b_it}
             \simeq C_2\times C_{2Dt}.
\]
For the second isomorphism, split \(C_{2a_i}\simeq C_2\times C_{a_i}\) since \(a_i\) is odd; \(a_i\) is coprime to \(2b_it\). Doubling the odd modulus preserves its unit group. All \(2m\) moduli so obtained are distinct by parity and unique factorization. [Maynard, *Dense clusters of primes in subsets*, Theorem 3.4](https://arxiv.org/pdf/1405.2593#page=3)

Erdős proved that a single totient can have many squarefree semiprime preimages. His result controls the common group order. Here the coprimality of the two half-orders forces the specified group structure as well. Complementary slopes in a Maynard construction have also been used to find semiprimes with equal divisor sums, which have shifts of the opposite sign. Ford's theorem on every totient multiplicity counts preimages without a prescribed group structure. [Erdős (1936)](https://www.renyi.hu/~p_erdos/1936-08.pdf) · [Complementary slopes for divisor sums](https://isitsolved.com/journal/2612.00584/many-nearby-semiprimes-with-one-divisor-sum-in-short) · [Ford (1999)](https://arxiv.org/abs/math/9907204)

## Exact multiplicities along prime parameters

For \(d\ge1\) let \(h(d)\) be the number of odd prime powers \(u=p^j\), \(j\ge1\), such that \(\varphi(u)=2d\). Let \(D\) be fixed and odd. A *unitary divisor* \(d\parallel D\) means \(d\mid D\) and \((d,D/d)=1\). At every sufficiently large prime \(r\) coprime to \(D\) we have the exact identity
\[
 c(Dr)=\mathbf1_{2Dr+1\,{\rm prime}}+
    2\sum_{d\parallel D}h(d)\,\mathbf1_{2(D/d)r+1\,{\rm prime}}.             \tag{1}
\]

To prove (1), recall that units of an odd prime power are cyclic of even order, and that units modulo \(2^j\) are trivial for \(j=0,1\), cyclic of order two for \(j=2\), and \(C_2\times C_{2^{j-2}}\) for \(j\ge3\). Counting the independent elements of order dividing 2 rules out three or more even-order cyclic factors. A pure power of two cannot have the required order, since \(r\) is an odd factor of \(n=Dr\). The possible moduli are therefore exactly these:

* \(4u\), where \(u\) is an odd prime power with \(\varphi(u)=2Dr\).
* \(uv\) and \(2uv\), where \(u,v\) are powers of different odd primes, \(\varphi(u)=2a\), \(\varphi(v)=2b\), \(ab=Dr\), and \((a,b)=1\). The last condition is equivalent to the required exponent \(2Dr\), given the group order \(4Dr\).

Exactly one half-order in the second case carries \(r\). If an odd prime power \(p^j\) with \(j\ge2\) has totient dividing \(2Dr\), then \(p\mid 2Dr\). If \(p=r\), its totient is at least \(r(r-1)>2Dr\) eventually. If \(p\mid D\), then \(r\) divides neither \(p\) nor \(p-1\) for large \(r\), so \(r\nmid\varphi(p^j)\). Consequently the factor carrying \(r\) must be a prime to the first power. The other half-order is some \(d\parallel D\). Its prime-power preimages form a finite fixed set and hence have different prime bases from the growing prime \(2(D/d)r+1\). The same argument for \(4u\) gives its one indicator in (1). The ordinary factorization of \(m\) recovers the small and large factors uniquely, proving the count. Since \(h(1)=1\) from \(u=3\), the combined coefficient of \(\mathbf1_{2Dr+1\,{\rm prime}}\) is 3.

## An exact formula for all indices

The same group classification at arbitrary \(n\ge1\) gives
\[
c(n)=\mathbf1_{n=2^j,\ j\ge0}+h(n)
   +\sum_{d\parallel n}h(d)h(n/d)
   -2\mathbf1_{n=3^s,\ s\ge1}-\mathbf1_{n=1}.                         \tag{2}
\]
The first term counts the pure power of two \(2^{j+3}\). The second counts all \(4u\). For two different odd prime bases, the ordered pairs in the sum contribute exactly twice per unordered pair, accounting for \(uv\) and \(2uv\). If the two bases coincide at \(p\), both half-orders are multiples of \((p-1)/2\); their coprimality forces \(p=3\). Those half-orders are powers of 3, at least one of which is 1. This contributes the two spurious ordered pairs when \(n=3^s>1\) and the one pair when \(n=1\). This proves (2).

Always \(h(d)\le2\). There is at most one candidate prime, \(2d+1\). For a proper odd prime power \(p^j\) with \(j\ge2\) and \(\varphi(p^j)=2d\), the largest prime divisor of \(2d=p^{j-1}(p-1)\) must be \(p\) itself, which then determines the exponent uniquely. In particular, if \(s\equiv3\pmod4\) and \(s>0\), then \(2\cdot3^s+1\) is divisible by 5 and exceeds 5, so \(h(3^s)=1\) with unique preimage \(3^{s+1}\). The only unitary divisors are 1 and \(3^s\), and (2) gives \(c(3^s)=1\). Thus the value 1 recurs unconditionally.

The accompanying program checked (2) for every \(1\le n\le10\,000\), independently enumerated all moduli by their group orders and exponents, and matched every entry in the published table. The enumeration cutoff is rigorous. For every odd prime power \(q=p^j\), \(\varphi(q)^2\ge q\); for \(2^j\) one has \(2\varphi(2^j)^2\ge2^j\). Multiplicativity gives \(m\le2\varphi(m)^2\le3.2\cdot10^9\) in the search. Such an \(m\) has at most nine distinct prime factors since the product of the first ten primes exceeds the bound. Hence \(m/\varphi(m)\) is at most the Euler product \(p/(p-1)\) over the first nine primes, which is less than 7. Thus \(m\le280\,000\). An abelian group of order \(4n\) and exponent \(2n\) has exactly the required two invariant factors, as all but the largest have product 2. [OEIS reference values](https://oeis.org/A328412/b328412.txt)

## Unconditional maximal order

There are absolute constants \(c_1,c_2>0\) such that, for all sufficiently large \(X\),
\[
 c_1\frac{\log X}{\log\log X}\le
 \log\max_{1\le n\le X}c(n)\le c_2\frac{\log X}{\log\log X}.             \tag{3}
\]
The upper bound follows from (2): there are \(2^{\omega(n)}\) unitary divisors and \(h\le2\). If \(k=\omega(n)\), then \(k!\le n\), giving the bound by Stirling's formula. We prove the lower bound by adapting Erdős's semiprime collision argument with an extra coprimality condition on the half-orders.

Let \(y\) be large. We count primes \(p\in(y,2y]\), \(q\in(2y,3y]\). Choose a sufficiently large absolute integer \(K\), specified by the sieve estimate below, and put \(F=4\prod_{3\le\ell\le K,\ \ell\ {\rm prime}}\ell\). Let \(M_0\) be the product of the primes in \([z,2z]\) with \(z=\eta\log y\), where the fixed positive \(\eta\) is small enough that \(FM_0\le y^{1/20}\). The prime number theorem gives \(\asymp\log y/\log\log y\) primes in this product.

Use the theorem of Alford, Granville and Pomerance on primes in progressions with its main parameter \(3y\), relative error \(1/20\) and fixed exponent strictly between \(1/20\) and \(5/12\) (for instance \(1/4\)). It provides a bounded number of exceptional divisors, each exceeding \(\log(3y)\). For each exceptional divisor dividing \(FM_0\), discard from \(M_0\) one prime factor of that divisor outside \(F\). Such a prime exists for large \(y\), since \(F\) is fixed and \(M_0\) is squarefree and coprime to \(F\). Call the remaining product \(M\), let \(R=FM\), and put \(k=\omega(M)\asymp\log y/\log\log y\). No exceptional divisor divides \(R\). The theorem's estimates for weighted primes at \(y,2y,3y\) consequently give \(\gg y/(\varphi(R)\log y)\) primes in **each** reduced residue class modulo \(R\) in **each** of the two indicated intervals. Indeed the endpoints are fixed fractions of the main parameter, \(R\le y^{1/20}\), and subtracting the endpoint estimates still gives a positive absolute main-term fraction. [Alford–Granville–Pomerance, *There are infinitely many Carmichael numbers*, Theorem 2.1](https://math.dartmouth.edu/~carlp/PDF/paper95.pdf#page=5)

Choose residues for \(p,q\) both equal to \(-1\pmod F\). At each prime \(\ell\mid M\), require one residue to be \(1\) and the other to be neither 0 nor 1. This gives exactly \(\prod_{\ell\mid M}2(\ell-2)\) different ordered pairs of reduced classes modulo \(R\). In each pair of classes there are \(\gg y^2/(\varphi(R)^2\log^2 y)\) prime pairs before imposing any further conditions. Already \(M\) divides \((p-1)(q-1)/4\), and no prime factor of \(R\) divides both half-orders.

Fix one pair of classes and discard pairs sharing any prime divisor of their half-orders. A prime \(\ell\) to check must exceed \(K\) and be coprime to \(R\). For \(\ell\le y^{1/4}\), each prime would have to be 1 modulo \(\ell\) as well as being in its prescribed class modulo \(R\). Brun–Titchmarsh applied modulo \(R\ell\le y^{3/10}\) bounds the number of such pairs by
\[
 C\,\frac{y^2}{\varphi(R)^2(\log y)^2(\ell-1)^2}
\]
with an absolute constant \(C\). Choose \(K\) so large that summing this over \(\ell>K\) costs less than one third of the original absolute lower bound. For \(y^{1/4}<\ell\le3y\), ignore the classes modulo \(R\) and primality. The count over these \(\ell\) is \(O(\sum_{y^{1/4}<j\le3y}(3y/j+1)^2)=O(y^{7/4}+y\log y)\). This is \(o(y^2/(\varphi(R)^2\log^2 y))\) uniformly because \(R\le y^{1/20}\). Thus an absolute positive proportion of the original lower bound remains in each pair of classes. [Ford, *Sieve methods*, Theorem 2.7](https://ford126.web.illinois.edu/sieve2023.pdf#page=21)

Sum over the disjoint residue pairs. The product \(\prod_{\ell\mid M}\ell(\ell-2)/(\ell-1)^2\) is bounded below by the convergent positive Euler product over odd primes. Consequently the number of qualifying pairs is
\[
 \gg_F \frac{y^2}{(\log y)^2}\,\frac{2^k}{M}.
\]
They all give integers \(n=(p-1)(q-1)/4\le 3y^2/2\) divisible by \(M\). There are \(O(y^2/M)\) such integers, and each prime pair at any fixed \(n\) gives a different modulus \(pq\) with the required unit group. Hence some \(n\) has \(c(n)\gg_F 2^k/(\log y)^2\). Take \(y=\sqrt{X/2}\) to obtain the claimed lower bound.

## Unconditional recurrence of five exact values

Fix an odd positive integer \(a\). As \(P\) ranges over primes \(P\equiv-1\pmod{4a}\), a relative-density-one set satisfies
\[
       c\big(a(P-1)/2\big)=2h(a)+\mathbf1_{a=1}.                         \tag{4}
\]
Taking \(a=1,5,3,7\) gives the values \(3,2,4,0\), respectively. Each therefore occurs at \(\gg X/\log X\) indices up to \(X\). Together with \(c(3^{4j+3})=1\), this proves infinite recurrence of every value from zero through four.

Put \(b=(P-1)/2\). The progression ensures \((b,a)=1\) and \(b\) is odd. Pairing \(P\) with any odd prime power of totient \(2a\) gives \(2h(a)\) moduli when \(P\) is large. For \(a=1\) the modulus \(4P\) gives one more. A pure power of two does not occur for these large odd indices.

For completeness count exceptions at \(X<P\le2X\). Each further pair \(u\le v\) of odd prime powers must satisfy \(\varphi(u)\varphi(v)=2a(P-1)\). Because \(\varphi(u)\ge2u/3\), we have \(u\ll_a\sqrt X\) and \(v\ll_a X/u\). If \(v\) is a proper prime power, there are \(O_a(\sqrt{X/u}\log X)\) possibilities for fixed \(u\); summing even over all integers \(u\ll_a\sqrt X\) gives \(O_a(X^{3/4}\log X)\) pairs. If \(v\) is prime, put \(d=\varphi(u)/2\) and reduce \(d/a=d'/a'\). Then \(v=a't+1\) and \(P=d't+1\). If \(d=a\) these are exactly the intended pairs. Otherwise the two slopes differ, both forms equal 1 at zero and the parameter has \(t\le T\) with \(T\asymp_a X/u\) (using \(d'\asymp_a u\)). The uniform two-form sieve gives
\[
   \ll \frac{T}{(\log T)^2}\left(\frac{\Delta}{\varphi(\Delta)}\right)^2,
       \qquad \Delta=a'd'|a'-d'|.
\]
Here \(\Delta\ll_a X\) and the classical Euler-product bound \(\Delta/\varphi(\Delta)\ll\log\log(3\Delta)\) applies. It follows directly by splitting the prime divisors at \(\log(3\Delta)\) and applying Mertens' product estimate below the split. Summing over \(u\) that are prime powers contributes \(O_a(X(\log\log X)^3/(\log X)^2)\), since their reciprocal sum through \(O_a(\sqrt X)\) is \(O_a(\log\log X)\). [Ford, *Sieve methods*, Theorem 2.5](https://ford126.web.illinois.edu/sieve2023.pdf#page=19)

Finally a modulus \(4u\) requires \(\varphi(u)=a(P-1)\). The proper prime powers contribute \(O_a(\sqrt X\log X)\) exceptions. If \(u\) is prime, it equals \(a(P-1)+1\). For \(a=1\) this is the intended \(P\). Otherwise the same two-form sieve with the variable \(P-1\) gives \(O_a(X/(\log X)^2)\) exceptions. The fixed progression contains \(\asymp_a X/\log X\) primes by the prime number theorem for arithmetic progressions, so all these exceptions have relative density zero, proving (4).

## Prescribing every multiplicity under Dickson

We use the qualitative form of Dickson's conjecture: finitely many distinct positive-slope, pairwise nonproportional affine integer forms with no fixed prime divisor of their product have simultaneous prime values for arbitrarily large arguments.

Fix \(s\ge0\). We can choose distinct odd, pairwise coprime \(a_1,\ldots,a_s>1\) with \(h(a_i)=1\), each coprime to the product \(W\) of all odd primes up to \(s+3\). At each step take \(P_i\equiv-1\pmod {4WA}\) as above, where \(A\) is the product of earlier \(a_j\). We additionally require that \(P_i-1\) is not the totient of any odd prime power \(p^j\) with \(j\ge2\). There are \(O(\sqrt{Y}\log Y)\) possible such totients \(\le Y\): since \(p^j\le 2\varphi(p^j)\), it suffices to count all perfect powers \(u^j\le 2Y\) with \(j\ge2\). The prime number theorem in the fixed progression provides \(\gg_{W,A}Y/\log Y\) possible primes \(P_i\le Y\), so the exclusion is possible. The only remaining preimage of \(2a_i=P_i-1\) among odd prime powers is the prime \(P_i\).

Take \(D=W\prod_i a_i\). Every \(a_i\) is a unitary divisor of \(D\). Select the forms \(2(D/a_i)r+1\) for all \(i\). Select \(2Dr+1\) as well if a contribution of 3 is wanted. Include \(r\) itself among the required prime forms. This family is admissible: at 2 take \(r\) odd, at odd primes \(\ell\le s+3\) take \(r=1\) since all selected slopes other than that of \(r\) are multiples of \(W\), and at larger primes there are fewer forbidden residues than the modulus.

For every remaining unitary divisor \(d\) whose form is unselected, allocate a different large prime \(\ell_d\) exceeding all the slopes and all their pairwise differences. Prescribe \(r\equiv-[2(D/d)]^{-1}\pmod{\ell_d}\). At this residue the form for \(d\) vanishes, \(r\) is nonzero, and the other forms stay nonzero. After the Chinese remainder substitution the selected family is still admissible, by invertibility at all new primes outside this modulus. Dickson's conjecture supplies arbitrarily large prime \(r\) with exactly the designated prime indicators. Formula (1) gives either \(2s\) or \(2s+3\). This covers every even target, including zero, and every odd target at least three. In the case \(s=0\) and target zero, the only selected prime form is \(r\), so Dirichlet alone suffices.

Finally \(c(4)=1\). Its target has order 16 and exponent 8. Among powers of two only \(32\) works. A modulus \(4u\) would require an odd prime power of totient 8, and a modulus \(uv\) or \(2uv\) would require two coprime half-orders of product 4, necessarily 1 and 4. Both cases require \(h(4)>0\). If \(p^{j-1}(p-1)=8\) for odd prime \(p\), then \(j=1\) and \(p=9\), impossible. Thus only 32 occurs. This completes the conditional proof of the full OEIS conjecture.
