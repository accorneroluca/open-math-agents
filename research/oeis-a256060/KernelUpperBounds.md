# Bounding a closed word by its unused slopes

The [area computation](lattice-dido.md) permits one signed integer multiplier $k_i$ on each primitive slope $v_i=(x_i,y_i)$ in upper-half-plane angular order. The horizontal slope comes first. The capacities are $m_i=\lfloor\sqrt{n/(x_i^2+y_i^2)}\rfloor$. Here is an additional way to certify the upper bound without relying on the two standalone enumeration programs.

Write $d_{ij}=\det(v_i,v_j)\ge0$ for $i<j$. For any closed choice of multipliers, twice the doubled area of the ordered polygon is

$$2F=\sum_{i<j} d_{ij}|k_i k_j|+\sum_{i<j}d_{ij}k_i k_j.$$

Indeed the terms for opposite signs cancel, while equal signs contribute exactly the within-half determinants in the shoelace sum. The two half resultants are opposite, so their mixed determinant is zero.

The second sum is always nonpositive. For $y_i>0$ put $\tau_i=x_i/y_i$, $Y_i=\sum_{j\le i} k_jy_j$. Then

$$ \sum_{i<j}d_{ij}k_i k_j=-\sum_{i:\,y_i>0,\ i+1\le t}(\tau_i-\tau_{i+1})Y_i^2. $$

The horizontal term drops out by vertical closure. For the other pairs expand $d_{ij}=y_iy_j(\tau_i-\tau_j)$ and telescope $\tau_i-\tau_j$ across every division between $i$ and $j$. At each division the product of the two vertical sums is $-Y_i^2$. The loss from alternating direction choices is thus explicit.

For these cutoffs $6\tau_i$ is integral. After selecting a prefix, let $a$ be its unsigned resultant, $t$ its signed resultant, and $z$ the prefix's sum of both determinant expressions on the right-hand side of the first formula. Let $b$ be the sum of all remaining upper-half-plane vectors at full capacity and $u$ their internal determinant sum. With $r=6\tau_i$ for the next slope, an upper bound on $12F$ is

$$ 6z-6t_xt_y+r t_y^2+6(\det(a,b)+u). $$

To see this directly, append multiplier $k$ at slope $v$ and write $b'$ for the remaining full-capacity resultant. The decrease in this bound is

$$ 6(m-|k|)\big(\det(a,v)+\det(v,b')\big)
       +(r-r')\big(t_y+ky\big)^2 \ \ge 0. $$

Both determinants are nonnegative by the slope ordering. At a closed terminal word the bound is exactly $12F$. A prefix with bound below $12(L+1)$ therefore cannot disprove the integer upper bound $F\le L$. All other branches continue to every permitted multiplier or reach a terminal closure check.

The [soundness proof](ClosedWordBounds.lean) derives this decrease, connects the accumulated score to the half-list shoelace formula in [AreaIdentities.lean](AreaIdentities.lean), and proves that a successful Boolean check bounds every closed coefficient word. It also checks a necessary projection bound for closing the remaining edges. The [finite checks](SharpAreas.lean) certify the three corrected upper bounds 155, 331 and 384 and matching words. The [full table theorem](AllCutoffs.lean) proves matching upper and lower bounds on the coefficient optimum for every integer cutoff from 0 to 16. It verifies that the direction table includes each admissible primitive representative at exactly its allowable capacity. The step from arbitrary simple polygons to angular order is the geometric argument in the [original note](lattice-dido.md).

With the project's pinned Mathlib environment, compile the four modules in dependency order. This audit uses the Lean kernel and the standard axioms of Mathlib.

~~~sh
export LEAN_PATH=".:$LEAN_PATH"
lake env lean -DautoImplicit=false -DwarningAsError=true -o AreaIdentities.olean AreaIdentities.lean
lake env lean -DautoImplicit=false -DwarningAsError=true -o ClosedWordBounds.olean ClosedWordBounds.lean
lake env lean -DautoImplicit=false -DwarningAsError=true -o SharpAreas.olean SharpAreas.lean
lake env lean -DautoImplicit=false -DwarningAsError=true AllCutoffs.lean
~~~

The same signed-loss identity yields an [eventual classification of the maximizing magnitude patterns](EventualRigidity.md).
