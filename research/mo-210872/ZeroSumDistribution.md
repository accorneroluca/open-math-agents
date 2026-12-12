# The fixed-dimension distribution of zero-sum index subsets

Let $X_1,\ldots,X_n$ be independent uniform integers in $[-L,L]$, and put $w=2L+1$. Let $Z$ count **nonempty subsets of indices** with zero sum. Thus repeated entries retain their labels. This matches the example $(-1,-1,1,1)$, for which the questioner confirmed the count five. Including the empty subset gives $Z+1$. [Igor Rivin’s question](https://mathoverflow.net/questions/210872) · [Clarification](https://mathoverflow.net/questions/210872#comment522623_210872)

For fixed $n$, every attainable value $j$ has a positive rational constant $v_j$ and an integer exponent $r_j$ such that

$$
\Pr(Z=j)=v_j w^{-r_j}+O_n(w^{-r_j-1}).
$$

The construction below computes **both numbers for every atom**, including exceptionally rare ones. It gives closed formulas for the entire family $j=2^r-1$ and the complete distribution through order $w^{-2}$. The previous project result gave an exact subset-family sieve and bounded $\Pr(Z\ge2)$ by $O_n(w^{-2})$. [Previous project proof](https://github.com/lefttosolve2/open-math-agents/pull/39855)

## All exponents and coefficients

Let $\mathcal B=\{0,1\}^n\setminus\{0\}$. Form the finite poset $\mathcal F$ of all rational subspaces spanned by subsets of $\mathcal B$, including the zero subspace. For $V\in\mathcal F$ write $h(V)=|\mathcal B\cap V|$, $r(V)=\dim V$, and $\Lambda_V=V^\perp\cap\mathbb Z^n$. Give $V^\perp$ volume measure under which a fundamental cell of $\Lambda_V$ has volume one. Let $v(V)$ be the resulting volume of $V^\perp\cap[-1/2,1/2]^n$; in dimension zero use volume one. Then

$$
r_j=\min_{V:\,h(V)=j}r(V),\qquad
v_j=\sum_{\substack{V:\,h(V)=j\\r(V)=r_j}}v(V).
$$

If no such $V$ exists, the probability is identically zero. Otherwise the coefficient is strictly positive, and $j$ occurs for every sufficiently large $L$.

To prove the formulas, attach to each integer vector $x$ the subspace $V_x=\operatorname{span}_{\mathbb Q}\{a\in\mathcal B:a\cdot x=0\}$. Every Boolean vector in this span also annihilates $x$, so $Z(x)=h(V_x)$. Let $N_V(L)$ count all grid points in $V^\perp\cap[-L,L]^n$, and $T_V(L)$ those with $V_x=V$. Then

$$
T_V(L)=N_V(L)-\sum_{W\supsetneq V}T_W(L),\qquad
\Pr(Z=j)=w^{-n}\sum_{h(V)=j}T_V(L).
$$

These are exact finite identities. For $d=n-r(V)$, rational Ehrhart theory gives $N_V(L)=v(V)w^d+O_n(w^{d-1})$. Indeed, the cell-dilation parameter is $L$, and scaling from $[-1,1]^n$ to $[-1/2,1/2]^n$ divides the leading coefficient by $2^d$. Replacing $2L$ by $w$ changes only lower orders. All strictly larger $W$ have smaller-dimensional orthogonal complements. Thus $T_V$ has the same leading term; at $d=0$ it is identically one. This proves the claimed law. It also shows that $w^n\Pr(Z=j)$ is an Ehrhart quasipolynomial in $L$, and the displayed recursion computes it. [Ehrhart’s theorem for rational polytopes](https://www.maths.ed.ac.uk/~v1ranick/papers/beckrobins2.pdf#page=91) · [Related arrangement counting by Beck and Zaslavsky](https://arxiv.org/abs/math/0309330)

The volumes in the answer are effective rational numbers. For $P=V^\perp\cap[-1,1]^n$, enumerate its vertices by adding $d$ independent cube-wall equations to equations for $V^\perp$. Take $b$ to be a common denominator for these vertices. The polytope $bP$ is integral in $\Lambda_V$, so $N_V(tb)$ is a polynomial in $t$. Taking its $d$-th finite difference gives

$$
v(V)=\frac{\sum_{t=0}^d(-1)^{d-t}\binom dt N_V(tb)}{d!(2b)^d}.
$$

## Atoms of size $2^r-1$

Project an $r$-dimensional $V$ onto $r$ pivot coordinates chosen to give an isomorphism. Its Boolean points project injectively into the $r$-cube, so $h(V)+1\le 2^r$. In particular $r_j\ge\lceil\log_2(j+1)\rceil$. If equality in the cube bound holds, every pivot-vector in $\{0,1\}^r$ occurs. Each original coordinate is a linear form in the pivot coordinates which is Boolean on that entire cube. Evaluating at the unit vectors shows its coefficients are zero or one; evaluating at pairs shows at most one coefficient is one. Hence the active coordinates split uniquely into $r$ disjoint nonempty blocks. Vectors in $V$ are constant on each of these blocks and zero elsewhere. Conversely every unordered family of disjoint nonempty blocks gives such a subspace. The general subspace–hypercube intersection problem was studied by Melo and Winter. [Prior work on cube sections](https://arxiv.org/abs/1712.01763)

Let $f_b$ denote the density of a sum of $b$ independent uniform random variables on $[-1/2,1/2]$, and $c_b=f_b(0)$; in particular $c_1=c_2=1$, $c_3=3/4$, $c_4=2/3$. For the subspace associated with disjoint blocks $B_1,\ldots,B_r$, the equations say exactly that the sum on each block vanishes. Independence therefore makes its leading coefficient $\prod_i c_{|B_i|}$. To see the single-block coefficient directly, extract the middle coefficient of $(1+u+\cdots+u^{w-1})^b$. Inclusion–exclusion gives, for fixed $b$ and large $w$,

$$
\Pr(X_1+\cdots+X_b=0)
=w^{-b}\sum_{0\le h<b/2}(-1)^h\binom bh
 \binom{(b/2-h)w+b/2-1}{b-1}
=c_b/w+O_b(w^{-3}).
$$

The binomial numerator factors symmetrically around $(b/2-h)w$, so the degree-$b-2$ term vanishes. The leading coefficient is $(b-1)!^{-1}\sum_{h<b/2}(-1)^h\binom bh(b/2-h)^{b-1}$, the central uniform-convolution density. The identity also covers $b=1$.

Thus for $1\le r\le n$,

$$
\Pr(Z=2^r-1)
=\frac{1}{w^r}
\sum_{\{B_1,\ldots,B_r\}}\prod_{i=1}^{r} c_{|B_i|}
+O_n(w^{-r-1}),
$$

where the sum ranges over unordered families of $r$ disjoint nonempty subsets of $[n]$. Only rank-$r$ subspaces can contribute to this leading coefficient. For $r=n$ the probability is exactly $w^{-n}$.

## The first four probabilities

Let $C$ and $E$ be the disjoint-block coefficients above for one and two blocks, respectively, taking an empty family sum as zero. For each triple of pairwise disjoint nonempty sets $U,V,W\subset[n]$, counted up to interchanging $U,V$, add

$$
\int_{\mathbb R} f_{|U|}(t)f_{|V|}(t)f_{|W|}(t)\,dt
$$

to a constant $D$. Then

$$
\begin{aligned}
\Pr(Z=0)&=1-C/w+(D+2E)/w^2+O_n(w^{-3}),\\
\Pr(Z=1)&=C/w-(2D+3E)/w^2+O_n(w^{-3}),\\
\Pr(Z=2)&=D/w^2+O_n(w^{-3}),\\
\Pr(Z=3)&=E/w^2+O_n(w^{-3}),\qquad
\Pr(Z\ge4)=O_n(w^{-3}).
\end{aligned}
$$

Indeed, two distinct nonzero Boolean vectors are independent. If their supports are disjoint or nested, their span contains three nonzero Boolean points and is one of the two-block spaces above. Otherwise their supports are $U\cup W$ and $V\cup W$ with $U,V,W$ all nonempty. For a linear combination to be Boolean its values $\alpha,\beta,\alpha+\beta$ must all be zero or one, leaving precisely the two original nonzero Boolean vectors. This also makes the triple unique up to interchanging $U,V$. The two vanishing conditions require the sums on $U$ and $V$ to equal the negative of the sum on $W$. Their section volume is the displayed integral: eliminate one coordinate in $U$ and one in $V$, keeping all other coordinates free. The eliminated coefficients are one, so this parametrization identifies the integer lattice with the full lattice of free coordinates. Integrating the three independent uniform-sum densities gives the formula. Finally $\mathbb EZ=C/w+O_n(w^{-3})$ by summing the single-block expansion over nonempty subsets. This identity and total probability give the two remaining lines.

For $n=4$ the nonempty-subset counts that can occur are $0,1,2,3,5,7,15$. In this order their exponents are $0,1,2,2,3,3,4$ and their coefficients are $1,41/3,51/2,24,15,10,1$. For example, exactly two zero sums has probability asymptotic to $51/(2w^2)$, whereas exactly five has probability asymptotic to $15/w^3$. The code implements the flat recurrence, the exact finite-difference volume formula and a separate direct enumeration of all index subsets for small $n,L$. [Reproducible calculation](subset_sum_law.py)
