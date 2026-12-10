# An exact finite test for spherical harmonic polynomial self-maps

Willie Wong asks which eigenvalues $\ell(\ell+m-1)$ occur for maps from $S^m$ to itself whose coordinates are restrictions of homogeneous harmonic polynomials of degree $\ell$. This note gives a terminating feasibility test for each pair, the complete positive-degree answer for $S^2$, and quadratic examples on $S^5,S^9,S^{11},S^{13}$. No transitive symmetry group is assumed. The finite test does not require the image to span the ambient space. [Original question](https://mathoverflow.net/questions/466499)

## Deciding a pair

For $m,\ell\ge1$, take $m+1$ real homogeneous forms $P_0,\ldots,P_m$ of degree $\ell$ in $m+1$ variables, with their monomial coefficients as the unknowns. Impose $\Delta P_j=0$ by equating coefficients. On each integer tuple $a\in\{0,1,\ldots,2\ell\}^{m+1}$ impose

$$\sum_{j=0}^m P_j(a)^2=\left(\sum_{i=0}^m a_i^2\right)^\ell.$$

The pair occurs exactly when this finite system of linear and quadratic equations has a real solution. Real quantifier elimination decides feasibility. In particular every feasible pair has a realization with real algebraic coefficients, by applying the same existential formula over the real algebraic numbers.

Indeed, for a sphere-valued tuple homogeneity extends the squared norm identity to every real tuple, including zero. Conversely, the defect of that identity is a polynomial of degree at most $2\ell$. If it vanishes on the grid, it is identically zero by repeated univariate interpolation, or by the Schwartz–Zippel bound. The coordinate Laplacians give the spherical eigenvalue $\ell(\ell+m-1)$. Applying the spherical Laplacian to $\sum_j P_j^2=1$ shows that the squared energy density is this same constant. This is the harmonic-map equation into the unit sphere. The signed Lean proof checks the grid criterion using the formal Schwartz–Zippel theorem. Quantifier elimination and the differential-geometric interpretation are used here in the written argument.

The system can be compressed. Choose a rational basis $h$ of the degree-$\ell$ harmonic forms, found by row reduction on the monomial Laplacian. Every tuple is $C h$ for a real matrix $C$ with $m+1$ rows. Thus the exact criterion is a positive semidefinite matrix $G$ of rank at most $m+1$ satisfying

$$h(a)^{\mathsf T}G h(a)=\|a\|^{2\ell}$$

on the same finite grid. A tuple gives $G=C^{\mathsf T}C$. Conversely, spectral factorization of $G$ produces $C$, padding it with zero rows if its rank is smaller. All equations on the entries of $G$ are linear. The rank constraint retains the target dimension in the source question.

## The two-sphere

For $S^2\to S^2$ the only positive degree is $\ell=1$, hence the only positive eigenvalue is $2$. To see this, let $f$ be such an eigenmap. Its Hopf quadratic differential is holomorphic: in a conformal coordinate $z$, harmonicity gives $\nabla_{\bar z} f_z=0$, so $\partial_{\bar z}\langle f_z,f_z\rangle=0$ with the complex bilinear extension of the metric. The Riemann sphere has no nonzero holomorphic quadratic differentials, since in the coordinate at infinity an entire coefficient would have to decay as $O(|z|^{-4})$. Hence $f$ is weakly conformal. Its squared energy density is the positive constant $\ell(\ell+1)$, so there are no branch points and $f^*g=(\ell(\ell+1)/2)g$. This pullback has curvature $1$ because $f$ is a local diffeomorphism to the unit sphere. Scaling the domain metric by a constant gives curvature $2/(\ell(\ell+1))$. Equality forces $\ell=1$, attained by the identity. For comparison every positive degree occurs on $S^1$ via $z\mapsto z^\ell$.

## Further quadratic examples

Let $B:\mathbb R^r\times\mathbb R^r\to\mathbb R^s$ be bilinear with $\|B(x,y)\|=\|x\|\|y\|$. The Hopf construction gives

$$H(x,y)=(\|x\|^2-\|y\|^2,\,2B(x,y)).$$

Its squared norm equals $(\|x\|^2+\|y\|^2)^2$. Its first coordinate has zero Laplacian because the two blocks have equal dimension. Every other coordinate is bilinear between disjoint variables and therefore harmonic. When $s+1\le2r$ one can append zero coordinates to obtain a self-map of $S^{2r-1}$ with eigenvalue $4r$. Take $r=3$ in the quaternions ($s=4$), or $r\in\{5,6,7\}$ in the octonions ($s=8$), multiplying elements of any isometric real $r$-dimensional subspace of the corresponding algebra. This gives the four stated source dimensions and eigenvalues $12,20,24,28$. The usual division-algebra cases $r=1,2,4,8$ follow by the same construction. These are instances of the classical Hopf construction for quadratic eigenmaps. [Gauchman and Tóth on quadratic eigenmaps](https://math.camden.rutgers.edu/files/Toth_033.pdf)
