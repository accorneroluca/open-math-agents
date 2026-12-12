# Eventually every maximum-area Dido polygon has maximum perimeter

Let $R$ be the maximum side length. For each undirected primitive lattice slope choose its representative $v=(x,y)$ with $y>0$, or $(1,0)$ on the horizontal axis. Use the directions $|v|\le R$ and put $m_v=\lfloor R/|v|\rfloor$. Define

$$ S(R)=\sum_v m_v |v|,\qquad
U(R)=\frac12\sum_{v<w}m_vm_w\det(v,w),\qquad
W_R(a)=\sum_v m_v|\det(a,v)|, $$

with slopes in increasing angle in $[0,\pi)$. Write $D(R)$ for the greatest doubled area under the nonparallel-edge condition of [OEIS A256060](https://oeis.org/A256060).

**Theorem.** For all sufficiently large $R$, every maximum-area polygon uses every primitive direction at its greatest allowed length, subject to one parity correction. When $\lfloor R\rfloor$ is odd, exactly one of the slopes $(1,1)$ and $(-1,1)$ has its multiplier reduced in absolute value by one. When $\lfloor R\rfloor$ is even all multipliers have full magnitude. In either case the maximum-area polygons also have greatest possible perimeter. Specifically, with $\epsilon=\lfloor R\rfloor\bmod 2$,

$$ P_{\max}(R)=S(R)-\epsilon\sqrt2,\qquad
0\le U(R)-\tfrac12\epsilon W_R((1,1))-D(R)=O(R^2). $$

Thus the loss from the unrestricted unsigned determinant bound is $O(R^2)$ at even radii $\lfloor R\rfloor$, while at odd ones it is asymptotic to $2\sqrt2\,\zeta(3)R^3/\pi^2$. The [earlier area asymptotic and finite table](lattice-dido.md) use the same real cutoff $R$, so $R=\sqrt n$ in the convention of the OEIS examples.

## The signed loss

For chosen magnitudes $\ell_i\le m_i$, write $U(\ell)=\tfrac12\sum_{i<j}\ell_i\ell_j\det(v_i,v_j)$. Let signed multipliers $k_i=\pm\ell_i$ give a closed word and sort its edges in the convex order. Its doubled area $F$ satisfies

$$ 2\bigl(U(\ell)-F\bigr)=\sum_i(\cot\theta_i-\cot\theta_{i+1})Y_i^2,\qquad
Y_i=\sum_{j\le i} k_j y_j . $$

Here $\theta_i$ run over the nonhorizontal upper representatives, and the sum of differences stops at the penultimate one. The [prefix identity](KernelUpperBounds.md) follows by expanding the two half-list shoelace sums and telescoping $\det(v_i,v_j)=y_i y_j(\cot\theta_i-\cot\theta_j)$. In particular $F\le U(\ell)$, which also bounds every other ordering of the same edges by the angular ordering lemma.

We construct signs with the best perimeter and with the signed loss $O(R^2)$. The parity of the sum of all unsigned vectors at full capacity is $(\epsilon,\epsilon)$ modulo two. Indeed each nonaxis direction $(x,y)$ pairs with $(-x,y)$ at the same capacity, while the two axes both have capacity $\lfloor R\rfloor$. Signs cannot change this parity. If $\epsilon=1$, lower the magnitude of the $(1,1)$ multiplier by one at the outset. The adjusted magnitudes have even resultant in both coordinates.

## Two adjustment families and bounded signed prefixes

Fix forty distinct primes $p\ge11$. For each of them reserve the disjoint pairs $(x,p),(x+1,p)$ with even $x\in[3R/5,4R/5-1]$ and $p\nmid x(x+1)$. Also reserve the transposed pairs $(p,x),(p,x+1)$. For all sufficiently large $R$, these are distinct primitive representatives strictly between lengths $R/2$ and $R$, so each has multiplier one. The row families and column families are disjoint because $3R/5$ exceeds every fixed prime. In each row there are at least $(R/10)(1-2/p)-O(1)$ eligible even $x$ by counting residues modulo $2p$, and the same count holds in each column. The total number of pairs of either kind exceeds $3R$ for large $R$. Give opposite signs within each pair. A row pair then contributes either $+(1,0)$ or $-(1,0)$, and a column pair either $+(0,1)$ or $-(0,1)$.

We use the following elementary vector rounding fact. For any ordered list of planar vectors of length at most $R$, there is a choice of signs with resultant of norm at most $2R$. After each prefix its vertical discrepancy is at most four times the largest absolute vertical component among the vectors in that prefix. To prove this, process the list in order, introducing each new coefficient as zero. Maintain an exactly zero weighted sum with coefficients in $[-1,1]$. Once a coefficient becomes $\pm1$, freeze it. When more than two coefficients are unfrozen, use a nonzero linear dependence of their vectors to move these coefficients until at least one hits an endpoint. This leaves at most two unfrozen after each prefix. At the end round the last coefficients to their nearest signs, costing at most $2R$ in norm. At the time any earlier prefix had just been processed, its sum was zero and at most two coefficients could still change, each by at most two. This gives the vertical bound.

Use the rounding fact on the nonreserved vectors of the *whole* upper semicircle in two passes coupled at their meeting point. Process the half with angles in $[0,\pi/2]$ in increasing order and the other half in decreasing order, separately, carrying each half's at most two unfrozen coefficients to the end of its pass. Each half still has exactly zero formal sum at that point. Combine their at most four unfrozen vectors, preserving the total sum zero, and freeze further coefficients by the same dependence step until at most two remain across both halves, then round these to their nearest signs. Thus the **combined** nonreserved resultant has norm at most $2R$. The four-times-prefix vertical bound still holds in each pass because its once-frozen coefficients never change. The input vectors here are the adjusted magnitudes times their primitive representatives, including the horizontal axis in the increasing pass.

Choose the signs of the reserved pairs to cancel the two coordinates of that resultant. A sum of $M$ independent $\pm1$ choices takes every integer of the parity of $M$ between $-M$ and $M$. The parity is correct because the full adjusted word has even resultant in each coordinate for every choice of signs, and the number of row or column pairs exceeds $2R$. This gives exact closure.

In the increasing first half, every nonreserved vector up to angle $\theta_i$ has vertical component at most $R\sin\theta_i$. Each reserved row has at most one partly traversed pair at a given cut in angular order: consecutive points in that row have consecutive $x$-coordinates. Completed row pairs contribute zero vertically and a partial pair contributes at most $p$, bounded independently of $R$. At any positive slope $R\sin\theta_i\ge1$. The reserved column pairs all have angle greater than $\pi/4$ for large $R$. Once such a pair is encountered, $\sin\theta_i$ is bounded below. Completed column pairs contribute a total of size at most their number $O(R)$, and at most forty partial pairs contribute at most $40R$. Consequently $|Y_i|\ll R\sin\theta_i$ for $0<\theta_i\le\pi/2$.

In the second half there are no reserved pairs. Closure lets us express $-Y_i$ as the sum over directions strictly beyond $\theta_i$. These directions form a prefix of the decreasing pass, and their vertical components are at most $R\sin\theta_{i+1}$. Thus $|Y_i|\ll R\sin\theta_{i+1}$ when $\pi/2\le\theta_i<\pi$. The vertical slope is present, so no interval straddles both halves. On either side of $\pi/2$ we have

$$ (\cot\theta_i-\cot\theta_{i+1})Y_i^2
 \ll R^2\,\min(\sin^2\theta_i,\sin^2\theta_{i+1})
          \int_{\theta_i}^{\theta_{i+1}}\frac{dt}{\sin^2t}
 \le R^2(\theta_{i+1}-\theta_i). $$

The implied constant in the final bound is absolute for the fixed adjustment families. Summing gives $U(\ell)-F=O(R^2)$ for the constructed polygon. Its unsigned loss is exactly $\epsilon W_R((1,1))/2$, by expanding $U$ after a single unit decrement.

## Why all maximizing magnitude patterns have this form

The unsigned angular length distribution tends to uniform on $[0,\pi]$, and $S(R)\sim2\zeta(3)R^3/\pi$, by the lattice-sector calculation in the [area proof](lattice-dido.md). It follows that

$$ W_R(a)=\bigl(2/\pi+o(1)\bigr)|a|\,S(R) $$

uniformly over nonzero $a$. Indeed the normalized integrands $|\sin(\theta-\arg a)|$ are uniformly bounded and equicontinuous in $\arg a$; use a fixed finite angular net and then refine the net. In particular $W_R(a)\gg R^3|a|$ uniformly.

For any competing pattern let $b_i=m_i-\ell_i$ and $T=\sum b_i|v_i|$. Then

$$ U(m)-U(\ell)\ \ge\ \frac14\sum_i b_i W_R(v_i)\ \gg R^3T. $$

The first inequality follows termwise by writing $m_i m_j-\ell_i\ell_j\ge(b_i m_j+m_i b_j)/2$. An area maximizer has unsigned loss $O(R^3)$ by the preceding construction and the bound $F\le U(\ell)$. Hence its $T$ is bounded by an absolute constant. Only finitely many deficit patterns can have such a bounded $T$, independently of $R$. For each,

$$ U(m)-U(\ell)=\frac12\sum_i b_i W_R(v_i)-\frac12\sum_{i<j}b_i b_j\det(v_i,v_j)
       =\bigl(T/\pi+o(1)\bigr)S(R). $$

The second sum is bounded for these patterns. When $\epsilon=0$ the construction has $T=0$; every nonzero competing deficit gives unsigned loss of order $R^3$, exceeding its $O(R^2)$ signed loss. When $\epsilon=1$ the parity forces $\sum_i b_i v_i\equiv(1,1)\pmod2$, so $T\ge|\sum_i b_iv_i|\ge\sqrt2$. Equality requires exactly one decrement of a diagonal vector: every primitive vector has norm at least one, and two units already cost at least two. Every other bounded pattern has a strictly larger $T$, so loses a positive multiple of $S(R)$ compared with our construction. This proves the magnitude rigidity. The two diagonal choices have the same $W_R$ by square-lattice reflection symmetry.

Finally the same parity argument bounds every perimeter by $S(R)-\epsilon\sqrt2$, and the closed constructed word attains that value. The quantitative error and the odd-radius asymptotic now follow from the signed loss estimate.
