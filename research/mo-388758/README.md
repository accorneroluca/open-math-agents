# A sparse obstruction to the proposed hypergraph expansion inequality

Harald Helfgott asked whether the probability-normalized multilinear inequality in [MO 388758](https://mathoverflow.net/questions/388758/expansion-in-hypergraphs) gives a useful analogue of graph expansion. For each fixed edge size $k\ge 3$, the inequality at $\epsilon=0$ already fails on every sufficiently large simple $k$-uniform regular hypergraph of bounded positive degree.

## The edge test

Let the hypergraph have $n>2k$ vertices and degree $d\ge 1$. Fix an edge $S$, put $a=k/(n-k)$, and set $f=1$ on $S$ and $f=-a$ off $S$. This function has mean zero and squared norm $a$ for uniform probability measure. Take every test function equal to $f$, so the ordering of vertices within each edge has no effect.

The contribution of $S$ is 1. At most $k(d-1)$ other edges meet $S$, and each of their contributions has magnitude at most $a$, since each uses at least one vertex outside $S$. The hypergraph has $nd/k$ edges in all, so the total magnitude of the contributions of disjoint edges is at most $(nd/k)a^k$. The edge sum is therefore at least

$$1-k(d-1)a-(nd/k)a^k.$$

The proposed upper bound for its absolute value at $\epsilon=0$ is $(nd/k)a^{k/2}$. For bounded $d$, the lower estimate tends to 1 while the upper estimate tends to 0. The same proof works whenever $d=o(n^{\min(1,k/2-1)})$. This rules out the suggested normalization for bounded-degree families and leaves the broader question about other notions of hypergraph expansion open.

## A connected example on 51 vertices

Take the vertices modulo 51 and the edges $\{i,i+1,i+2\}$. Each vertex is in three edges, and consecutive vertices share an edge. Take the function equal to 16 on $\{0,1,2\}$ and to $-1$ elsewhere. Its mean is zero, and its squared norm is $(3\cdot16^2+48)/51=16$. Exactly 1, 2, 2, and 46 edges meet the chosen triple in 3, 2, 1, and 0 vertices, respectively. Their products sum to

$$16^3-2\cdot16^2+2\cdot16-46=3570.$$

The proposed upper bound at $\epsilon=0$ is $51\cdot4^3=3264$. [The Lean certificate](CyclicHypergraph.lean) checks uniformity, degree, the two sums defining the norm and mean, the edge sum, and the strict inequality.

Helfgott separately discusses the relation between the diagonal and multilinear norms in [the follow-up question](https://mathoverflow.net/questions/388801/#comment990202_388801). The sparse obstruction above uses the same function in every argument.
