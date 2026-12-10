# Common vertices of two polytopes given by inequalities

The [original question](https://mathoverflow.net/questions/332406) asks whether one can write out half-spaces for the convex hull of the common vertices of two nested polytopes in polynomial time. Even when both inputs have short explicit half-space descriptions, the output can require exponentially many rows in the dimension. The construction below uses only coefficients 0 and 1 in the input inequalities apart from coordinate lower bounds.

## The input

Work in dimension $2n$, with coordinates $x_{ib}$ indexed by $1\le i\le n$ and $b\in\{0,1\}$. Take $P_1=[0,1]^{2n}$. Define $P_2$ inside that cube by imposing

$$x_{ib}+x_{jc}\le 1\qquad (i<j,\;b,c\in\{0,1\}).$$

The two descriptions together use $O(n^2)$ inequalities. Every cube vertex that belongs to $P_2$ stays extreme in $P_2$, since a convex decomposition in $P_2$ would also be one in the cube. Its support must lie in a single coordinate pair, and every binary vector supported in one pair is feasible. Thus the hull $K$ of the common vertices is the convex hull of the union of the $n$ unit squares in these coordinate planes.

## The output

For nonnegative $x$, put $m_i=\max(x_{i0},x_{i1})$. Then $x\in K$ exactly when $\sum_i m_i\le 1$. The condition holds on each coordinate square and defines a convex set. Conversely, for $m_i>0$, divide the $i$th coordinate pair by $m_i$ and put zero in the other pairs. The resulting vector lies in the $i$th square. Combining these vectors with weights $m_i$ and giving the origin the remaining weight recovers $x$.

Equivalently, $K$ has the nonnegativity inequalities and the inequalities

$$\sum_i x_{i,s(i)}\le 1\qquad (s:\{1,\ldots,n\}\to\{0,1\}).$$

To see why **any** explicit half-space description requires at least $2^n$ rows, assume $n\ge1$ and dilate $K$ by $2n-1$. For each selector $s$, take $w_s$ equal to 2 on its selected coordinates and zero elsewhere. Its own transversal sums to $2n$, so $w_s$ lies outside the dilation. For two distinct selectors, every transversal of their midpoint sums to at most $2n-1$. Indeed, it contributes at most 2 in every pair and at most 1 in any pair where the selectors differ. Hence every such midpoint lies in the dilation.

Each outside witness must violate at least one row. A single row cannot exclude two witnesses, since it must contain their midpoint. There are $2^n$ witnesses and dilation preserves the minimum number of rows. This rules out polynomial total time in the input size for explicit half-space output, without any complexity assumption.

[The Lean proof](PairHull.lean) verifies the witness, midpoint, and counting argument for the displayed transversal description. The geometric identification with the nested input polytopes is proved above. The [pending project statement](https://github.com/lefttosolve2/open-math-agents/pull/159346) treats the vertex-list input formulation.
