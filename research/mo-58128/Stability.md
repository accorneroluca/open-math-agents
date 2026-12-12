# Structure of nearly extremal four-clique covers

Let $G_n$ have $n$ vertices, let every edge lie in a four-clique, and assume $e(G_n)-k_4(G_n)=(2/9+o(1))n^2$. Then:

1. $e(G_n)=(1/3+o(1))n^2$ and $k_4(G_n)=(1/9+o(1))n^2$.
2. There is a set $X$ of $o(n)$ vertices such that $G_n-X$ is tripartite with each part of size $(1/3+o(1))n$. Only $o(n^2)$ edges between these parts are absent.
3. All but $o(n^2)$ four-cliques have exactly one vertex in $X$. Their other three vertices form a family of pairwise edge-disjoint triangles covering all but $o(n^2)$ edges between the three parts, after omitting at most $o(n^2)$ four-cliques.

The proof uses the notation and estimates of the [sharp upper bound](SharpBound.md). In particular $E_0$ is the edge set left by the two deletion steps; $u=|\mathcal Q|/n^2$ counts cliques receiving an assigned edge, $s=W/n^2$ is their normalized total weight, and $d(v)$ is the degree in the original graph. Write $\gamma=e/n^2$ and $\delta=k_4/n^2$.

## Equality in the upper bound

All losses in the upper argument are nonnegative apart from $o(1)$. More explicitly, define

$$D=\frac1{n^2}\sum_{Q\in\mathcal Q}
  \left(\sqrt{w_j}\sum_{v\in Q}\sqrt{k(Q,v)}-\sqrt{18}\,w_j\right)\ \ge0.$$

The Cauchy bound for the weighted degree sum divided by $n^3$ is at least $(\sqrt{18}s+D)^2$. Replacing this by $18s^2$ loses $2\sqrt{18}sD+D^2$. The square completion loses precisely $18(s-1/9)^2$. Replacing the sum of $2w_j$ by the affine lower bound loses $1/3$ for each clique with $j=1$, before normalization, and zero otherwise. Finally replacing $u$ by $\delta$ in the affine expression loses $(5/2)(\delta-u)$. The triangle lower bound, combined with the upper chain, makes the sum of all these normalized losses $o(1)$ at a near-extremum. Hence $s\to1/9$, $D\to0$, $\delta-u\to0$, and only $o(n^2)$ cliques have $j=1$.

For $j=2,4,5$ the finite degree-profile inequality is strict. For $j=3$ it is an equality only for an assigned triangle with degree list $(2,2,2,0)$: the other possibilities have lists $(3,1,1,1)$ and $(2,2,1,1)$. Since there are finitely many profiles and their weights are positive in these cases, $D\to0$ implies that all but $o(n^2)$ active cliques are assigned exactly a triangle. Thus $s=u+o(1)$ and $|E_0|/n^2=3u+o(1)$, proving the first assertion. Distinct assigned triangles have disjoint edge sets by construction.

## Three bulk classes and the exceptional vertices

The retained $K_4$-free graph has $(1/3+o(1))n^2$ edges. The Erdős–Simonovits stability theorem for Turán's theorem gives three nearly balanced parts with a total of $o(n^2)$ internal edges and missing cross edges. The same partition works in the original graph, since the total edit distance is $o(n^2)$. [Roberts and Scott, *Stability results for graphs with a critical edge*, Theorem 1.1](https://arxiv.org/abs/1610.08389)

Remove $o(n)$ vertices so that each remaining vertex misses $o(n)$ neighbors in the other parts, uniformly. For example, when there are at most $\eta_n n^2$ missing cross edges with $\eta_n\to0$, remove vertices missing more than $(\sqrt{\eta_n}+n^{-1/2})n$ such neighbors. Any surviving internal edge $uv$ in the first part has $(1/3+o(1))n$ common neighbors in each other part. All but $o(n^2)$ cross pairs between those two sets are edges, giving $(1/9+o(1))n^2$ four-cliques through $uv$. The same holds in the other parts. Each four-clique counts at most six times, so only $O(1)$ internal edges survive after the removal. Add their endpoints to the exceptional set $X$. This proves the asserted tripartite structure.

Every four-clique now meets $X$. Only $o(n^2)$ assigned triangles can touch $X$, since such triangles use distinct edges incident with $X$ and there are at most $n|X|$ such edges. Thus all but $o(n^2)$ cliques consist of a triangle between the three bulk parts and exactly one exceptional vertex. Their assigned triangles cover all but $o(n^2)$ bulk edges because $E_0$ omits only $o(n^2)$ original edges and the remaining exceptional assignments have bounded size.
