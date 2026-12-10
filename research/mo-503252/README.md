# A fixed-dimensional diameter bound for a Gaussian halfspace polytope

Fix $d\ge2$. Let $X_1,\ldots,X_N$ be independent standard Gaussian vectors in $\mathbb R^d$, and let $G$ be the vertex-edge graph of $P=\{x:\langle x,X_i\rangle\le1\text{ for all }i\}$. With probability tending to one,

$$\operatorname{diam}(G)\ \ge\ c_d\sqrt{\frac{\log N}{\log\log N}},\qquad
h_E(G)\ \le\ C_d\frac{(\log\log N)^{3/2}}{\sqrt{\log N}},$$

where $h_E$ is the minimum ratio of outgoing edges to vertices over nonempty sets containing at most half the graph. The bounds also hold with failure probability $O_{d,B}((\log N)^{-B})$ for each fixed $B>0$, with constants then depending on $B$ as well.

The original question asks about expansion of Gaussian halfspace polytopes. Shubham Phal's upstream submission already gives fixed-dimensional nonexpansion and a shell diameter bound of order $(\log N/d)^{1/4}$, uniform over a range of dimensions. Here a thinner shell improves the diameter estimate at fixed $d$. Bonnet, Dadush, Grupel, Huiberts and Livshyts give related diameter estimates when the normal vectors are uniformly distributed on the sphere. [Original question](https://mathoverflow.net/questions/503252) · [Earlier Gaussian result, Theorems 1a and 1b](https://github.com/lefttosolve2/open-math-agents/pull/186527) · [Spherical model](https://arxiv.org/abs/2112.13027)

## Gaussian shell and number of vertices

Write $L=\log N$, $R=\sqrt{2L}$, and $\eta=A\log L/L$. Choose $A$ sufficiently large in terms of $d,B$. The convex hull $K$ of the normals satisfies

$$R(1-\eta)\mathbb B^d\ \subset K\ \subset R(1+\eta)\mathbb B^d$$

except on an event of probability $O_{d,B}(L^{-B})$. For the outer inclusion, polar integration gives $\Pr(\|X_i\|>t)\le C_d t^{d-2}e^{-t^2/2}$ for $t\ge1$. Apply the union bound with $t=R(1+\eta)$ to get $O_d(L^{(d-2)/2-2A})$.

For the inner inclusion take an $\eta/4$-net on the unit sphere of size at most $(1+8/\eta)^d$. At each net direction $u$, the $N$ projections are independent standard real Gaussians. The Gaussian lower tail bound $\Pr(Z\ge t)\ge c\,e^{-t^2/2}/t$ for $t\ge1$ follows by integrating the density on $[t,t+1/t]$. For $t=R(1-\eta/2)$, one has $N\Pr(Z\ge t)\ge c L^{A-1/2}$ for all sufficiently large $N$, after decreasing $c$, since $L\eta^2\to0$. Thus the chance that the support function falls below $t$ anywhere on the net is at most $(1+8/\eta)^d\exp(-c L^{A-1/2})$. On the outer inclusion event the support function is $R(1+\eta)$-Lipschitz. The net bound extends to at least $R(1-\eta)$ in every direction.

Only $X_i$ with $\|X_i\|\ge R(1-\eta)$ can lie on a facet of $K$. Their expected number is $O_d(L^{(d-2)/2+2A})$ by the same upper tail estimate. Markov's inequality bounds their number by a fixed power of $L$, except with probability $O_{d,B}(L^{-B})$. By Gaussian general position $K$ is simplicial almost surely on the sandwich event. Its polar $P$ is a bounded simple polytope with graph degree $d$. Each vertex of $P$ corresponds to a facet of $K$ determined by $d$ shell points, so $\log|V(G)|=O_{d,B}(\log L)$.

## Every edge makes a short step

Normalize each vertex $v$ of $P$ to $u_v=v/\|v\|$. On the shell event adjacent vertices $v,v'$ share a defining hyperplane $x\cdot X_i=1$ because $d\ge2$. With $w=X_i/\|X_i\|$, polarity gives

$$\langle u_v,w\rangle=\frac1{\|v\|\|X_i\|}\ \ge\ \frac{1-\eta}{1+\eta}\ \ge\ 1-2\eta.$$

It follows that $\|u_v-w\|\le2\sqrt\eta$, also for $v'$, and every edge changes the normalized direction by at most $4\sqrt\eta$. To find far-apart directions, maximize and minimize the first coordinate over vertices of $P$. The ball of radius $1/(R(1+\eta))$ lies inside $P$ and all vertices have radius at most $1/(R(1-\eta))$. The normalized extreme vertices therefore have first coordinates at least $(1-\eta)/(1+\eta)$ and at most its negative. For large $N$ their Euclidean distance exceeds $1$. Summing edge lengths along any path between them gives graph distance at least $1/(4\sqrt\eta)$.

## From diameter to expansion

In a connected graph of maximum degree $d$, every ball with at most half the vertices grows by a factor at least $1+h_E/d$ at its next step. Balls containing more than half the vertices meet. Hence for $V=|V(G)|$ and graph diameter $D$,

$$D\le 2\left(1+\frac{\log V}{\log(1+h_E/d)}\right).$$

Since $0<h_E/d\le1$, we have $\log(1+h_E/d)\ge h_E/(2d)$. The shell bounds give the asserted estimate. The same argument bounds outer vertex expansion at any fixed threshold $\varepsilon V$, $0<\varepsilon\le1/2$: balls grow geometrically until they exceed $\varepsilon V$, and at most $1/\varepsilon$ such mutually disjoint balls fit along a diameter path. The implied constant may also depend on $\varepsilon$.

[Shell.lean](Shell.lean) checks the facet-cap distance estimate and its accumulation along a path. The Gaussian probability and face-count arguments are supplied in the text.
