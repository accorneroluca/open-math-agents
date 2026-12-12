# Sharp asymptotics for edges covered by larger cliques

For each fixed $r=k+1\ge5$, let $M_r(n)$ maximize $e(G)-k_r(G)$ over $n$-vertex simple graphs in which every edge belongs to an $r$-clique. With $b=\binom{k}{2}$,

$$M_r(n)=\left(\frac{b-1}{k^2}+o(1)\right)n^2.$$

The [construction](HigherCliques.md) gives the lower bound for every large order. Here is the matching upper bound. Combined with the separate [four-clique proof](SharpBound.md), it determines the minimum size of maximal $\{2,r\}$-antichains asymptotically for every $r\ge4$. For instance the minimum is $(3/16+o(1))n^2$ for $r=5$.

## A bound on the degrees inside one clique

For a nonempty simple graph $F$ with $j$ edges, put $f=\sum_v\sqrt{d_F(v)}$. Define $\nu>1$ by $\nu(\nu-1)=2j$. Then $f^2\ge2j\nu$.

To see this, give the positive-degree vertices probabilities $p_v=d_F(v)/(2j)$, put $H=-\sum p_v\log p_v$ and $N=(\sum\sqrt{p_v})^2$. The arithmetic–geometric mean inequality for the $2j$ numbers $p_up_v$ on oriented edges gives

$$2j\,e^{-2H}\le\sum_{uv\text{ oriented edge}}p_up_v\le1-\sum p_v^2.$$

Weighted arithmetic–geometric means also give $\sum p_v^2\ge e^{-H}$ and $\sum\sqrt{p_v}=\sum p_v p_v^{-1/2}\ge e^{H/2}$. Consequently $2j\le e^H(e^H-1)\le N(N-1)$ and $f^2=2jN\ge2j\nu$. Equality requires all pairs of distinct positive-degree vertices to be edges, and holds for a clique together with any number of isolated vertices.

Let

$$a=\frac{2(3k-2)}{k(k-1)^2},\qquad C=\frac{ab-1}{k^2}=\frac{2k-1}{k^2(k-1)},\qquad g(j)=\max(aj-1,0).$$

Call $F$ a star if all its edges have a common endpoint, allowing isolated vertices. For any nonempty proper edge set of $K_{k+1}$ let $t=k$ for stars and $t=k-1$ otherwise. We claim

$$t\,g(j)/f^2\le C. \tag{1}$$

For a nonstar with $aj>1$ the left member is bounded above by

$$ (k-1)\left(\frac{a}{2\nu}-\frac1{\nu^2(\nu-1)}\right).$$

Write $F(x)=a/(2x)-1/(x^2(x-1))$. Multiplying $F(k)-F(x)$ by $k^2(k-1)^2x^2(x-1)$ gives $(x-k)^2((2k-1)x+(k-1)^2)$. This proves the claimed maximum at $x=k$, with $(k-1)F(k)=C$. Equality requires a $K_k$ and one isolated vertex. For a star, $j\le k$ and $f=j+\sqrt j$. When $k\ge8$, $ak\le1$, so $g(j)=0$. For $k=4,5,6,7$ substitute $1\le j\le k$ and bound $\sqrt j$ below by $\lfloor\sqrt{100j}\rfloor/10$. The respective maxima of $k g(j)/(j+\sqrt j)^2$ are bounded above by $136/1000,61/1000,24/1000,5/1000$, each strictly less than $C$. A [short exact check](star_bounds.py) gives the rational comparisons.

## Edge assignments

Write $e=e(G), q=k_r(G)$. We may take $e-q\ge0$, hence $q=O(n^2)$. The graph removal lemma lets us delete $o(n^2)$ edges to make $G$ $K_r$-free. Also delete every edge in any $k$-clique belonging to at least $\sqrt n$ original $r$-cliques. There are at most $rq/\sqrt n$ such heavy $k$-cliques, so the resulting graph $G_0$ still has $e-o(n^2)$ edges. Its edge density satisfies $e/n^2\le b/k^2+o(1)$ by Turán's theorem.

Assign each edge of $G_0$ to one original $r$-clique $Q$ containing it. For each clique receiving assignments, its assigned graph $F_Q$ on the $r$ vertices has between one and $\binom r2-1$ edges. Use $j,f,g,t$ above for its parameters. If $F_Q$ is not a star, every $k$-vertex face of $Q$ contains an assigned edge, so all these faces are light. At most $O_k(\sqrt n)$ vertices see at least $k$ vertices of $Q$, since each such external vertex completes a face to an $r$-clique. If $F_Q$ is a star, at least one $k$-face contains an assigned edge and is light, so at most $O_k(\sqrt n)$ vertices see all $r$ vertices of $Q$. We have shown

$$\sum_{v\in Q}d_G(v)\le t n+O_k(\sqrt n)$$

in both cases. This accounts for exceptional completions regardless of how often the deleted edges were used.

Put $w_Q=(g/f)^2$. Cauchy–Schwarz at each vertex and then over vertices gives

$$\left(\sum_Q g\right)^2
=\left(\sum_v\sum_{Q\ni v}\sqrt{w_Q d_{F_Q}(v)}\right)^2
\le n\sum_Q w_Q\sum_{v\in Q}d_G(v).$$

Here $\sum_{Q\ni v} d_{F_Q}(v)\le d_G(v)$ because every retained edge has one owner. The right side is at most $n^2\sum_Q t w_Q+O_k(n^{7/2})$. The weights are bounded for fixed $k$ and there are $O(n^2)$ active cliques. By (1), $t w_Q\le C g$. Thus every limit point $z$ of $n^{-2}\sum_Q g$ satisfies $z^2\le Cz$, whence $\sum_Qg\le(C+o(1))n^2$. Finally, since there are at most $q$ active cliques and $0<a<1$,

$$e-q\le (1-a)e+\sum_Qg+o(n^2)
\le\left((1-a)\frac{b}{k^2}+C+o(1)\right)n^2
=\left(\frac{b-1}{k^2}+o(1)\right)n^2.$$

## Near equality

At a near maximum the positive coefficient $1-a$ forces $e/n^2\to b/k^2$, and hence $q/n^2\to1/k^2$. We also have $z\to C>0$. Each of the finitely many assigned profiles with $g>0$ except an assigned $K_k$ has strict inequality in (1). The Cauchy bound then forces only $o(n^2)$ occurrences of those profiles. A $K_k$ contributes $g(b)=ab-1$, so $(1/k^2+o(1))n^2$ cliques have this profile. These already account for all but $o(n^2)$ original $r$-cliques.

Turán stability splits the retained graph into $k$ nearly equal parts with $o(n^2)$ missing cross edges and internal edges. Removing $o(n)$ vertices ensures uniformly $o(n)$ missing cross neighbors at every surviving vertex. An internal edge between two surviving vertices would have $(1/k+o(1))n$ common neighbors in each of the $k-1$ other classes. All but $o(n^{k-1})$ transversal choices from these sets form a clique, by counting choices containing any missing cross edge. This would give $\Omega(n^{k-1})$ original $r$-cliques, incompatible with $q=O(n^2)$ for $k\ge4$. Thus every surviving edge is between parts. Almost every original $r$-clique consists of an assigned $K_k$ among these bulk vertices with one exceptional witness, because distinct assigned cliques use disjoint assigned edges and only $o(n^2)$ edges touch the exceptional set. The same bulk description holds for $r=4$ by a [separate stability argument](Stability.md).
