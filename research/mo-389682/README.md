# Two spectral gaps for an uncentered Bernoulli matrix

Let \(A\) be an \(m\times n\) matrix of independent Bernoulli\((p)\) entries taking values zero and one, with \(p\in(0,1)\) fixed, \(m/n\to\gamma\in(0,\infty)\), and \(n\to\infty\). Put \(\sigma^2=p(1-p)\) and write \(\lambda_1\ge\cdots\ge\lambda_m\) for the eigenvalues of \(AA^{\mathsf T}\). Two different quantities are called the spectral gap in discussions of this question. [Original question and answer](https://mathoverflow.net/questions/389682)

* **Top-two gap.** For \(G=\lambda_1-\lambda_2\),
  \[
   \frac{G-p^2mn+2\sigma^2\sqrt{mn}}{2p\sigma\sqrt{mn}}
         \ \Longrightarrow\ N(0,1).
  \]
* **Gap above zero, counting all eigenvalues.** The quantity \(\lambda_m/n\) converges in probability to \(\sigma^2(1-\sqrt\gamma)^2\) for \(0<\gamma\le1\). If \(\gamma>1\), \(\lambda_m=0\) eventually by rank. The answer posted on MathOverflow uses this interpretation. These are first-order lower-edge statements; they give no hard-edge fluctuation law at \(\gamma=1\).

## The top two

Write \(Z=A-p\mathbf1_m\mathbf1_n^{\mathsf T}\), \(s=p\sqrt{mn}\), and \(a=(mn)^{-1/2}\sum_{ij} Z_{ij}\). Silverstein's theorem gives the following expansion of the largest singular value. The later account by Bryc and Silverstein records it explicitly:
\[
 s_1(A)=s+a+\frac{\sigma^2}{2p}
            \bigl(\sqrt{m/n}+\sqrt{n/m}\bigr)+O_P(m^{-1/2}).
\]
The entries are bounded, so the iid moment hypotheses hold. Since \(a=O_P(1)\), squaring gives \(\lambda_1=p^2mn+2p\sum_{ij}Z_{ij}+\sigma^2(m+n)+o_P(n)\). [Silverstein, Theorem 1.3](https://jack.math.ncsu.edu/murep.pdf#page=3) · [Bryc and Silverstein, equation (1.2)](https://arxiv.org/pdf/1802.02960#page=1)

Rank-one singular-value interlacing gives \(s_3(Z)\le s_2(A)\le s_1(Z)\). For the centered noise, the upper-edge theorem gives \(s_1(Z)/\sqrt n\to\sigma(1+\sqrt\gamma)\). The Marchenko–Pastur law places positive mass in every fixed one-sided neighborhood of the upper edge, so \(s_3(Z)/\sqrt n\) has the same limit. It follows that \(\lambda_2=\sigma^2(\sqrt m+\sqrt n)^2+o_P(n)\). Subtracting and applying the iid central limit theorem to \(\sum Z_{ij}/(\sigma\sqrt{mn})\) proves the stated normal law. The nonzero entry mean creates the separated top singular value. [Thompson, *The behavior of eigenvalues and singular values under perturbations of restricted rank*](https://doi.org/10.1016/0024-3795(76)90044-6) · [Yin, Bai and Krishnaiah, upper edge](https://doi.org/10.1007/BF00353874) · [Marchenko and Pastur](https://doi.org/10.1070/SM1967v001n04ABEH001994)

## The bottom eigenvalue

Let \(\bar a=A\mathbf1_n/n\) and \(S=AA^{\mathsf T}/n-\bar a\bar a^{\mathsf T}\). This is the sample covariance after subtracting the empirical row means. For \(0<\gamma<1\), the lower edge of this centered matrix is \(\sigma^2(1-\sqrt\gamma)^2\). One way to use the sample-correlation theorem is to observe that all sample variances converge to \(\sigma^2\) uniformly over the rows. For fixed \(p\), Hoeffding's inequality and a union bound over \(m=O(n)\) give this immediately from the empirical Bernoulli means. Rescaling the correlation matrix by these diagonal standard deviations therefore gives the same lower edge multiplied by \(\sigma^2\), by the min–max principle. [Xiao and Zhou, *Almost sure limit of the smallest eigenvalue of some sample correlation matrices*](https://doi.org/10.1007/s10959-009-0270-2)

The empirical spectral law of \(S\) is the Marchenko–Pastur law, because subtracting the vector of sample means from centered noise alters its covariance by rank one. Positive mass arbitrarily close above the lower edge shows that the second smallest eigenvalue of \(S\) has the same limit. Interlacing \(S\) with \(S+\bar a\bar a^{\mathsf T}\) puts \(\lambda_m/n\) between these two eigenvalues. At \(\gamma=1\), positivity and the spectral mass near zero already imply convergence to zero, including sequences that cross the square case.

The accompanying [Lean certificate](Gap.lean) treats deterministic perturbation estimates behind the top singular-value expansion. The probability limits above use the cited spectral theorems.

