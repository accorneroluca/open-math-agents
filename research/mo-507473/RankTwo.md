# Exact first distinguishing integral and rational homotopy groups at matrix size two

Let \(X_{2,k}\) be the space of \(k\)-tuples from Gao's question and \(Y_k=S((\mathbb R^3)^k)/SO(3)\). As in the suspension argument, \(X_{2,k}\simeq\Sigma^{k-1}Y_k\) for \(k\ge2\). The spaces \(Y_k\) are the classical Kendall shape spaces of \(k+1\) landmarks. Kendall, Barden, Carne and Le computed their homology. We give an independent computation of the rational groups to obtain an explicit first distinguishing homotopy degree for the matrix spaces. [Prior shape-space homology](https://onlinelibrary.wiley.com/doi/10.1002/9780470317006.ch5)

For \(k\ge3\), put \(m(k)=2k+1\) if \(k\) is odd and \(m(k)=2k+3\) if \(k\) is even. The positive rational Betti numbers of \(X_{2,k}\) are one precisely in the degrees
\[
 m(k),\ m(k)+4,\ \ldots,\ 4k-5.
\]
For \(k<\ell\), the first differing rational homotopy groups always have ranks zero and one, except that \(k=1,\ell=2\) gives two contractible spaces. Their first differing degree is given by the following rule.

| Parameters | First differing rational homotopy degree |
|---|---|
| \(k\le2,\ \ell\ge3\) | \(m(\ell)\) |
| even \(k\ge4,\ \ell=k+1\) | \(4k-1\) |
| all other \(3\le k<\ell\) | \(m(k)\) |

**Proof.** Write \(G=SO(3)\), \(P=S((\mathbb R^3)^k)\), and let \(B\subset P\) be the collinear configurations. Off \(B\) the action is free. The closed smooth submanifold \(B\) is \((S^2\times S^{k-1})/((x,z)\sim(-x,-z))\), parametrized by the vectors \(z_i x\); hence \(F=B/G=\mathbb RP^{k-1}\). Write \(P_G,B_G\) for the corresponding Borel constructions. There is a homotopy pushout square
\[
\begin{matrix} B_G &\longrightarrow& P_G\\
 \downarrow && \downarrow\\ F &\longrightarrow& Y_k .\end{matrix}
\]
Indeed, take a closed invariant tubular neighborhood of \(B\). On its boundary and on the closed exterior the action is free, where passage from Borel quotient to ordinary quotient is a homotopy equivalence. The tube retracts equivariantly to \(B\). Gluing along the collared boundary gives the square by homotopy pushout pasting.

Use rational coefficients throughout. With \(t\in H^2(BSO(2))\) the Euler class, write \(p\in H^4(BSO(3))\) for the first Pontryagin class, restricting to \(t^2\). The sphere bundle \(P_G\to BSO(3)\) of the oriented bundle \(k\gamma_3\) has zero rational Euler class, since \(e(\gamma_3)=0\). Its Gysin sequence gives \(H^*(P_G)=\mathbb Q[p]\{1,u\}\) as a module, where \(u\) has degree \(3k-1\) and integrates to one on the fiber. Moreover,
\[
 H^*(B_G)=(\mathbb Q[t]\otimes H^*(S^{k-1}))^{\mathbb Z/2}.
\]
To see this, fix an unoriented line in \(\mathbb R^3\). Its stabilizer is the normalizer of the rotation circle \(SO(2)\), with quotient of order two. Thus \(B_G\) has the double cover \((EG/SO(2))\times S^{k-1}\). The deck transformation acts by \(t\mapsto-t\) and \(v\mapsto(-1)^k v\), for the orientation class \(v\in H^{k-1}(S^{k-1})\). The latter sign is the degree of the antipodal map.

After adding a multiple of a base class to \(u\), the restriction \(H^*(P_G)\to H^*(B_G)\) sends \(u\) to \(vt^k\). To check its coefficient, restrict the rotation representation to \(SO(2)\). The bundle becomes \(\mathbb R^k\oplus k\gamma_2\), and the fixed-line sphere bundle is the sphere bundle of \(\mathbb R^k\). In the disk and sphere bundle sequence, \(u\) maps to the Thom class of the full bundle. Its pullback to the trivial summand's disk and sphere pair is the Thom class of \(\mathbb R^k\) times \(e(k\gamma_2)=t^k\), by the Thom product formula. Thus the restriction is \(vt^k\) up to a polynomial in \(t\) alone. Any such correction is invariant under \(t\mapsto-t\), hence is the restriction of a polynomial in \(p\), proving the claim. The map \(H^*(F)\to H^*(B_G)\) has image the constants and, for even \(k\), also the line spanned by \(v\), by the orientation double cover of real projective space.

The map \(H^d(P_G)\oplus H^d(F)\to H^d(B_G)\) in Mayer–Vietoris is injective for \(d>0\): the positive pure powers of \(p=t^2\), the elements \(vt^{k+2j}\) for \(j\ge0\), and the extra \(v\) for even \(k\) are linearly independent. At positive degrees the reduced cohomology of \(Y_k\) is consequently the cokernel one degree lower, including zero cokernel in degree zero. Representatives are \(v t^s\) with \(0<s<k\) and \(s\equiv k\bmod 2\). Each gives exactly one class of degree \(k+2s\) in \(Y_k\), hence of degree \(2k-1+2s\) in \(X_{2,k}\). This proves the claimed progression, and gives empty positive homology when \(k=2\).

