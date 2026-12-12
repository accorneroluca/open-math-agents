# A rank bound and an exact formula for quadratic Hurwitz matrices

Let $A$ be real Hurwitz, $S=(A+A^T)/2$, and $F_A(X)=\operatorname{tr}(P_X X)$ where $AP_X+P_XA^T=-X$. Write $C(A)=\max\{F_A(X):X\succeq0,\ \operatorname{tr}X=1\}$. This note extends the earlier two-dimensional formula to every matrix with quadratic minimal polynomial and bounds the rank needed for a general matrix. [Original question](https://mathoverflow.net/questions/286696) · [Earlier two-dimensional formula](https://github.com/accorneroluca/open-math-agents/blob/63d49b6aa887daf3682ebe24408f472f2a0354d2/research/mo-286696/Optimum.md)

## Rank in arbitrary dimension

Let $s_1,\ldots,s_n$ be the eigenvalues of $S$, with multiplicity, and put $N_+=\#\{(i,j):1\le i\le j\le n,\ s_i+s_j>0\}$. There is an optimizer of rank $r$ satisfying

$$\frac{r(r+1)}2-1\le N_+.$$

In particular there is a rank-one optimizer whenever $N_+\le1$, including a nondissipative case in which the sole positive eigenvalue of $S$ is dominated in magnitude by every negative eigenvalue, with no zero eigenvalue.

The invertible Lyapunov map on real symmetric matrices takes $P$ to $H=-AP-PA^T$. On this full space the objective is the quadratic form

$$F_A(H)=-2\operatorname{tr}(S P^2).$$

In an orthonormal eigenbasis of $S$, the coefficients of $P_{ii}^2$ and $P_{ij}^2$ ($i<j$) in this form are $-2s_i$ and $-2(s_i+s_j)$, respectively. Its negative index is exactly $N_+$. Take an optimizer of smallest rank and let $U$ be its range. Every trace-zero symmetric $H$ supported on $U$ permits feasible perturbations in both signs. The linear term in $F_A(X+tH)$ vanishes and $F_A(H)\le0$. If $H\ne0$ and $F_A(H)=0$, the objective is constant along the entire feasible interval. This interval has an endpoint at which the compression to $U$ loses rank, contradicting minimality. Thus $F_A$ is negative definite on the space of these $H$, of dimension $r(r+1)/2-1$, giving the bound.

## Orthogonal direct sums

For any real square Hurwitz blocks,

$$C(A_1\oplus\cdots\oplus A_m)=\max_i C(A_i).$$

Factor a feasible $X=V^TV$, with block columns $V_i$. The integral expression for the Lyapunov solution yields

$$F_A(X)^{1/2}
=\left\|\sum_i V_i e^{tA_i}V_i^T\right\|_{L^2(dt;\,\mathrm{Frob})}
\le \sum_i F_{A_i}(V_i^TV_i)^{1/2}
\le \sum_i \operatorname{tr}(V_i^TV_i)\sqrt{C(A_i)}.$$

The weights sum to one. An optimizer supported in a maximizing block gives equality in the resulting upper bound.

## Exact answer in all dimensions for quadratic minimal polynomial

Suppose the minimal polynomial of $A$ is $z^2-sz+d$. Its roots have negative real parts, so $s<0$ and $d>0$. Write $\ell=\lambda_{\min}(S)$. Then

$$ C(A)=\frac{d+\ell^2}{-2ds},$$

and a rank-one optimizer exists. For a scalar matrix $A=\lambda I$ the value is $-1/(2\lambda)$.

Here is an orthogonal decomposition that permits use of the two-dimensional result. Put $B=A-sI/2=T+K$ with $T$ symmetric and $K$ skew. Both $B^2$ and $(B^T)^2$ equal $cI$, with $c=s^2/4-d$. Consequently $TK+KT=0$ and $T^2+K^2=cI$. The map $K$ takes the $\lambda$-eigenspace of $T$ into the $-\lambda$-eigenspace, and $K^TK=(\lambda^2-c)I$ there. When $\lambda>0$ and $\lambda^2>c$, choose an orthonormal basis $e_j$ of that eigenspace and pair it with $Ke_j/\sqrt{\lambda^2-c}$. These vectors form an orthonormal basis of the opposite eigenspace, since $K^2=-(\lambda^2-c)I$ on both spaces. They give invariant two-dimensional orthogonal blocks. If $\lambda^2=c$, $K$ vanishes on the eigenspace and its opposite, which split into lines. On the zero eigenspace of $T$, $K$ is skew and splits orthogonally into planes of rotation or zero lines. This exhausts the decomposition.

Each genuine two-dimensional block has trace $s$, determinant $d$, and symmetric-part eigenvalues $s/2\pm\lambda$ for some $\lambda\ge0$. The earlier two-dimensional result gives its value $(d+(s/2-\lambda)^2)/(-2ds)$, increasing in $\lambda$. If there are real roots, call them $r_-\le r_+<0$. Each line has value at most $-1/(2r_+)=(d+r_-^2)/(-2ds)$. Every genuine plane in this case has $s/2-\lambda\le r_-$, since $\lambda^2\ge c$. Thus if a plane occurs, a plane with the smallest symmetric eigenvalue $\ell$ attains the claimed value. If only lines occur, both distinct roots occur by minimality, and their maximum has the same formula with $\ell=r_-$. With nonreal roots there are only planes. The direct-sum identity proves the assertion in each case.

The separate real four-dimensional shear-and-rotation example has symmetric eigenvalues $1,1,-3,-3$. Its value of $N_+$ is three, giving a minimal-rank upper bound of two. Its unique optimizer has precisely this rank. [Four-dimensional example](MixedOptimum.md)
