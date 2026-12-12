# Six points in the unit disk, and strict local maximizers for every larger size

Let $H_n$ denote the maximum length of a shortest open Euclidean Hamilton path through $n$ points of the closed unit disk, as in the [original question](https://mathoverflow.net/questions/484277/longest-tsp-in-the-unitary-disc).

**Theorem.** $H_6=2+6\sin(\pi/5)=2+3\sqrt{(5-\sqrt5)/2}$. The unique maximizing configuration up to isometry and relabeling is a regular inscribed pentagon and its center.

**Local theorem.** For every $m\ge4$, the regular inscribed $m$-gon with its center is a strict local maximizer of the shortest path length, modulo rotations and relabeling.

## The local inequality

Write $\alpha=2\pi/m$, $s=2\sin(\alpha/2)$ and $c=\cos(\alpha/2)$. The exact value of the shortest path at the proposed local maximizer is

$$ L_m=\min\{1+(m-1)s,\;2+(m-2)s\}. $$

The two cases follow by counting spokes and boundary edges according to whether the center is a path endpoint. Each lower bound is attained by using polygon sides for all boundary-to-boundary edges.

Initially keep the outer vertices on the circle. Rotate the first to angle zero. Perturb the vertex angles to $i\alpha+\delta_i$ and move the center to $p$. Set $\delta_0=0$, $d_i=\delta_{i+1}-\delta_i$ cyclically, $\Delta=\max|\delta_i|$, $r=|p|$, and let $u_i$ denote the original unit vertices. The perturbed consecutive edge lengths are at most $s+c d_i$ by concavity. Every spoke at $i$ has length at most

$$1-u_i\cdot p+\Delta r+r^2/2.$$

This follows by applying $\sqrt{1+t}\le1+t/2$ and using that the displacement of the unit vertex is at most $|\delta_i|$.

For $4\le m\le6$ we have $s\ge1$ and $L_m=2+(m-2)s$. Given any two different sides $i,j$ (side $i$ goes from $i$ to $i+1$), delete them and insert the two spokes at the ends of side $i$. This connects the two remaining components into a Hamilton path, including when one component is a singleton. If $v_i=(u_i+u_{i+1})/(2c)$ and

$$ e=\max_{i\ne j}\{d_i+d_j+2v_i\cdot p\}, $$

the shortest path is therefore bounded above by

$$ L_m-ce+(2\Delta+r)r. $$

Let $a=\max_i d_i\ge0$ and $b$ be the second largest $d_i$, counted with multiplicity. Since $\sum_i d_i=0$, we have $b\ge-a/(m-1)$. Averaging $d_i+\max_{j\ne i}d_j+2v_i\cdot p$ over $i$ gives

$$ e\ge ((m-1)a+b)/m\ge (m-2)a/(m-1). $$

Also $d_i+\max_{j\ne i}d_j\ge-(m-2)a$ for each $i$, since this is the sum of two different gaps and the other $m-2$ sum to at most $(m-2)a$. Some $v_i$ makes an angle at most $\pi/m$ with $p$. Thus $2cr\le e+(m-2)a\le me$. Whenever

$$ 2\Delta+r < 2c^2/m, $$

we obtain a strict upper bound below $L_m$ if $r>0$. If $r=0$ and any $d_i\ne0$, then $a>0$ and the bound is again strict. With all gaps unchanged and $p=0$, the normalized configuration is the original one.

For $m\ge7$, we have $s<1$ and $L_m=1+(m-1)s$. Delete a side $i$ of the cycle and add a single spoke from $p$ to whichever endpoint gives the better bound. This gives

$$ H(\text{configuration})\le L_m-e'+(\Delta+r/2)r,\qquad
e'=\max_i\{c d_i+\max(u_i\cdot p,u_{i+1}\cdot p)\}. $$

Averaging and using $\sum u_i=0$ shows $e'\ge (2m)^{-1}\sum_i|(u_i-u_{i+1})\cdot p|$. Along the polygon the absolute projection increments sum to at least twice the difference between the maximum and minimum projections. The polygon contains the disk of radius $c$, so this difference is at least $2cr$. Hence $e'\ge 2cr/m$. The bound is strict when $r>0$ and $\Delta+r/2<2c/m$. For $r=0$ and any nonzero gap perturbation, $e'=c\max d_i>0$.

The full disk permits inward radial perturbations as well. In a sufficiently small neighborhood, moving any outer vertex radially outward toward the circle increases its distance to every other vertex. Indeed, the radial derivative has the sign of $\rho-u\cdot q$ at $\rho u$, which is strictly positive at the original configuration for every other vertex $q$. Finitely many such strict inequalities persist throughout a neighborhood, including all intermediate radial projections after shrinking the neighborhood. If any outer radius is less than one, projecting the outer vertices to the circle strictly increases every path length. The two angular arguments now give the local theorem in the full disk.

## The global bound for six

The compactness, distinctness, exposure and enclosing-disk arguments of the [five-point proof](FivePoints.md) apply for arbitrary $n$. Thus a maximizer is noncollinear, its hull vertices lie on the circle, the other points belong to their polygon, and every circular gap is at most a half turn. Six boundary points give a path of length at most $10\sin(\pi/6)=5<L_5$, by the cyclic perimeter bound and $s>1$.

For $k=3,4,5$ hull vertices the [primary verifier](verify-six-seven.js) and an [independent rational verifier](six-audit.py), which imports [rational arc arithmetic](independent.py), use the same interval-containment principles as in the five-point proof. Rotate, relabel and reflect so the last gap is largest and the first gap is at most the penultimate gap. The first is therefore at most one third of a turn. In turns the last vertex is in $[1/2,1-1/k]$, each intermediate angle is in $[0,1-1/k]$, and the other Cartesian points are ordered by increasing first coordinate. These boxes cover every extremal candidate.

Cells with five boundary vertices are covered by the local theorem whenever every angular error is at most $1/96$ of a turn and both coordinates of $p$ have absolute value at most $1/16$. Indeed $2\Delta+r\le\pi/24+\sqrt2/16<1/4<2\cos^2(\pi/5)/5$. Every other terminal cell is geometrically excluded or has an explicit path upper bound strictly below $L_5$. At integer scale $S$ the strict comparison threshold is

$$ 2S+3\left\lfloor\sqrt{(5S^2-S\lceil S\sqrt5\rceil)/2}\right\rfloor < S L_5. $$

| Hull vertices | Primary cells | Primary local cells | Independent cells | Independent local cells |
|---:|---:|---:|---:|---:|
| 3 | 180,607 | 0 | 162,287 | 0 |
| 4 | 233,403 | 0 | 223,913 | 0 |
| 5 | 162,433 | 618 | 179,375 | 1,197 |

Both covers have zero unresolved cells. Run them with the following commands.

~~~text
node verify-six-seven.js 6
python six-audit.py
~~~

The local inequality gives equality only at the centered regular pentagon, completing the proof.
