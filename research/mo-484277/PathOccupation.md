# Where near-extremal disk paths spend their length

Let $P_n$ be $n$ points in the closed unit disk $D$, and let $L(P_n)$ be their shortest open Hamilton path length. Write $\lambda_n$ for arclength along a chosen Hamilton path, counted with multiplicity. For every sequence satisfying $L(P_n)=H_n-o(\sqrt n)$, **every** choice of minimizing paths has

$$ \frac{1}{n}\sum_{p\in P_n}\delta_p\ \Longrightarrow\ \frac{dx}{\pi},
\qquad
\frac{\lambda_n}{\lambda_n(D)}\ \Longrightarrow\ \frac{dx}{\pi}. $$

The same conclusion holds when the chosen paths exceed the minimum by $o(\sqrt n)$. Thus choosing a point uniformly by distance traveled on any such path has normalized disk area as its limiting law. The empirical measures of the vertices already converge by the [prescribed-distribution theorem](PrescribedDistribution.md). Since the circle is closed and has area zero, the number of vertices on it is $o(n)$. More generally any boundary layer of width tending to zero contains $o(n)$ vertices and $o(\sqrt n)$ arclength.

## A local upper bound for length measures

Suppose the vertex measures converge to $\mu=f\,dx+\mu_s$, with $\mu_s$ singular, and $\lambda_n(D)=L(P_n)+o(\sqrt n)$. Let $\beta$ be the worst-case planar unit-square constant. For every nonnegative continuous $\varphi$ on $D$,

$$ \limsup_n\frac{1}{\sqrt n}\int_D\varphi\,d\lambda_n
\le \beta\int_D\varphi(x)\sqrt{f(x)}\,dx. $$

If $L(P_n)/\sqrt n\to\beta\int_D\sqrt f$, this yields the full weak convergence $\lambda_n/\sqrt n\Rightarrow\beta\sqrt f\,dx$. Indeed the masses then converge to the mass of the upper bound. Applying the inequality to $C-\varphi$ for $C\ge\|\varphi\|_\infty$ gives the matching lower bound. If $\int_D\sqrt f>0$, divide by the total mass to obtain the arclength probability measure.

**Proof.** Fix a square grid covering $D$, using only its finitely many relevant cells $Q_j$. A translated sequence of successively finer grids can be chosen so that all walls have $\mu$-mass zero and avoid every vertex in every $P_n$. No segment between two such vertices lies on a wall. Write $T_j$ for the shortest closed tour of $P_n\cap Q_j$, with value zero for an empty cell or singleton, and $a_j=\lambda_n(Q_j)$.

Closing the chosen path by an edge costs at most two. The [square patching inequality](PrescribedDistribution.md) gives $T_j\le a_j+C_j$, with $C_j$ depending only on the grid. In detail, the clipped closed path can be connected along the cell boundary, pairing successive boundary intersections to make all degrees even. This adds at most one and a half times the cell perimeter besides the closing edge. Conversely, joining the local tours by doubled connecting edges gives $L(P_n)\le\sum_j T_j+C$ with $C$ depending only on the number of cells. Put $\varepsilon_n=\lambda_n(D)-L(P_n)$. Since $\sum_j a_j=\lambda_n(D)$, it follows for each $j$ that

$$-C_j\le a_j-T_j\le C+\varepsilon_n+\sum_{i\ne j} C_i.$$

The number $m_j=|P_n\cap Q_j|$ satisfies $m_j/n\to\mu(Q_j)$. If $\mu(Q_j)>0$, the empirical probabilities of these restricted point sets converge to $\mu|_{Q_j}/\mu(Q_j)$. Apply the prescribed-distribution upper bound to these point sets and multiply by $\sqrt{m_j/n}$. Closing an open path has bounded cost, so

$$ \limsup_n T_j/\sqrt n\ \le\ \beta\int_{Q_j\cap D}\sqrt f\,dx. $$

For a zero-mass cell the same bound follows from $m_j=o(n)$ and the deterministic $O(\sqrt{m_j})$ disk tour bound. The preceding comparison gives the same inequality for $a_j/\sqrt n$. Multiply by $\sup_{Q_j\cap D}\varphi$, sum over the cells, and let the mesh tend to zero. Uniform continuity proves the claimed measure inequality.

For a near-maximal disk sequence, the prescribed-distribution theorem gives $f=1/\pi$ with no singular part and $L(P_n)/\sqrt n\to\beta\sqrt\pi$. This is precisely the equality case above. The boundary-layer conclusion follows by bounding each shrinking layer by a fixed closed layer and then sending the fixed width to zero.

## Relation to earlier theorems

Snyder and Steele's Theorem 1 establishes convergence of **vertex counts** to volume for exactly worst-case configurations in a cube. Chauffert, Ciuciu, Kahn and Weiss's Theorem III.1 gives almost-sure **arclength occupation** proportional to $p^{(d-1)/d}$ for independent samples from a density $p$, using localization of the traveling-salesman length. Here the point configurations are deterministic, the coefficient is the worst-case constant, and attainment of the deterministic density bound forces the length measure. [Snyder and Steele, Theorem 1](https://repository.upenn.edu/bitstreams/610c3871-e527-49e5-820f-43404641ba76/download) · [Chauffert et al., Theorem III.1](https://www.eurasip.org/Proceedings/Ext/SampTA2013/papers/p509-chauffert.pdf)
