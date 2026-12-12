# A density-one point-contact packing of every triangle

**Theorem.** For every nondegenerate triangle there is a locally finite plane packing by congruent copies, invariant under one nonzero translation, such that two different tiles meet in at most one point and every individual tile is locally fixed against translations with the others held in place. The uncovered area in every disk of radius $R\geq1$ is $O(R)$, uniformly over the centers. Thus every triangle attains the largest possible density, one, in the original translation-rigidity question.

The distinction between convergence of the densities of different packings and density one for a single packing matters here. The earlier Left to Solve construction by jdnsjxhbsjdhj uses a two-tile periodic cell to approach density one, even with rotations allowed as individual motions. We retain its four vertex-edge contacts between opposite rows. A common horizontal period lets the angles vary from row to row, tending to zero at both ends of a single packing. This theorem concerns individual translations. [MathOverflow question and comments](https://mathoverflow.net/questions/421333/on-rigid-packings-of-the-plane-with-a-constraint) · [Earlier construction and discussion, including note 1851879](https://lefttosolve.com/api/desk/board?problem=mo-421333&since=0)

## Four contacts at a common horizontal period

Normalize a longest side to the segment from $0$ to $u=(1,0)$. Write $v=(p,H)$ for the third vertex, with $H>0$. Both base angles are acute since the base is a longest side, so $0<p<1$. Put $T=\operatorname{conv}(0,u,v)$. An up tile is $R_{-\alpha}T$ and a down tile is a translate of $-R_\beta T$, where $R$ denotes counterclockwise rotation. Use $U^-=R_{-\alpha}u,V^-=R_{-\alpha}v,U^+=R_\beta u,V^+=R_\beta v$.

The relative displacement of the down origin from the up origin lies in $C=R_{-\alpha}T+R_\beta T$ exactly when the two tiles meet. Its interior corresponds to overlap of interiors. For positive sufficiently small angles its vertices in counterclockwise order are

$$0,\quad U^-,\quad U^-+U^+,\quad V^-+U^+,\quad V^-+V^+,\quad V^+.$$

Indeed the two copies' three oriented edge directions interleave in that order. Each open edge of $C$ is a sum of an open edge of one summand and a vertex of the other. The contact is consequently a single point.

For $i\in\mathbb Z$ choose the summable sequence $d_i=\varepsilon \exp(-|i|/N)$. Take $N$ large enough that all ratios $d_{i+1}/d_i$ are close to one, and then take $\varepsilon>0$ small enough that all angles meet the uniform upper bounds below. Put $\alpha_i=(1-p)d_i,\ \beta_i=p d_i$. Each row has horizontal period $u$. Its tiles will have origins $a_i+mu$ (up) or $b_i+mu$ (down), $m\in\mathbb Z$.

First use angle pair $(\alpha_i,\beta_i)$. Put

$$\lambda_i=\frac{\sin\beta_i}{\sin(\alpha_i+\beta_i)},\qquad \mu_i=\frac{\sin\alpha_i}{\sin(\alpha_i+\beta_i)},\qquad \ell_i=(1-\lambda_i)U_i^-.$$

The identity $u=\lambda_iU_i^-+\mu_i U_i^+$ gives the two lower contacts $\ell_i$ and $\ell_i+u=U_i^-+\mu_i U_i^+$. Since $0<\lambda_i,\mu_i<1$, both are in open edges of the indicated hexagon.

Next use angle pair $(\alpha_i,\beta_{i+1})$, writing $U^-,V^-$ for level $i$ and $U^+,V^+$ for level $i+1$. Solve for $t_i,k_i$ by

$$t_iV^- - k_i(V^+-U^+) = V^- - V^+ +U^+-u.$$

At zero angles the two columns are $v$ and $u-v$, of determinant $-H$. The solution is smooth near zero. Write $d_i=d,\ d_{i+1}=qd$. At $q=1$ the first derivative of the right side with respect to $d$ is $(H,0)$, so the derivatives of both solution components are $H$. For $q$ in a sufficiently small closed neighborhood of $1$, both derivatives at $d=0$ remain positive by continuity. Since $t_i=k_i=0$ at $d=0$ for every $q$, shrinking the bound on $d>0$ uniformly gives $0<t_i,k_i<1$. The upper contact shifts are now

$$h_i=V^++t_iV^-,\qquad h_i+u=V^-+U^++k_i(V^+-U^+).$$

They are in the open edges $[V^+,V^-+V^+]$ and $[V^-+U^+,V^-+V^+]$, respectively. For each of the two interfaces, the two noted shifts are precisely the endpoints of the horizontal section of its exclusion polygon. This follows from convexity, distinctness of the shifts, and the fact that their open edges have nonhorizontal directions. Consequently all other integer horizontal shifts on that interface lie strictly outside the polygon.

Set $a_0=0$ and use the following equations recursively in both directions. They implement the two interfaces simultaneously.

$$b_i=a_i+\ell_i,\qquad a_{i+1}=a_i+h_i-\ell_{i+1}.$$

## All other pairs are disjoint

Within one row the tile diameter is one. Contact at horizontal distance one would require a horizontal diameter of the rotated triangle. A diameter joins the endpoints of a longest side. The chosen small, nonzero angles make none of the finitely many longest sides horizontal. Larger horizontal distances give strictly disjoint tiles as well.

Write $A_i^-,A_i^+$ for the minimum and maximum heights of an up row, and $B_i^-,B_i^+$ for those of a down row. Since $0<p<1$ and the angles are small,

$$A_i^-=(a_i)_y+(U_i^-)_y,\quad A_i^+=(a_i)_y+(V_i^-)_y,\quad B_i^-=(b_i)_y-(V_i^+)_y,\quad B_i^+=(b_i)_y.$$

Subtracting the formulas for the two contact shifts with $+u$ yields

$$A_{i+1}^- - A_i^+=(1-\mu_{i+1})(U_{i+1}^+)_y+k_i(V_{i+1}^+-U_{i+1}^+)_y>0.$$

The upper shift formula also gives

$$B_{i+1}^- - B_i^+=t_i(V_i^-)_y-(\ell_i)_y>0.$$

Both families therefore have vertically disjoint successive rows. For the untested mixed rows below $A_i$, use $B_{i-1}^+<(a_{i-1})_y<A_{i-1}^+<A_i^-$. Above, $B_{i+2}^-=(a_{i+1})_y+t_{i+1}(V_{i+1}^-)_y>(a_{i+1})_y>A_i^+$. Monotonicity of the slabs excludes every farther row. This leaves precisely the four single-point contacts already identified for each tile.

## Individual translations

Consider the three contact shifts $\ell_i,h_i,h_i+u$ of an up tile. Their outward exclusion-polygon normals (using the corresponding unnormalized rotated edge normals) tend to

$$n_0=(0,-1),\qquad n_L=(-H,p),\qquad n_R=(H,1-p).$$

These vectors span the plane and sum to zero. Positive spanning persists for all sufficiently small $d_i$, uniformly in $i$. For a down tile use the negatives of the normals at $\ell_i,h_{i-1},h_{i-1}+u$. They have the same positive-spanning property. At a shift in the open part of a polygon edge, all inequalities for its other edges are strict. A sufficiently small translation $z$ of an up tile preserving nonoverlap must therefore satisfy $n\cdot z\leq0$ at each chosen contact, with the opposite normals for a moving down tile. Positive spanning forces $z=0$. This proves individual translational rigidity at every tile.

## Density

The lower shift is $\ell_i=(1-p)u+O(d_i)$ by its sine formula. The upper shift is $h_i=v+O(d_i)$ by the smooth solution for $t_i$, uniformly for the allowed adjacent ratios. Hence for $s_i=(a_{i+1}-a_i)_y$ we have $s_i=H+O(d_i)$, so $\sum_{i\in\mathbb Z}|s_i-H|<\infty$ and we can take $H/2<s_i<2H$ throughout. The packing is locally finite. In a vertical column of width one, every complete horizontal row contributes area $H/2$ by periodicity and disjointness. All tiles in rows with index $i$ lie within a fixed vertical distance of $(a_i)_y$, independent of $i$.

Write $y_i=(a_i)_y$. Within any vertical interval $[y_i,y_j]$, the area covered in a column of width one is $(j-i)H+O(1)$. To see this, count both complete rows of each index $i,\ldots,j-1$ on the horizontal quotient of period one. Only a bounded number of rows near the two endpoints can be partially counted or erroneously omitted, because row heights are bounded and $s_i>H/2$. The full area of this rectangle is $y_j-y_i=(j-i)H+O(1)$ by absolute summability, with constants independent of both endpoints. Letting them tend to the two ends of the plane shows that the entire infinite vertical column of width one has finite uncovered area. The bound is the same at every horizontal origin by periodicity. Any disk of radius $R$ lies in at most $\lceil2R\rceil$ such columns, which gives the claimed $O(R)$ bound and uniform density one.
