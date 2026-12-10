# An eventual covering-radius formula for every fixed base lattice

Let \(B\) be any fixed full Euclidean lattice of positive rank \(m\), let \(\rho\) be its covering radius, and let \(G=B/2B\). For all sufficiently large \(n\),
\[
        \rho(D_n\otimes B)^2=n\rho^2+C(B).
\]
The constant \(C(B)\) is the result of a finite calculation in the base lattice. Moreover, every deep hole for sufficiently large \(n\) is a tuple of deep holes of \(B\), and the finite checksum recurrence in [the main note](README.md) decides which tuples attain equality. One obtains a maximizing tuple by repeating a single base deep hole, then translating one coordinate by a lattice vector. This gives one increasing sequence \(L_n=D_n\) for the [tensor-product question](https://mathoverflow.net/questions/375052).

## Computing the constant

List one representative \(h\) of each deep-hole class modulo \(B\). There are finitely many, since maxima of distance in the Voronoi cell of zero must be vertices of that polytope. Fix a nearest site \(b_h\) at \(h\). For every \(r\in G\) define the nonnegative weight
\[
 w_h(r)= d(h,b_h+r+2B)^2-\rho^2 .
\]
In particular \(w_h(0)=0\). In the finite graph with vertex set \(G\), allow an edge of weight \(w_h(r)\) from \(s\) to \(s+r\) for each \(r\). Write \(\ell_h(t)\) for the shortest-path distance from zero to \(t\). Then
\[
                   C(B)=\max_{h,\,t\in G}\ell_h(t).
\]
The calculation requires closest-site queries only for the base lattice \(2B\). A shortest path can be taken to use at most \(k=m\) steps. Among minimum-cost paths choose one with the fewest steps. Its step residues must be linearly independent over the binary field, since removing a dependent sublist preserves the total residue and cannot raise the cost. The constant is zero exactly when at every deep hole the nearest-site differences span \(G\). More generally, the zero-cost vertices form the subgroup spanned by the nearest residues relative to \(b_h\); the shortest-path calculation can be done in the quotient by this subgroup. Changing \(b_h\) to another nearest site shifts every available step by a zero-cost vertex. This preserves all quotient costs and all the shortest-path distances.

## Lower bound and a deep-hole construction

Choose \(h,t\) attaining the indicated maximum. Given \(n\), choose \(b\in B\) such that \(nb_h+b+t\equiv0\pmod{2B}\). In the tuple \((h+b,h,\ldots,h)\), the independent nearest-site baseline costs \(n\rho^2\). Any tensor-lattice point must make residue changes with sum \(t\). Their total excess over that baseline is at least \(\ell_h(t)=C(B)\). For \(n\ge k\), take a shortest path and pad with zero steps to get equality at this tuple.

## Uniform control near a deep hole

For \(x\) in the ambient space put \(\delta(x)=\rho^2-d(x,B)^2\). At every deep hole \(h\), the vectors \(h-b\) for \(b\) nearest to \(h\) contain zero in the interior of their convex hull. Otherwise a supporting hyperplane provides a unit direction \(v\) with all \(\langle h-b,v\rangle\ge0\). For small positive \(t\), every one of these squared distances at \(h+tv\) increases by at least \(t^2\). The other sites stay farther than \(\rho\) by local finiteness. This contradicts the definition of \(\rho\).

Compactness of the unit sphere now gives \(c_h>0\) such that in every unit direction \(v\) at least one of these sites satisfies \(2\langle h-b,v\rangle\le-c_h\). Consequently \(\delta(h+z)\ge c_h\|z\|-\|z\|^2\). In a sufficiently small neighborhood of \(h\), the distance to \(h\) is bounded by a constant times \(\delta\).

For each deep-hole representative \(h\) and each \(r\in G\) fix a site \(b_{h,r}\in b_h+r+2B\) attaining \(w_h(r)\). There is a constant \(K\) and an assignment to each \(x\) of a representative \(h\) and translation \(v\in B\) with
\[
     \|x-(v+b_{h,r})\|^2 \le d(x,B)^2 + w_h(r)+K\delta(x)
              \qquad(r\in G).
\]
Near a deep hole, translate back to its representative. Both squared distances in their difference are locally Lipschitz, agree up to \(w_h(r)\) at the representative, and the preceding estimate controls displacement by \(\delta\). Away from these neighborhoods, restrict to a bounded fundamental region; the deficit has a positive minimum and the finitely many site distances stay bounded. Extending by translations gives one \(K\) for the whole space.

## The upper bound

Let \(J\) be the number of deep-hole classes and \(\Delta=\sum_i\delta(x_i)\). Some class \(h\) is assigned to at least \(n/J\) coordinates. When \(n\ge Jk\), pick the \(k\) smallest deficits among these. Their sum is at most \((kJ/n)\Delta\). Use actual nearest sites on every other coordinate. On the chosen coordinates start with the baseline residues \(v_i+b_h\); the checksum that must be supplied is now one element of \(G\). A shortest path there costs at most \(C(B)\). Place its steps on distinct chosen coordinates, padding with zero steps, using the corresponding sites \(v_i+b_{h,r}\). The interpolation bound gives
\[
 d(x,D_n\otimes B)^2\le n\rho^2+C(B)-(1-KkJ/n)\Delta .
\]
This proves the formula when \(n\ge Jk\) and \(n>KkJ\), and forces all coordinates of every maximizer to be deep holes. The exact test on those tuples is finite modulo \(D_n\otimes B\): choose their base-hole classes, try each lift of the total residue in \(G\), and compute the minimum cost by the recurrence. The bound here serves to prove stabilization. The [Gosset calculation](README.md) gives a much smaller explicit cutoff using the eight-dimensional affine simplex. The [Leech calculation](Leech.md) checks all 23 affine isometry types from Shimada's data. Shortest-path diameters are invariant under affine lattice isometries, so those types suffice for the maximum even though the number of translation classes is larger. The maximum is two, uniquely attained by the type \(A_1^{24}\). Thus \(\rho(D_n\otimes\Lambda_{24})^2=2n+2\) for all sufficiently large \(n\), in the normalization of Leech minimum squared norm four. The proof gives a finite bound depending on the interpolation constants; we have not evaluated its numerical value for the Leech lattice.

