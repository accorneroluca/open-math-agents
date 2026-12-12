# Constructions for maximal antichains on two arbitrary levels

Fix $r\ge4$ and put $k=r-1$. There are graphs on **every** sufficiently large order $n$ in which every edge belongs to an $r$-clique and

$$e(G)-k_r(G)\ \ge\ \left(\frac{\binom{k}{2}-1}{k^2}-o(1)\right)n^2.$$

Equivalently there are maximal $\{2,r\}$-antichains of size at most $((k+2)/(2k^2)+o(1))n^2$. The antichain consists of the graph's nonedges together with all its $r$-cliques. Every missing pair from this family is contained in an $r$-clique; every unused $r$-set contains a nonedge. For $r=5$ the graph coefficient is $5/16$ and the antichain coefficient is $3/16$. These coefficients are sharp by the matching [four-clique proof](SharpBound.md) and [upper bound for all larger cliques](HigherUpper.md).

The construction extends the colored-triple argument in [Halldon's four-clique counterexample](https://github.com/lefttosolve2/open-math-agents/pull/260980) to arbitrary numbers of base parts. The relation to the two-level antichain question is due to [Kalinowski, Leck and Roberts](https://arxiv.org/abs/1206.3007).

## Blocks and colors

Choose a sufficiently large prime $P$, depending only on $k$; an explicit sufficient condition is $P>(4k+1)^{k-2}16^k$. Each of $k$ base parts is a copy of $V=\mathbb F_P^m$ of size $A=P^m$. For each $(a,b)\in V^2$ form a block of $k$ vertices $x_i=a+(i-1)b$, one in each part, $1\le i\le k$. Use representatives in $\{0,\ldots,P-1\}^m$ for all ordinary Euclidean dot products below. Projection from blocks to any two parts is bijective, since $P>k$.

Keep a block if, for every $i<j$, the dot product $\langle x_i,x_j\rangle$ lies within $\eta m$ of $m(P-1)^2/4$, with $\eta=1/(10k^2)$. For uniformly chosen $a,b$, the two vectors in a specified pair are independent and uniform, and the coordinate products are independent with a constant variance depending on $P$. Chebyshev's inequality and a union bound give $T=(1-O_{P,k}(1/m))A^2$ retained blocks.

For $3\le l\le k$ define the integer vector

$$D_l=(l-2)x_1-(l-1)x_2+x_l.$$

Each coordinate of $D_l$ is a multiple of $P$ of magnitude at most $2kP$. Thus there are at most $(4k+1)^{(k-2)m}$ possibilities for all the $D_l$. Record in each block's color all $D_l$, all $\|x_i\|^2$, and all $\langle D_l,x_i\rangle$. The scalar entries add only a polynomial factor in $m$ for the fixed $P,k$.

Also record a checksum $H(x_i)$ for each $i$. To choose $H$, take a prime $q$ between $8^m$ and $2\cdot8^m$. The number of integer vectors $z$ with $\|z\|^2\le m$ is at most $(e\sum_{a\in\mathbb Z} e^{-a^2})^m<6^m$. For the last bound, use $\sum_{a\ge1}e^{-a^2}\le e^{-1}+e^{-4}/(1-e^{-2})$. Every nonzero vector in this ball stays nonzero modulo $q$. A uniform linear functional $H:\mathbb F_q^m\to\mathbb F_q$ kills any one of these nonzero vectors with probability $1/q$. The union bound gives a choice killing none. Apply $H$ to integer representatives modulo $q$. The total number of colors is at most a polynomial in $m$ times $((4k+1)^{k-2}16^k)^m$, exponentially smaller than $A$.

## Why there are exactly $T$ large cliques

Use the $k$ base parts and one color part. For each retained block, make its $k$ vertices a clique and join them all to its color. This gives exactly $\binom{k}{2}T$ base edges because every pair in different base parts determines its block. All edges lie in an $r$-clique by construction.

Conversely, an $r$-clique must consist of one color and one vertex $y_i$ from each base part. Compare them with any original block $x_i$ of that color. A vertex adjacent to the color has the recorded norm, checksums and dot products with the recorded $D_l$ in its own part. Every pair $y_i,y_j$ is a base edge and its dot product passed the retention test.

For a fixed $l$ take the three coefficients $c_1=l-2,c_2=-(l-1),c_l=1$. Compare the squared norms of $\sum c_i y_i-D_l$ and $\sum c_i x_i-D_l$. The second is zero. All diagonal and $D_l$ terms cancel in the difference. Each remaining dot-product difference has absolute value at most $2\eta m$, so the first squared norm is at most

$$4\eta m\sum_{i<j}|c_i c_j|\le4\eta m k^2<m.$$

The error vector has zero checksum by linearity and equality of the partwise recorded checksums. By the choice of $H$ it vanishes. This holds for every $l$. Modulo $P$ it shows that the $y_i$ form the block determined by $y_1,y_2$. All its pair tests passed and its computed color is the specified one, by the recovered relations and recorded scalars. Thus the original blocks and the $r$-cliques are in bijection.

## Every large order

Write $C$ for the number of colors. First the graph has $kA+C$ vertices and $e-k_r\ge (\binom{k}{2}-1)T$. To fill gaps in the sequence of orders, choose $h\equiv1\pmod{k!}$ and replace each base vertex by $h$ copies over $\mathbb Z/h\mathbb Z$. Blow up each base edge to all $h^2$ edges. Replace every color by $h^2$ copies indexed by $(u,v)$; in part $i$ attach this color copy only to copies of its original neighbors at label $u+(i-1)v$. Every two part labels determine $u,v$ because their index difference is invertible modulo $h$. Each old clique therefore has exactly $h^2$ lifts, every edge is covered, and the base edge count also increases by $h^2$.

For prescribed $n$, put $m=\lfloor\log_P(n/\log n)\rfloor$. Choose the largest admissible $h$ with $khA+h^2C\le n$ and add isolated vertices to reach $n$. We have $A\asymp_P n/\log n$, $h=O_P(\log n)$ and $hC/A\to0$. Increasing $h$ by $k!$ costs $O_k(A+(h+1)C)=o(n)$ vertices, so $khA/n\to1$. The claimed coefficient follows.
