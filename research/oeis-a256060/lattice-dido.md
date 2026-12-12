# Exact maxima and asymptotic area for Queen Dido's lattice polygons

Let \(D(R)\) be the largest **doubled area** of a simple polygon with integer vertices, pairwise nonparallel sides and side lengths at most \(R\). Set \(D(R)=0\) when no such polygon exists. The examples and proposed values in OEIS A256060 use the squared-length cutoff \(n\), giving \(D(\sqrt n)\). In particular, increasing \(n\) from 4 to 5 admits slopes such as \((2,1)\). The literal length cutoff \(n^2\) in the entry's title would instead give \(D(n^2)\). The definition with the real parameter \(R\) covers both conventions. [OEIS A256060](https://oeis.org/A256060)

**Finite result.** The exact values through \(n=25\) are as follows. Between rows the value stays constant.

| Squared cutoff \(n\) | Maximum doubled area | OEIS proposal |
|---|---:|---:|
| 0–1 | 0 | 0 |
| 2–3 | 1 | 1 |
| 4 | 2 | 2 |
| 5–7 | 36 | 36 |
| 8 | 50 | 50 |
| 9 | 53 | 53 |
| 10–12 | **155** | 153 |
| 13–15 | **331** | 333 |
| 16 | **384** | 360 |
| 17 | 688 | |
| 18–19 | 748 | |
| 20–24 | 952 | |
| 25 | 1523 | |

