# Sharp averages of chord centralness in the plane

Let \(K\) be a compact convex planar region of positive area. Write \(c(x)\) for the least shorter-to-longer ratio of a chord through \(x\), and \(d(x)\) for the nearest-to-farthest boundary-distance ratio. A bar denotes area average. Then
\[
        5-12\log(3/2)\ \le\ \bar c\ \le\ 3-4\log 2 .
\]
The minimizers are exactly the triangles, and the maximizers exactly the centrally symmetric regions. Consequently every feasible prescribed perimeter or diameter has the same maximum, attained for example by an ellipse of the specified area and size. For area one the minimum is attained by triangles whenever the prescribed perimeter is at least \(\sqrt{12\sqrt3}\), or the prescribed diameter is at least \(2/3^{1/4}\). [Original question](https://mathoverflow.net/questions/414317)

The pointwise ratio is the symmetry function of Belloni and Freund, also denoted \(\beta(K,x)\) by Révész and Sarantopoulos. Belloni and Freund studied its uniform expectation and gave a lower bound involving its maximum. The level-set inclusion below gives the sharp triangle value and the constrained consequences here. [Belloni and Freund, Theorem 10](https://people.duke.edu/~abn5/Symmetry.pdf#page=18) · [Révész and Sarantopoulos, definitions (32)–(40)](https://journalofconvexanalysis.com/articles/jca11020/jca11020.pdf#page=12)

## Superlevel sets

Define \(S_t=\{x\in K:c(x)\ge t\}\). Reflecting each ray through \(x\) gives the equivalence
\[
     x\in S_t\quad\Longleftrightarrow\quad (1+t)x-tK\subset K,\qquad 0\le t\le1 .
\]
In particular \(S_t\) is compact and convex, and the function and its average are invariant under nonsingular affine changes of variables. For nonempty \(S_t\), the inclusion \((1+t)S_t+(-tK)\subset K\) and planar Brunn–Minkowski yield
\[
      |S_t|/|K|\ \le\ [(1-t)/(1+t)]^2.
\]
For centrally symmetric \(K=-K\), the inclusion and convexity give exactly \(S_t=(1-t)K/(1+t)\). Conversely equality in the integrated bound requires nonempty \(S_t\) for \(t\) arbitrarily close to one. Nested compactness gives \(x\in S_1\). Reflection about \(x\) then maps \(K\) onto itself.

Choose a Minkowski center as origin and write \(q\) for its asymmetry, so \(-K\subset qK\). The planar Minkowski asymmetry theorem gives \(1\le q\le2\), with \(q=2\) exactly for triangles. For \(0\le t\le1/q\), convexity now gives
\[
              \frac{1-qt}{1+t}K\ \subseteq\ S_t.
\]
Integrate this lower area bound by the layer-cake identity. The result is
\[
 \bar c\ge F(q),\qquad
 F(q)=\int_0^{1/q}\left(\frac{1-qt}{1+t}\right)^2dt
      =2q+1-2q(q+1)\log(1+1/q).
\]
The integrand and its interval strictly decrease as \(q\) increases. The universal bounds are \(F(2)\) and \(F(1)\). For a triangle and barycentric coordinates \(\lambda_i(x)\), the inclusion condition is \((1+t)\lambda_i(x)\ge t\) for each \(i\), by testing the three vertices. Thus \(S_t\) is precisely the smaller homothetic triangle for \(t\le1/2\), and empty thereafter. Every other region has \(q<2\), hence a strictly larger average. [Minkowski asymmetry and its simplex equality case](https://doi.org/10.1007/s13398-022-01248-y)

## Prescribing Euclidean size

The feasible perimeters and diameters at unit area start at \(2\sqrt\pi\) and \(2/\sqrt\pi\), respectively. Apply the area-preserving maps \((x,y)\mapsto(sx,y/s)\), \(s\ge1\), to the disk. Perimeter and diameter are continuous and tend to infinity. This realizes an ellipse at every feasible value. Applying the same argument to the area-one equilateral triangle realizes every size above the respective triangle threshold. The equilateral triangle minimizes perimeter and diameter among area-one triangles: for diameter \(D\) the third vertex over a longest side has height at most \(\sqrt3D/2\); the perimeter assertion follows from Heron's formula and AM–GM.

Below the triangle thresholds, odd regular polygons give explicit upper bounds on the constrained minimum. If \(k\ge3\) is odd, put \(q_k=\sec(\pi/k)\). At each facet normal the centered polygon has support equal to its apothem, while the reflected polygon has support equal to its circumradius. The defining inequalities show that \(S_t\) is exactly \((1-q_kt)K/(1+t)\) until it vanishes. Hence its average is \(F(q_k)\). Affine stretching then proves that the constrained minimum is at most \(F(q_k)\) whenever the prescribed quantity is at least the corresponding threshold
\[
       P_k=2\sqrt{k\tan(\pi/k)},\qquad
       D_k=2\cos(\pi/(2k))\sqrt{\frac{2}{k\sin(2\pi/k)}}.
\]
These thresholds approach the disk values as odd \(k\) tends to infinity.

## The depth ratio

For every \(x\), \(d(x)\le c(x)\), since the least boundary distance is no greater than either chord segment and the largest is no smaller. Therefore \(\bar d\le3-4\log2\), with equality exactly for disks. A disk of radius \(R\) has \(d(x)=c(x)=(R-|x|)/(R+|x|)\). Equality elsewhere would force central symmetry and equality of the two continuous ratios throughout the interior. At the symmetry center \(c=1\), requiring all boundary points to have the same distance.

There are quantitative bounds near the disk. If \(rB\subset K\subset RB\) about a common origin, put \(Q=R/r\) and let \(u\) be the Minkowski gauge of \(x\). Convexity shows \(x+(1-u)rB\subset K\), and all boundary points have distance at most \(R(1+u)\) from \(x\). A uniform point satisfies \(\Pr(u\le t)=t^2\) for \(0\le t\le1\). Consequently
\[
       \bar d\ge (3-4\log2)/Q,\qquad
       \bar c\ge F(\min(2,Q)).
\]
For area one with prescribed perimeter \(P\), set \(\eta=\sqrt{1-4\pi/P^2}\). Bonnesen's inradius and circumradius bounds place \(r\) and the minimum circumradius \(R_0\) between \(P(1-\eta)/(2\pi)\) and \(P(1+\eta)/(2\pi)\). An incircle contained in a circumcircle has center distance at most \(R_0-r\), so about the incenter one may take \(R\le2R_0-r\) and \(Q\le(1+3\eta)/(1-\eta)\). For prescribed diameter \(D\), put \(\eta=\sqrt{1-4/(\pi D^2)}\). Bonnesen's inradius bound \(1\le Pr-\pi r^2\) and Cauchy's perimeter formula \(P\le\pi D\) give \(r\ge D(1-\eta)/2\). The ball opposite a farthest point shows \(R+r\le D\) about the incenter. Hence \(Q\le(1+\eta)/(1-\eta)\). Both bounds recover the disk value at the respective endpoint. [Bonnesen inequalities](https://msp.org/pjm/1988/134-1/pjm-v134-n1-p09-s.pdf#page=2)

Both extremal depth averages also have the same order of decay as the prescribed size grows. For a body of area \(V\), take a diameter segment of length \(D\) as horizontal base. The vertical slice length \(h(s)\) is concave, and the two triangles from its peak to the ends give \(\max h\le2V/D\). Within such a slice the nearest-boundary distance is at most the smaller distance to its two ends, whose integral is \(h(s)^2/4\). The farther of the two diameter endpoints is always at least \(D/2\) away. Therefore \(\bar d\le (2VD)^{-1}\int h^2\le V/D^2\). For the reverse estimate the incenter gauge gives nearest distance at least \(r(1-u)\), whose mean is \(r/3\), while the farthest distance is at most \(D\). Bonnesen gives \(r\ge V/P\), hence \(\bar d\ge V/(3PD)\). Combining \(2D\le P\le\pi D\), at unit area one obtains
\[
 \frac{1}{3\pi D^2}\le\bar d\le\frac{1}{D^2},
 \qquad
 \frac{2}{3P^2}\le\bar d\le\frac{\pi^2}{P^2}.
\]
Thus the minimum and maximum are both of order \(D^{-2}\) or \(P^{-2}\) in the corresponding large-size regime.

The exact centralness minimum below the triangle thresholds and the depth extrema at general prescribed sizes remain open in this calculation. The [Lean certificate](Centralness.lean) checks supporting algebra and integral calculations.

