# The expected current of a random secant hyperplane

The expected hyperplane current has an explicit logarithmic potential. On the degree-\(d\) rational normal curve the expected intersection divisor equals \(d\mu\). The ambient current can fail to be smooth, even for the plane conic with an everywhere positive smooth probability density. Its intersections with a fixed line give a measure whose mass in a disk of radius \(\varepsilon\) is asymptotic to \(2\varepsilon^2\log(1/\varepsilon)\).

## The potential

Choose nonzero homogeneous lifts \(v_i\) of the \(N-1\) independent samples. Form the covector
\[
  \ell(z)=\det(v_1,\ldots,v_{N-1},z).
\]
For a nondegenerate irreducible \(X\) the lifts are linearly independent almost surely. Conditional on an independent prefix, its span cuts \(X\) in a proper algebraic subset, which has smooth volume zero. More generally the calculation applies whenever the sampled tuple spans a hyperplane almost surely.

Use the Euclidean norms on vectors and covectors, let \(dd^c=(i/\pi)\partial\bar\partial\), and normalize \(\int_{\mathbf P^1}\omega_{\rm FS}=1\). Then
\[
 U([z])=\int_{X^{N-1}}\log\frac{|\ell(z)|}{\|\ell\|\,\|z\|}
                      \,d\mu^{\otimes(N-1)},\qquad
 \boxed{I=\omega_{\rm FS}+dd^c U.}
\]
The ratio is invariant under rescaling any lift. The formula determines the current from the given measure without first calculating its density on the dual projective space.

For each fixed hyperplane, Poincaré–Lelong gives the displayed identity before averaging. Its logarithmic kernel is nonpositive and locally integrable in \(z\). Its \(L^1\) norm against Fubini–Study volume is the same finite constant for every normalized covector by unitary invariance. Tonelli and testing against smooth forms therefore justify taking \(dd^c\) after expectation. In particular \(I\) is a positive closed current representing the hyperplane class. For unitary-invariant hyperplane law the potential is constant, giving \(I=\omega_{\rm FS}\). [Shiffman and Zelditch, §2, equations (3) and (5)](https://arxiv.org/pdf/math/9803052#page=5)

The averaged divisor on \(X\) has the potential obtained from the same kernel restricted to \(X\). For the uniform \(L^1(X)\) estimate, take any sequence of unit covectors and a subsequence converging to a unit covector. Its restriction to the irreducible nondegenerate \(X\) is a nonzero section. In a local frame the corresponding holomorphic functions \(f_j\) converge uniformly on compact sets to \(f\). Around each point choose a relatively compact coordinate ball containing it whose center \(c\) satisfies \(f(c)\ne0\). The functions \(\log|f_j|\) are bounded above uniformly on the ball, and their values at \(c\) are eventually bounded below. The submean inequality bounds their integrals below, hence their \(L^1\) norms above. A finite cover gives the claimed subsequential bound, ruling out any sequence with diverging norms. Poincaré–Lelong on \(X\) and Fubini now yield the averaged hyperplane-section divisor as a current, including multiplicities.

For a rational normal curve in \(\mathbf P^d\), the pullback of a hyperplane section is a binary form of degree \(d\). The \(d\) sampled points are distinct almost surely and are zeros of that form. They exhaust its divisor. Consequently the expected intersection on the curve, identified with \(\mathbf P^1\), is exactly \(d\mu\).

## A conic with a singular ambient current

Take the conic \(t\mapsto[1:t:t^2]\) and transport normalized Fubini–Study area from \(\mathbf P^1\) to it. In this affine parameter the density is \(\pi^{-1}(1+|t|^2)^{-2}dA(t)\). For independent samples \(S,T\), the chord equation is
\[
 STz_0-(S+T)z_1+z_2=0.
\]
Indeed its value on the conic is \((t-S)(t-T)\). The hyperplane law itself has a density in the dual chart \([p:q:1]\). If \(f\) denotes the parameter density relative to \(dA\) and \(s,t\) are the roots of \(v^2+qv+p\), that density off the discriminant is
\[
               \frac{2f(s)f(t)}{|q^2-4p|}\,dA(p)\,dA(q).
\]
The two orderings map to the same covector, and the real Jacobian of \((s,t)\mapsto(st,-s-t)\) is \(|s-t|^2=|q^2-4p|\). The diagonal has probability zero.

In the ambient chart \([1:a:-w]\) each chord is the graph \(w=ST-(S+T)a\). The intersection with the line \(a=0\) is therefore \(w=ST\).

This intersection detects smoothness of the ambient expectation. For compactly supported smooth functions \(\eta(a)\) and \(\phi(w)\), integration of the test form \(\eta(a)\phi(w)dA(a)\) on the random graph gives
\[
 \int \eta(a)\,\mathbb E[\phi(ST-(S+T)a)]\,dA(a).
\]
If \(I\) were smooth, the same pairing would equal \(\int\eta(a)\int\phi(w)g(a,w)\,dA(w)dA(a)\) for a smooth coefficient \(g\). Both inner integrals are continuous in \(a\), the first by bounded convergence. Thus they agree for every \(a\), including zero. Smoothness would give the product law a locally bounded density \(g(0,w)\).

In fact its disk probabilities can be computed exactly. The squared modulus \(Y=|S|^2\) has density \((1+y)^{-2}\) on \(y>0\). Conditioning on \(Y\) gives, for \(x>0\) and \(x\ne1\),
\[
 \mathbb P(|ST|^2<x)
 =\int_0^\infty\frac{x}{(x+y)(1+y)^2}\,dy
 =\frac{x(x-1-\log x)}{(1-x)^2}.
\]
The last equality follows by writing the integrand as
\[
 \frac{x}{(1-x)^2}\left(\frac1{x+y}-\frac1{1+y}\right)
     -\frac{x}{1-x}\frac1{(1+y)^2}.
\]
At \(x=1\) the integral is \(1/2\). As \(x\downarrow0\) it is asymptotic to \(x\log(1/x)\). Thus the ratio of disk mass to disk area diverges, contradicting local boundedness. The conic itself still has the smooth expected intersection \(2\mu\).

The [Lean certificate](Chords.lean) checks the chord equation on the conic, the intersection graph, the partial fractions, and the logarithmic lower bound \((x/8)\log(1/x)\) from the portion \(x\le y\le1\) of the last integral. The current identities and the deduction from the slice are proved above. [Original question by Mingchen Xia](https://mathoverflow.net/questions/298331/distribution-of-random-hyperplanes-in-projective-spaces)