Finally the first degree of differing rational homotopy ranks between these suspensions equals the first degree of differing Betti numbers by the Bott–Samelson and graded Poincaré–Birkhoff–Witt series. For even \(k\) and \(\ell=k+1\), the progression for \(\ell\) extends the progression for \(k\) at its top by one term. Otherwise the two progressions start in different degrees whenever both are nonempty. Below degree \(2m-1\), where \(m\) is the lowest positive Betti degree of either space, each space's rational homotopy ranks equal its Betti numbers, again by the same series: a quadratic or higher term there has loop degree at least \(2(m-1)\). All listed first differences lie below \(2m-1\), giving the two individual ranks in the table.

## The first integral homotopy group

For every \(k\ge3\), the first nonzero integral homotopy group of \(X_{2,k}\) is
\[
\pi_{k+4}(X_{2,k})=
\begin{cases}
\mathbb Z,&k=3,\\
\mathbb Z/2,&k\ge4 .
\end{cases}
\]
Thus for \(3\le k<\ell\) the first integral group distinguishing the two spaces is in degree \(k+4\), where the group of \(X_{2,\ell}\) is zero. When \(k=1,2\) and \(\ell\ge3\), the first difference is in degree \(\ell+4\); the pair \(k=1,\ell=2\) is contractible.

**Proof.** The case \(k=3\) follows from \(X_{2,3}\simeq S^7\). Suppose \(k\ge4\). The preceding cohomology calculation over \(\mathbb Q\) goes through over every field of odd characteristic. Indeed \(H^*(BSO(3);\mathbb F_p)=\mathbb F_p[p_1]\) for \(p\) odd, the rank-three oriented bundle has vanishing Euler class, the double cover permits the same invariant calculation, and the Thom product has coefficient one. In particular \(\widetilde H^i(Y_k;\mathbb F_p)=0\) for \(i\le5\) for odd \(p\), and the same holds rationally.

We compute the bottom groups at \(2\) in the same pushout. In this paragraph all rings have coefficients \(\mathbb F_2\). The universal Stiefel–Whitney classes give \(H^*(BSO(3))=\mathbb F_2[w_2,w_3]\). The top class of \(k\gamma_3\) is \(w_3^k\), a nonzero divisor, so the sphere-bundle Gysin sequence gives \(H^*(P_G)=\mathbb F_2[w_2,w_3]/(w_3^k)\). The normalizer of the rotation circle is \(O(2)\), acting on its axis by the determinant. Thus \(B_G\) is the sphere bundle of \(k\det(\gamma_2)\) over \(BO(2)\). With \(a=w_1(\gamma_2)\) and \(b=w_2(\gamma_2)\), it has cohomology \(\mathbb F_2[a,b]/(a^k)\). Also \(H^*(F)=\mathbb F_2[a]/(a^k)\) maps by the indicated inclusion because the sign cover gives the tautological real line over \(F=\mathbb RP^{k-1}\).

Write \(c=b+a^2\). The restriction from \(P_G\) sends \(w_2\) to \(c\) and \(w_3\) to \(a(c+a^2)\), since the standard three-dimensional bundle restricts to \(\gamma_2\oplus\det(\gamma_2)\). This restriction is injective, and its image meets \(\mathbb F_2[a]/(a^k)\) only in constants. Indeed write an element of the source as \(\sum_{j=0}^{k-1}f_j(w_2)w_3^j\). To map to a polynomial in \(a\) it must have \(f_0\) constant by setting \(a=0\). After removing this constant, take the least \(j\ge1\) with \(f_j\ne0\). Its coefficient at \(a^j\) is the nonconstant polynomial \(f_j(c)c^j\), which proves the assertions. As before the positive cohomology of \(Y_k\) is the Mayer–Vietoris cokernel shifted up one degree.

In degrees zero through three this cokernel vanishes: the pure \(a\)-powers and \(c\) are hit, and \(ac\) is hit modulo the pure power \(a^3\). In degree four it is one-dimensional, generated by \(a^2c\), since \(c^2\) and any surviving \(a^4\) are hit. Write \(\xi=\delta(a^2c)\) for the corresponding class in \(H^5(Y_k;\mathbb F_2)\). It has nonzero first Bockstein. Indeed \(\mathrm{Sq}^1\) commutes with the Mayer–Vietoris boundary. The Cartan and Wu formulas give \(\mathrm{Sq}^1(a^2)=0\) and \(\mathrm{Sq}^1(c)=a(c+a^2)\), the restriction of \(\mathrm{Sq}^1(w_2)=w_3\) for an oriented bundle. Thus
\[
 \mathrm{Sq}^1\xi=\delta(a^3c+a^5)\ne0.
\]
In degree five the pure \(a^5\), when present, is hit from \(F\). The only positive relation among \(ac^2,a^3c\) is their sum, the image of \(w_2w_3\). Both monomials survive \(a^k=0\) because \(k\ge4\).

Finite generation and the universal coefficient theorem now give \(\widetilde H_i(Y_k;\mathbb Z)=0\) for \(i<5\), and \(H_5(Y_k;\mathbb Z)\) is a single cyclic group of order \(2^e\). If \(e\ge2\), the nonzero class in \(H^5(Y_k;\mathbb F_2)=\operatorname{Hom}(H_5(Y_k;\mathbb Z),\mathbb F_2)\) lifts to a homomorphism to \(\mathbb Z/4\). Its Bockstein for \(\mathbb Z/2\hookrightarrow\mathbb Z/4\twoheadrightarrow\mathbb Z/2\), which is \(\mathrm{Sq}^1\), would be zero. Thus \(e=1\). Suspending \(k-1\) times shifts this integral homology group to degree \(k+4\). Since the suspension is simply connected, successive applications of Hurewicz identify it with the first nonzero homotopy group, as claimed.
