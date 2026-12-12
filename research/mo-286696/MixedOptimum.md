# A real Hurwitz family with a unique rank-two optimal covariance

For Ludwig's functional \(F_A(X)=\operatorname{tr}(P_X X)\), where \(A P_X+P_X A^\top=-X\), a maximizing covariance of rank one need not exist. This already fails in dimension four, with an explicit unique optimizer and exact optimal value. Write \(J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)\), use real coordinates \((\Re z_1,\Im z_1,\Re z_2,\Im z_2)\), and let
\[
 A_\omega=
 \begin{pmatrix}-I_2+\omega J&4I_2\\0&-I_2+\omega J\end{pmatrix}.
\]
**Theorem.** For every real \(|\omega|\ge6\),
\[
 \max_{X\succeq0,\ \operatorname{tr}X=1}F_{A_\omega}(X)=\tfrac54,\qquad
 X_{\mathrm{opt}}=\tfrac14
 \begin{pmatrix} I_2&I_2\\ I_2&I_2\end{pmatrix}
\]
is the unique maximizer. In particular \(\omega=10\) gives an integer matrix counterexample to a rank-one reduction. The threshold is a sufficient bound. The sole eigenvalues of \(A_\omega\) are \(-1\pm i\omega\), so the entire family is Hurwitz. [Original question](https://mathoverflow.net/questions/286696)

## A short certificate excluding all rank-one competitors at \(\omega=10\)

Use the real Lyapunov integral \(F_A(X)=\int_0^\infty\operatorname{tr}(e^{At}X e^{A^\top t}X)\,dt\). Under complex coordinates the propagator acts by \(M(t)=e^{(-1+i\omega)t}(I+tN)\), \(N=\left(\begin{smallmatrix}0&4\\0&0\end{smallmatrix}\right)\). Let \(s=(1,1)^\top/\sqrt2\). On the real plane of the complex line \(\mathbb C s\), the compression of the propagator is multiplication by \(e^{(-1+i\omega)t}(1+2t)\). For \(X_{\rm opt}\), half the orthogonal projection onto that plane, the integral is
\[
 F_{A_\omega}(X_{\rm opt})=\tfrac12\int_0^\infty e^{-2t}(1+2t)^2dt=\tfrac54 .
\]
For a pure real covariance the corresponding unit vector \(z\in\mathbb C^2\) has value
\(\int_0^\infty e^{-2t}\big(\Re(e^{i\omega t}(1+ct))\big)^2dt\), where \(c=4\overline z_1z_2\) satisfies \(|c|\le2\). With \(\lambda=2-2i\omega\), expansion and integration bound this by
\[
 \tfrac34+2|1/4+1/\lambda^2|+\tfrac12\Re(1/\lambda)+4/|\lambda|^3 .
\]
Indeed the nonoscillating terms are \(1/4+\Re(c)/4+|c|^2/8\), and the oscillating terms are \(\tfrac12\Re(1/\lambda+2c/\lambda^2+2c^2/\lambda^3)\). At \(\omega=10\) the last three bounding terms are respectively at most \(2(10102+20)/40804<497/1000\), \(1/404<1/400\), and \(4/|\lambda|^3<1/2000\). Their sum with \(3/4\) is strictly below \(5/4\). This alone excludes every pure maximizer. [Lyapunov integral in the prior answer](https://mathoverflow.net/a/286760)

## The global optimum and uniqueness

Any real covariance \(X\) can be realized by a centered random vector of that covariance. In complex coordinates let \(\Sigma=\mathbb E[zz^*]\) and \(C=\mathbb E[zz^\top]\), its Hermitian covariance and complex symmetric pseudocovariance. Then \(\Sigma\succeq0,\ \operatorname{tr}\Sigma=1\), and the pair determines \(X\). To check normalizations, the unitary change from real coordinates to \((z,\bar z)/\sqrt2\) sends \(X\) to
\[
 \tfrac12\begin{pmatrix}\Sigma&C\\\bar C&\bar\Sigma\end{pmatrix}
\]
and the propagator to \(\operatorname{diag}(M,\bar M)\). Block multiplication yields
\[
 F_A(X)=\tfrac12\int_0^\infty \operatorname{tr}(M\Sigma M^*\Sigma)\,dt
       +\tfrac12\Re\int_0^\infty\operatorname{tr}(M C M^\top \bar C)\,dt .
\]

Write \(\Sigma=\left(\begin{smallmatrix}a&z_0\\\bar z_0&b\end{smallmatrix}\right)\) and
\(\tau=1-s^*\Sigma s=1/2-\Re z_0\in[0,1]\). The first term, denoted by \(F_0\), is independent of \(\omega\). Its exact value and bound are
\[
 F_0=\tfrac14+\Re z_0+\tfrac{3ab+|z_0|^2}{2}\ \le\ \tfrac54-\tau.
\]
In fact, the integrand before multiplication by \(e^{-2t}/2\) is
\(\operatorname{tr}(\Sigma^2)+t\operatorname{tr}((N+N^*)\Sigma^2)+t^2\operatorname{tr}(N\Sigma N^*\Sigma)\).
Use \(\Sigma^2=\Sigma-\det(\Sigma)I\), \(\operatorname{tr}(N\Sigma N^*\Sigma)=16ab\), and \(|z_0|^2\le ab\le1/4\).

For the second term \(F_1\) set \(d=|\lambda|^2=4(1+\omega^2)\). With the Hilbert–Schmidt inner product, linear in the first entry, integration gives
\[
 F_1(C)=\tfrac12\Re\left\langle
 \frac{C}{\lambda}+
 \frac{NC+CN^\top}{\lambda^2}
 +\frac{2NCN^\top}{\lambda^3},\,C\right\rangle .
\]
Here \(C^*=\bar C\) because \(C\) is symmetric. The first operator contributes precisely \(\|C\|_F^2/d\), since \(\frac12\Re(1/\lambda)=1/d\). The operator consisting of the last two terms, *including* their factor \(1/2\), has norm at most
\[
 K=\frac{4+16/\sqrt d}{d}\ \le\ \frac{6}{d}
\]
by \(\|N\|_{\rm op}=4\) and \(|\omega|\ge6\).

Decompose \(C=u ss^\top+R\), orthogonally in the Hilbert–Schmidt norm. In the real orthonormal complex basis \(s,h=(1,-1)^\top/\sqrt2\), the matrix \(R\) has entries \(0,v,v,w\). Cauchy–Schwarz for the complex random coordinates in this basis gives \(|v|^2\le(1-\tau)\tau\) and \(|w|\le\tau\). Consequently \(\|R\|_F^2\le2(1-\tau)\tau+\tau^2\le2\tau\).

The value at \(u ss^\top\) alone is \(\alpha |u|^2\), where
\[
 \alpha=\tfrac12\Re(1/\lambda+4/\lambda^2+8/\lambda^3)
 \ \le\ \frac{-1+16/d}{d}\ \le\ -\frac{3}{4d}.
\]
The first inequality uses \(\Re(1/\lambda^2)=(-1+8/d)/d\) and \(\Re(1/\lambda^3)\le0\) for the stated frequencies. The identity term contributes no cross terms by orthogonality. For the other terms, bound both cross terms by the norm \(K\), and use \(1/d+K\le7/d\) on \(R\) alone. Completing the square gives
\[
 F_1(C)\ \le\ \frac1d
 \left(-\tfrac34|u|^2+12|u|\|R\|_F+7\|R\|_F^2\right)
 \ \le\ \frac{55}{d}\|R\|_F^2
 \ \le\ \frac{110}{d}\tau .
\]
Since \(d\ge148\), adding \(F_0\) proves \(F_A(X)<5/4\) whenever \(\tau>0\). If \(\tau=0\), the positive trace-one matrix \(\Sigma\) must equal \(ss^*\). Then \(R=0\) and equality forces \(u=0\) because \(\alpha<0\). This leaves exactly the covariance \((\Sigma,C)=(ss^*,0)\), whose real form is \(X_{\rm opt}\). Its two nonzero eigenvalues both equal \(1/2\).

The conclusion concerns the same covariance on both sides of the Lyapunov trace pairing. Induced-norm results for forcing and response, which optimize differently normalized covariance quantities, are related background. [Farrell and Ioannou on trace and Frobenius covariance norms](https://journals.ametsoc.org/view/journals/atsc/59/18/1520-0469_2002_059_2647_pgasiu_2.0.co_2.xml) · [Arnoldi and Haegeman on stochastic forcing and the Lyapunov operator](https://pmc.ncbi.nlm.nih.gov/articles/PMC5046980/)

## A simple-spectrum example

The strict gap persists on an open set of Hurwitz matrices by continuity of the Lyapunov inverse and compactness of the covariances. For an explicit rational example with four distinct eigenvalues, take \(\omega=10\) and subtract \(\epsilon I_2\) from the bottom diagonal block, with \(\epsilon=1/100000\). The complex propagator now has a common factor \(e^{(-1+10i)t}\) multiplying the upper triangular matrix with diagonal \(1,e^{-\epsilon t}\) and upper entry \(4(1-e^{-\epsilon t})/\epsilon\). Its operator norm and that of the original propagator are at most \(e^{-t}(1+4t)\); the norm of their difference is at most \(\epsilon e^{-t}(t+2t^2)\), using \(0\le x-1+e^{-x}\le x^2/2\) for \(x\ge0\). Since the integrand is \(\|X^{1/2}M X^{1/2}\|_F^2\) and \(\|X^{1/2}M X^{1/2}\|_F\le\|M\|_{\rm op}\) for a trace-one covariance, perturbation changes any feasible score by at most
\[
 2\epsilon\int_0^\infty e^{-2t}(1+4t)(t+2t^2)\,dt=\tfrac{19}{2}\epsilon .
\]
The explicit pure-state bound above gives an original gap at least \(1/2-20244/40804-1/404-1/2000>1/1250\). The gap between \(X_{\rm opt}\) and every pure state for the perturbed matrix is therefore at least \(1/1250-19\epsilon>0\). Its four eigenvalues are \(-1\pm10i\) and \(-1-\epsilon\pm10i\), proving that simple spectrum and complex diagonalizability still permit genuinely mixed optimizers.
