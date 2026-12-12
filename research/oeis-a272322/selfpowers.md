**Theorem.** Let $E(X)$ count the positive integers $n\le X$ for which $n^n$ omits at least one decimal digit. Then

$$E(X)=O\!\left(X^{\log_{10}9}\right),\qquad \log_{10}9=0.9542425\ldots.$$

This proves the conjecture outside a set of natural density zero. It includes inputs divisible by 2, by 5, and by arbitrarily large powers of 10. The OEIS conjecture that the only exceptions above 40 are powers of 10 remains open. [OEIS A272322](https://oeis.org/A272322)

**A lifting identity.** Fix $a\ge0$, let $c=10^a$, and put $F(x)=x^{cx}$. Suppose $1<x<y$ belong to the same residue class modulo 20. For $p\in\{2,5\}$ with $p\nmid x$, write $s=v_p(y-x)$. Then

$$v_p(F(y)-F(x))=a+s.$$

To see this, split the difference at $x^{cy}$. By lifting the exponent,
$v_p(y^{cy}-x^{cy})=v_p(y-x)+v_p(cy)=s+a$. For the second difference it suffices to show $x^{c(y-x)}\equiv1\bmod p^{s+a+1}$. If $p=5$, use $x^4\equiv1\bmod5$ and $v_5(c(y-x)/4)=a+s$. If $p=2$, use $x^2\equiv1\bmod8$ and $v_2(c(y-x)/2)=a+s-1$. Thus the second difference has strictly larger valuation.

The lifting rule used here is $v_p(U^m-V^m)=v_p(U-V)+v_p(m)$ when $p\nmid UV$ and $U,V$ agree modulo $p$, or modulo 4 for $p=2$. For a factor of $m$ coprime to $p$, the geometric-sum factor is a unit. Raising to the power $p$ increases the valuation by one, by the binomial theorem and the stated congruence. This gives the rule by iteration. The prime-power self-power map has also been studied using $p$-adic interpolation. [Holden and Robinson, §6](https://doi.org/10.1017/S1446788712000262)

**Counting.** Write $n=10^a x$ with $10\nmid x$ and $Y=X/10^a$. Since $n^n=10^{an}F(x)$, every digit missing in $n^n$ is also missing in $F(x)$. The cases $x=1$ contribute $O(\log(2X))$. Discard the $O(\log(2X))$ inputs with $n<12\log_2(2X)$ as well. Split the remaining $1<x\le Y$ into their twenty residue classes modulo 20. Fix one digit $d$ to exclude.

* If $\gcd(x,10)=1$, let $L=\lceil\log_{10}Y\rceil$ and $t=a+L$. The residues $F(x)\bmod 10^t$ are distinct within the class. In fact equality would force $v_p(y-x)\ge L$ for both $p=2,5$, by the lifting identity, contradicting $0<y-x<10^L$. They also agree modulo $10^a$. Therefore each interval of length $10^a$ in $[0,10^t)$ contains at most one represented residue, using half-open intervals throughout. The first $L$ digits of the padded $t$-digit residue specify one such interval. At most $9^L=O(Y^{\log_{10}9})$ such words omit $d$.

* Otherwise let $q\in\{2,5\}$ divide $x$, and let $p$ be the other prime. Take $L=\lceil\log_p Y\rceil$ and $t=a+L$. The lifting identity at $p$ implies that the values $F(x)$ are pairwise distinct modulo $p^t$ and agree modulo $p^a$. They are all divisible by $q^t$, since $q\mid x$ and $cx=n\ge t$. Thus the represented residues modulo $10^t$ lie in a single arithmetic progression of spacing $D=p^a q^t$. Put $h=\lceil\log_{10}(p^L)\rceil$, so $10^{t-h}\le D$, because $10^t/D=p^L$. Each interval specified by the first $h$ digits of a padded $t$-digit residue has length $10^{t-h}$ and contains at most one value. At most $9^h=O(Y^{\log_{10}9})$ of its prefixes omit $d$, since $p^L\le pY$.

In both cases $t\le1+\log_{10} X+\log_2 X$. The cutoff on $n$ ensures $F(x)=x^n\ge2^n\ge10^t$, so the padded suffix is genuinely part of the expansion. Sum over ten missing digits, twenty classes, and then $a$. The resulting geometric series $\sum_{a\ge0}(X/10^a)^{\log_{10}9}$ gives the theorem.

**Fixed decimal words.** For any fixed word $W$ of length $\ell\ge1$, the number of $n\le X$ for which $n^n$ omits $W$ is

$$O_\ell\!\left(X^{\log_{10}(10^\ell-1)/\ell}\right).$$

In the preceding count, partition the prefix of length $h$ (or $L$ in the unit case) into disjoint blocks of $\ell$ digits. If the word is absent, each block has at most $10^\ell-1$ possibilities. The fewer than $\ell$ leftover digits give a factor at most $10^{\ell-1}$. The same interval count and geometric sum now yield the displayed exponent. Summing over the $10^\ell$ words shows that, outside an exceptional set of this same order for each fixed $\ell$, $n^n$ contains every decimal word of length $\ell$.

**Exact progressions.** For $t\ge2$, the map $x\mapsto x^x$ permutes the units modulo $10^t$. Indeed, modulo 20 it fixes units $x\equiv1\bmod4$, and sends units $x\equiv3\bmod4$ to their inverses, since every unit modulo 20 has fourth power 1. This permutes the classes modulo 20. On each class the lifting identity with $a=0$ makes the map well-defined and injective modulo $10^t$. The residue of $x=1$ obeys the same identity by direct substitution or by choosing a larger representative.

Consequently, exactly $4\cdot9!=1{,}451{,}520$ unit residue classes modulo $10^{10}$ give a pandigital ten-digit suffix, counting zero padding within that suffix. Each such suffix is a permutation of the ten digits and ends in 1, 3, 7 or 9. These progressions certify every sufficiently large member. For example $n\equiv742511341\bmod10^{10}$ always gives $n^n\equiv2035678941\bmod10^{10}$. More generally the number of unit classes modulo $10^t$ certifying all ten digits by their last $t$ positions is

$$4\sum_{j=0}^{9}(-1)^j\binom9j(10-j)^{t-1}.$$

Once the last digit is fixed, this is inclusion–exclusion for the other nine digits among the first $t-1$ positions.

**Exact finite check.** For $41\le n\le1{,}000{,}000$, the only exceptions are $100,1000,10000,100000,1000000$. After removing the factors of 10 from the base, all ten digits already appeared in the canonical decimal expansion of $x^n\bmod 10^{50}$ for 948,601 inputs. Increasing the suffix to 100 digits certified another 51,075, and 200 digits certified the final 279. The checker uses modular exponentiation and discards leading zero padding, so every digit it counts appears in $n^n$. The five powers of ten are exceptional directly. [Reproduce the check](check_range.py)