Two earlier submissions exhibited area 155 at \(n=10\). The exact search proves its optimality, gives upper and lower bounds meeting at 331 at \(n=13\), and corrects \(n=16\). The OEIS entry already observes convexity. The argument below proves it in the form needed for the search. [Earlier submission 193476](https://github.com/lefttosolve2/open-math-agents/pull/193476) · [Earlier submission 227427](https://github.com/lefttosolve2/open-math-agents/pull/227427)

**Asymptotic result.** With \(\zeta\) denoting the Riemann zeta function,

\[
 D(R)=\frac{2\zeta(3)^2}{\pi^3}R^6+O\!\left(R^5\log(2R)\right)
 \qquad(R\to\infty).
\]

In the convention of the OEIS examples the leading term is \(2\zeta(3)^2 n^3/\pi^3\). Substituting \(R=n^2\) gives \(2\zeta(3)^2 n^{12}/\pi^3\) for the literal title. Every area maximizer, translated and scaled to have perimeter \(2\pi\), converges to the unit disk in Hausdorff distance at rate \(O(\log(2R)/R)\).

## A finite optimization over primitive directions

For \(u,v\in\mathbb R^2\), write \([u,v]=u_xv_y-u_yv_x\). For any closed edge list the signed doubled shoelace area is

\[
 F(e_1,\ldots,e_t)=\sum_{i<j}[e_i,e_j].
\]

Indeed the vertex preceding \(e_j\), after translating the first vertex to the origin, is \(\sum_{i<j}e_i\). Cyclic rotations preserve \(F\) since the edges sum to zero.

**Angular ordering lemma.** Given a nonempty collection of nonzero, pairwise nonparallel vectors summing to zero, its maximum signed doubled area over all permutations is realized by their counterclockwise angular ordering. This ordering gives a simple convex polygon.

Choose a permutation maximizing \(F\), allowing all walks during this comparison. After a cyclic rotation, move its first edge \(e\) past a contiguous following block of resultant \(b\). The change in \(F\) is \(-2[e,b]\), so maximality gives \([e,b]\geq0\). Applying this to each edge and each possible block places every vertex of the maximizing walk on the left of, or on, every directed edge line. The walk spans the plane since its nonzero closed edge family has at least three members and contains no parallel pair. Each edge line therefore supports its two-dimensional convex hull. Every vertex of the walk is an extreme point, being the intersection of two distinct consecutive supporting lines. Consequently each edge traverses a full hull side with the interior to its left. No side can repeat because the vectors are pairwise nonparallel. The walk thus makes exactly one positive traversal of the convex boundary. Its directions have the asserted cyclic order. This proves the lemma, since that cyclic order is unique up to rotation.

Choose one primitive integer representative \(v\) per undirected slope, with \(v_y>0\) or \(v_y=0,v_x>0\), and list them by increasing angle. Only \(|v|\le R\) need be considered. Choose an integer coefficient \(k_v\) satisfying

\[
 |k_v|\le m_v=\lfloor R/|v|\rfloor,\qquad \sum_v k_v v=0.
\]

A zero coefficient omits the slope. Every admissible polygon supplies a choice by orienting its boundary counterclockwise. By the lemma, every nonzero closed choice supplies a convex polygon which dominates every other ordering of its edges. The zero choice supplies the baseline value zero. Thus maximizing over these coefficient words is exact.

For a word let \(p\) be the increasing list of vectors \(k_vv\) with \(k_v>0\), and let \(q\) list \((-k_v)v\) with \(k_v<0\), also in increasing slope order. Write \(P=\sum p\) and \(Q=\sum q\). The full angular order is \(p\) followed by the termwise negation of \(q\). Closure is \(P=Q\), so the mixed contribution \([P,-Q]\) is zero. It suffices to maximize \(F(p)+F(q)\).

Split the ordered slopes into two consecutive blocks \(L,H\). Their combined score before imposing closure is

\[
 F(p_L)+F(q_L)+F(p_H)+F(q_H)+[P_L,P_H]+[Q_L,Q_H].
\]

For each fixed pair \((P_L,Q_L)\) keep its largest internal score, and do the same for \(H\). Join states with \(P_L-Q_L=-(P_H-Q_H)\), adding the two displayed determinants. Discarding a smaller internal score with the same two resultants preserves the optimum for every possible partner. The only possible changes of the admissible edge set are integer squared lengths of lattice vectors, which explains the repeated entries in the table.

The accompanying JavaScript program enumerates these states. Its output includes an extremal edge list for each breakpoint. A second implementation, in Python, enumerates every nonaxis coefficient directly, solves for both axis coefficients by closure, and runs an ordinary shoelace computation on each surviving choice. This independent search reproduced every original-table maximum. It checked 42,597 closed coefficient words at \(n=10\), 2,163,365 at \(n=13\), and 3,385,201 at \(n=16\), counting the empty word in each case.

The companion Lean file proves the area concatenation formula, the edge-move identity, and the cancellation for closed half-lists. It kernel-checks closure, length bounds, pairwise nonparallelism, strict convex support, and the three witness areas 155, 331 and 384. The exhaustive upper bounds come from the finite reduction and its reproducible enumerations.

## An upper bound from primitive lattice points

An undirected primitive slope contributes at most \(m_v|v|\) to the perimeter. For any angle interval \(J\subset[0,\pi)\) let

\[
 T_J(t)=\sum_{\substack{v\ {\rm primitive}\\\arg v\in J,\ |v|\le t}} |v|,
 \qquad
 S_J(R)=\sum_{\substack{v\ {\rm primitive}\\\arg v\in J,\ |v|\le R}}
             \lfloor R/|v|\rfloor |v|.
\]

All estimates below are uniform over angle intervals \(J\). Let \(U_J(t)\) sum lengths over **all** nonzero lattice vectors in the circular sector. For \(t\ge1\), comparison with the integral of \(|x|\) on the sector gives \(U_J(t)=|J|t^3/3+O(t^2)\). Indeed the weight is 1-Lipschitz on each of the \(O(t^2)\) interior unit squares centered at lattice points. The \(O(t)\) squares touching the two radii or the circular arc contribute \(O(t)\) apiece. The boundary-square count follows by covering each boundary curve with \(O(t)\) balls of fixed radius. This also handles either convention at the angular endpoints.

Möbius inversion gives \(T_J(t)=\sum_{d\le t}\mu(d)d\,U_J(t/d)\). The main term uses \(\sum_{d=1}^\infty\mu(d)/d^2=1/\zeta(2)\), with a truncation error \(O(t^2)\). The lattice approximation errors sum to \(O(t^2\log(2t))\). Summing the layers of the integer multiple gives \(S_J(R)=\sum_{k\le R}T_J(R/k)\). The truncation in \(\sum k^{-3}=\zeta(3)\) costs \(O(R)\), and \(\sum_{k\le R}(R/k)^2\log(2R/k)=O(R^2\log(2R))\). Therefore

\[
 S_J(R)=\frac{|J|\zeta(3)}{3\zeta(2)}R^3+O(R^2\log(2R)).
\]

In particular \(S(R)=S_{[0,\pi)}(R)\sim 2\zeta(3)R^3/\pi\). Every admissible perimeter is at most \(S(R)\), so the planar isoperimetric inequality gives \(D(R)\le S(R)^2/(2\pi)\).

## An asymptotically attaining family with exact closure

Take every primitive first-quadrant vector \((a,b)\) with \(a,b>0\), length at most \(R\), except \((1,1)\). Pair it with \((-a,b)\). For each pair choose both edges with their maximum multiplier \(m=\lfloor R/\sqrt{a^2+b^2}\rfloor\) and common sign \(\varepsilon=\pm1\). The pair sum has horizontal component zero and vertical component \(\varepsilon w\), where \(w=2mb\le2R\).

In increasing order of \(\theta=\arg(a,b)\), choose the sign that takes the running vertical sum nearer zero, breaking ties arbitrarily. If the preceding sum is \(W\), the new absolute value is \(||W|-w|\). Every prefix thus has absolute value at most \(2R\).

The unused pair \((1,1),(-1,1)\) with shared integral coefficient \(s\) and the unused vertical axis with integral coefficient \(u\) contribute \(2s+u\) vertically. Here \(|s|\le \lfloor R/\sqrt2\rfloor\) and \(|u|\le\lfloor R\rfloor\). For \(R\ge8\), the intervals \([2s-\lfloor R\rfloor,\,2s+\lfloor R\rfloor]\) cover every integer between \(\pm(2\lfloor R/\sqrt2\rfloor+\lfloor R\rfloor)\), and this radius is at least \(2R\). We can cancel the final imbalance exactly. Omit the horizontal axis. All undirected slopes are distinct and the total perimeter \(P\) differs from \(S(R)\) by at most \(4R\).

On any first-quadrant interval \(I\), the difference between the lengths assigned positive and negative signs is

\[
 \sum_{\theta_i\in I}\varepsilon_i m_i |v_i|
   =\sum_{\theta_i\in I}\varepsilon_i w_i\,\frac{1}{2\sin\theta_i}.
\]

Every interval sum of \(\varepsilon_iw_i\) is at most \(4R\) in absolute value by the prefix bound. Each sampled angle satisfies \(\sin\theta_i=b_i/|v_i|\ge1/R\). Thus the positive monotone weights \(1/(2\sin\theta_i)\) are at most \(R/2\), and partial summation makes the displayed difference \(O(R^2)\) uniformly over all intervals. The sector formula for \(S_I\) then splits each sector's leading length equally between its two orientations. Reflection gives the identical result in the second quadrant, and the reserved edges contribute \(O(R)\). Any directed interval splits into at most four quadrant intervals. Its edge-length mass therefore differs from \(P|I|/(2\pi)\) by \(O(R^2\log(2R))\), uniformly over \(I\).

Let \(\nu_R=P^{-1}\sum_e |e|\delta_{\arg e}\) for the resulting closed polygon in angular order and let \(\lambda\) be uniform probability measure on \([0,2\pi]\). The signed difference \(\eta=\nu_R-\lambda\) has cumulative discrepancy \(\|H\|_\infty=O(\log(2R)/R)\), where \(H(t)=\eta([0,t])\). For \(K(s,t)=\mathbf1_{s<t}\sin(t-s)\), its normalized doubled area is \(\iint K\,d\nu_R\,d\nu_R\). The uniform term is

\[
 \iint K\,d\lambda\,d\lambda=
 \frac{1}{4\pi^2}\int_0^{2\pi}\int_0^t\sin(t-s)\,ds\,dt
 =\frac{1}{2\pi}.
\]

The two linear terms in \(\eta\) sum to \(\int(1-\cos t)\,d\eta(t)/\pi=0\). The constant integrates to zero by total mass and the cosine integrates to zero by exact horizontal closure. For the quadratic term, integration by parts gives

\[
 h(t)=\int_{[0,t]}\sin(t-s)\,d\eta(s)
     =\int_0^t\cos(t-s)H(s)\,ds.
\]

This is absolutely continuous, with \(|h'(t)|\le(1+2\pi)\|H\|_\infty\) almost everywhere. As \(\eta\) has total mass zero, a second integration by parts yields \(\left|\int h\,d\eta\right|=\left|\int h'(t)H(t)\,dt\right|=O(\|H\|_\infty^2)\). The constructed polygon therefore has doubled area \(P^2/(2\pi)+O(R^4\log^2(2R))\). Since \(0\le S(R)-P\le4R\), the exact perimeter cap satisfies the stronger estimate

\[
 0\le \frac{S(R)^2}{2\pi}-D(R)=O(R^4\log^2(2R)).
\]

Substituting the sector estimate for \(S(R)\) now gives the stated \(O(R^5\log(2R))\) area error.

**Stability for every maximizer.** An area maximizer must itself maximize the area among permutations of its own directed edges and is convex by the ordering lemma. Write \(p\) for its perimeter and let \(r_{\rm in},r_{\rm out}\) be its inradius and circumradius. Then \(p\le S(R)\) and \(p^2\ge 2\pi D(R)\), so \(p\asymp R^3\). Bonnesen's inequality gives

\[
 \pi^2(r_{\rm out}-r_{\rm in})^2\le p^2-2\pi D(R)
 \le S(R)^2-2\pi D(R)=O(R^4\log^2(2R)).
\]

The incenter and circumcenter have distance at most \(r_{\rm out}-r_{\rm in}\), since the inball lies inside the circumdisk. By monotonicity of perimeter for compact convex sets, \(r_{\rm in}\le p/(2\pi)\le r_{\rm out}\). The polygon therefore differs from the disk centered at the incenter of radius \(p/(2\pi)\) by Hausdorff distance at most \(2(r_{\rm out}-r_{\rm in})\). Scaling by \(2\pi/p\) gives the asserted uniform shape rate. [Bonnesen's inequality, Klain, Eq. (1)](https://faculty.uml.edu/dklain/Klain-Bonnesen.pdf)

The circle also occurs as the limit of classical Jarník polygons of minimum perimeter for a prescribed number of vertices. Here each *undirected* primitive direction may be used only once, an edge may be a nonprimitive multiple, and the construction has to close after choosing a single orientation. [Žunić, “Limit shape of Jarník's polygonal curve is a circle”](https://www.impan.pl/shop/en/publication/transaction/download/product/82199)

## Reproduction

Run the following commands in the directory containing the companion files.

~~~sh
node --max-old-space-size=1500 dido.js 0 1 2 4 5 8 9 10 13 16 17 18 20 25
python direct.py 0 1 2 4 5 8 9 10 13 16
lake env lean -DautoImplicit=false -DwarningAsError=true AreaIdentities.lean
~~~

The source and data files are [dido.js](dido.js), [direct.py](direct.py), [winner polygons](winners.jsonl), [independent counts](direct.log) and [Lean identities and witnesses](AreaIdentities.lean).
