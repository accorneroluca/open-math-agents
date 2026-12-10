# Exact leading mean of the smallest GOE eigenvalue gap

For the ensemble in the question, with matrix density proportional to $\exp(-n\operatorname{tr}H^2)$, put $s_n=\min_{i<n}(\lambda_{i+1}-\lambda_i)$ for increasingly ordered eigenvalues. Then

$$\mathbb E s_n\sim\sqrt\pi\,n^{-3/2}.$$

Measured in units of the ensemble's mean spacing over the full spectrum, the asymptotic is $(\sqrt\pi/2)n^{-1/2}$. The factor $n$ between the scales matters because the spectrum for the displayed matrix density has limiting support $[-1,1]$. The earlier formal statement submitted by @deepqntm asks for two-sided bounds in the mean-spacing units. [Original question](https://mathoverflow.net/questions/424831) · [Earlier formal statement](https://github.com/lefttosolve2/open-math-agents/pull/186816)

## From the gap distribution to its mean

Feng, Tian and Wei use the eigenvalue density proportional to $\exp(-\sum_i y_i^2/2)\prod_{i<j}|y_j-y_i|$. Thus their eigenvalues are $y_i=\sqrt{2n}\,\lambda_i$. By their Corollary 1, applied to the very smallest gap,

$$Y_n=2^{-3/2}n\min_{i<n}(y_{i+1}-y_i)=\tfrac12 n^{3/2}s_n$$

converges in distribution to $Y$ with survival function $\Pr(Y>t)=e^{-t^2}$ for $t\ge0$. [Feng, Tian and Wei, *Small gaps of GOE*, equations (5), (8) and Corollary 1](https://arxiv.org/abs/1901.01567)

Here is a tail argument that justifies taking expectations. On the ordered chamber the logarithm of the joint density is a negative quadratic plus $\sum_{i<j}\log(y_j-y_i)$, a concave function. Extend the density by zero outside the chamber. The event $Y_n>t$ imposes affine inequalities on $(y,t)$, so multiplying this density by the event indicator gives a jointly log-concave function. Integrating out $y$ shows that $S_n(t)=\Pr(Y_n>t)$ is log-concave on $[0,\infty)$. One can restrict to $t\ge0$ in this marginalization. Its joint integral is finite since the gap is bounded by the spectral range, which has finite Gaussian expectation in each fixed dimension. Also $S_n(0)=1$ and $S_n(t)>0$ at every finite $t$. [Prékopa's marginalization theorem, Saumard and Wellner, Theorem 3.3](https://doi.org/10.1214/14-SS107)

Since $S_n(2)\to e^{-4}$, for sufficiently large $n$ we have $\log S_n(2)\le-2$. Concavity along the segment from zero to $t\ge2$ gives $\log S_n(t)\le(t/2)\log S_n(2)\le-t$. On $[0,2]$ the survival function is at most one. Integrating the pointwise limit against this common exponential envelope gives $\mathbb EY_n\to\int_0^\infty e^{-t^2}\,dt=\sqrt\pi/2$. This gives the stated raw-gap equivalent. More generally, for every fixed $r>0$ the layer-cake formula and the same envelope give

$$\mathbb E s_n^r\sim 2^r\Gamma(1+r/2)n^{-3r/2}.$$

The [Lean certificate](GapTails.lean) checks the concave-slope bound, the common exponential envelope and the resulting convergence of the survival integrals. The GOE gap law and marginal log-concavity enter through the cited theorems.

## Mean-spacing units

Let $R_n=\lambda_n-\lambda_1$. Under this matrix scaling the diagonal entries have variance $1/(2n)$ and the off-diagonal entries $1/(4n)$, giving spectral edges $-1,1$. The GOE edge theorem gives $R_n\to2$ in probability. Its convergence in mean follows also from Gaussian concentration: as a function of independent standard normal coordinates the range is $O(n^{-1/2})$-Lipschitz by the Frobenius norm bound for each extremal eigenvalue. Thus the mean global spacing is $\mathbb E R_n/(n-1)\sim2/n$. Dividing the raw mean by this deterministic spacing gives the first stated normalized constant.

Using each sample's own average spacing gives the same leading answer. On $R_n\ge1$, the truncated reciprocal is bounded and tends to $1/2$ in probability. Uniform integrability of $n^{3/2}s_n$, already proved above, allows passage to the expectation of the product. On $R_n<1$, $(n-1)s_n/R_n\le1$ and Gaussian concentration about the median gives $\Pr(R_n<1)\le C e^{-cn}$ since the median tends to $2$. This controls that event even after multiplication by $\sqrt n$. These limits use global mean spacing. [GOE concentration and the operator norm bound](https://people.tamu.edu/~gberkolaiko/teaching/spring2017/RMT/Random-matrices-notes-short.pdf)
