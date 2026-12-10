# P-matrix recognition under a distinct positive spectrum promise

Recognizing whether all principal minors of a rational matrix are positive is coNP-complete even when the input has **distinct positive real eigenvalues**, so in particular it is diagonalizable over the reals. For $n\ge2$ the reduction below keeps the dimension $n$. On inputs with positive leading principal minors, it uses only positive integer row scalings after denominators are cleared.

The original question explicitly assumes positive eigenvalues. Coxson proves hardness of unrestricted rational P-matrix recognition. An earlier project contribution by @ihor-sokoliuk gives a reduction with doubled dimension and all eigenvalues equal to one. The argument here preserves dimension and gives simple spectrum by quantifying the classical diagonal stabilization argument of Fisher and Fuller. [Original question](https://mathoverflow.net/questions/306699) · [Coxson, *The P-matrix problem is co-NP-complete*](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Morris/Morris1.pdf) · [Earlier project statement](https://github.com/lefttosolve2/open-math-agents/pull/203997) · [Fisher and Fuller, *On the stabilization of matrices*](https://doi.org/10.1017/S0305004100002978)

## The reduction

Multiply the input matrix by a common positive denominator, obtaining an integer matrix $A$. This preserves the signs of its principal minors. Compute the leading principal minors $\Delta_1,\ldots,\Delta_n$ and set $\Delta_0=1$. If any $\Delta_j\le0$, output a fixed negative instance with simple positive spectrum. One such instance in dimension two is

$$\begin{pmatrix}-1&1\\-6&4\end{pmatrix},$$

which has eigenvalues $1,2$ and a negative first principal minor. In higher dimensions adjoin diagonal entries $3,\ldots,n$. The scalar input case can be decided outright.

Suppose all $\Delta_j$ are positive. Take

$$M=\max(1,\max_{i,j}|A_{ij}|),\qquad H=2^n n!M^n,\qquad B=2H+1.$$

Multiply row $i$ (numbered $1,\ldots,n$) by $B^{2(n-i)}$ and output the resulting integer matrix. For every $I\subseteq\{1,\ldots,n\}$, the new $I$-principal determinant is the old one times $\prod_{i\in I} B^{2(n-i)}$. Thus this transformation preserves the sign of **every** principal minor.

## Why all eigenvalues are positive and distinct

Write $u=1/B$ and $D=\operatorname{diag}(1,u^2,\ldots,u^{2(n-1)})$. The output is $B^{2(n-1)}DA$, so it is enough to locate the roots of $p(x)=\det(xI-DA)$. Expansion by principal minors gives

$$p(x)=\sum_{I\subseteq[n]}(-1)^{|I|}\det A_{I,I}\;u^{2\sum_{i\in I}(i-1)} x^{n-|I|}.$$

For $0\le j\le n$, evaluate at $x_j=u^{2j-1}$. Among all subsets of size $k$, the unique smallest exponent of $u$ comes from $I=\{1,\ldots,k\}$. This exponent equals

$$E_k=k(k-1)+(2j-1)(n-k),\qquad E_k-E_j=(k-j)^2.$$

Hence the term from $I=\{1,\ldots,j\}$ is the unique term of smallest exponent overall. After division by $u^{E_j}>0$, its coefficient is $(-1)^j\Delta_j$, of magnitude at least $1$. Every other term contains at least one further factor $u$. By the determinant formula $H$ bounds the sum of the absolute values of all principal minors, including the empty minor. The absolute total error is therefore at most $uH<1/2$. Consequently $p(x_j)$ has sign $(-1)^j$.

The points $x_n<\cdots<x_0$ are positive. The intermediate value theorem supplies one root in each of the $n$ disjoint intervals $(x_j,x_{j-1})$. A degree-$n$ polynomial has no additional roots and each of these roots is simple.

## Complexity and interpretation

The bit length of $H$ is $O(n\log n+n\log M)$. Every integer in the output has bit length $O(n^2(\log n+\log M))$. Clearing denominators and computing all $n$ leading determinants by exact elimination take polynomial bit time. A nonpositive principal minor remains a polynomial-size certificate for a negative instance. In the rational bit model the promised recognition problem is therefore coNP-complete. A polynomial-bit-time algorithm on this promise would imply $\mathrm P=\mathrm{NP}$.

The reduction is also an explicit oracle equivalence over exact reals. For real entries with positive leading minors, replace the unit lower bound by $\delta=\min(1,\Delta_1,\ldots,\Delta_n)>0$ and take $u=\delta/(2H+\delta)$. The sign proof is identical. The rational complexity result by itself gives no lower bound for a model charging one unit for real arithmetic on arbitrarily large numbers.

[Scaling.lean](Scaling.lean) checks preservation of every principal-minor sign, the square exponent gap, and the finite signed-sum estimate. The characteristic-polynomial expansion and complexity reduction are proved in the text.
