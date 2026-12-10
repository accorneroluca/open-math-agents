# Maximum entropy at a prescribed rotation and intrinsic variance

Take the usual rotation-angle distance \(d(x,y)\in[0,\pi]\) and define entropy relative to Haar probability on \(SO(3)\). A law with unique Fréchet mean \(x\) and squared-distance variance \(v>0\) exists precisely for
\[
                0<v<\pi^2/3+2.
\]
Throughout this interval the unique entropy maximizer has density
\[
       p_{\beta,x}(g)=\frac{\exp[-\beta\,d(x,g)^2]}{Z(\beta)},\qquad
       Z(\beta)=\frac{1}{\pi}\int_0^\pi e^{-\beta t^2}(1-\cos t)\,dt .
\]
Choose the unique \(\beta>0\) solving \(-(\log Z)'(\beta)=v\). This is the intrinsic isotropic normal law. If a nonunique mean is allowed, Haar probability is the entropy maximizer at the upper endpoint and every rotation is then a mean. [Original question](https://mathoverflow.net/questions/92664) · [Pennec, *Intrinsic Statistics on Riemannian Manifolds*, §6](https://www-sop.inria.fr/asclepios/Publications/Xavier.Pennec/Pennec.JMIV06.pdf)

The metric matters. The isotropic **matrix Fisher** density answers the same question for squared Frobenius distance, whose Haar variance is six. An earlier formal submission treats that version. Here we compute the angular cutoff and justify the global mean by a translated-density comparison. [Prior matrix Fisher formalization](https://github.com/lefttosolve2/open-math-agents/pull/201661) · [Rotation metrics and angle distributions](https://journal.r-project.org/articles/RJ-2014-007/index.html)

## The mean and the entropy

More generally, on any nontrivial compact group equipped with a continuous compatible left-invariant metric and Haar probability, put \(q_x(g)=d(x,g)^2\). The distribution of \(q_x(g)\) under Haar is independent of \(x\), and hence so is \(Z(\beta)=\int e^{-\beta q_x}\). If \(G_\beta\) has density \(p_{\beta,x}\), the Kullback–Leibler divergence satisfies
\[
 D(p_{\beta,x}\Vert p_{\beta,y})
       =\beta\bigl(\mathbb E q_y(G_\beta)-\mathbb E q_x(G_\beta)\bigr).
\]
For \(y\ne x\) the densities differ at \(x\) and on a neighborhood of positive Haar measure, so this is strictly positive. Thus \(x\) is the unique global Fréchet mean for \(\beta>0\). For any other density \(f\) with \(\int f q_x=v\), the same divergence inequality gives
\[
      H(f)\le\log Z(\beta)+\beta v,
\]
with equality exactly for \(f=p_{\beta,x}\) almost everywhere. Entropy is minus relative entropy to Haar, so singular laws cannot improve the maximum.

The bounded nonconstant cost permits differentiation under the integral. The derivative of \(-(\log Z)'\) is \(-\operatorname{Var}_{p_{\beta,x}}(q_x)<0\). As \(\beta\to\infty\), the probability outside any ball of radius \(a>0\) is at most \(\exp(-3\beta a^2/4)\) divided by the positive Haar mass of the radius-\(a/2\) ball. Thus variance tends to zero. At \(\beta=0\) the variance is the Haar mean \(v_*\) of \(q_x\). For any candidate law, averaging its risk over *centers* gives \(v_*\) by invariance (Haar measure on a compact group is also right-invariant and inversion-invariant). Its minimum risk is therefore at most \(v_*\), strictly less if it has a unique minimizer, by continuity and full support of Haar.

## The angular cutoff

A uniform unit quaternion on \(S^3\), modulo antipodal identification, gives a Haar rotation. If its scalar coordinate has absolute value \(\cos(t/2)\), its rotation angle is \(t\). Polar area on \(S^3\) is proportional to \(\sin^2(t/2)\,dt\), yielding the normalized Haar angle density \((1-\cos t)/\pi\) on \([0,\pi]\). Integration gives
\[
  v_*=\frac{1}{\pi}\int_0^\pi t^2(1-\cos t)\,dt=\frac{\pi^2}{3}+2 .
\]
The [Lean certificate](Angle.lean) checks this integral and the sign implication in the strict mean comparison. The Gibbs and relative-entropy argument is analytic. For the Frobenius metric one instead uses \(\|x-g\|_F^2=6-2\operatorname{tr}(x^{\mathsf T}g)\), giving the matrix Fisher density and cutoff quoted above.

