# Sampling an affine regular polygon from five distinct vertices

The input oracle returns independent uniform vertices of an unknown polytope. The number of vertices is known. The question asks for useful geometric promises under which one can draw a uniform point of the solid with subexponential work. For an unknown nonsingular affine image of a regular \(m\)-gon, \(m\ge5\), five distinct vertex samples suffice. The procedure also works for products in known coordinate blocks. [Original question](https://mathoverflow.net/questions/161218)

## Planar algorithm

1. Draw vertices until five distinct points have appeared. Find the conic through them by solving five homogeneous linear equations in the six coefficients of a quadratic.
2. Write the resulting ellipse as \((x-c)^\top B(x-c)=1\) with \(B\) positive definite. Apply \(x\mapsto B^{1/2}(x-c)\). If \(u\) is the image of the first vertex, the normalized polygon now has vertices \(R_{2\pi j/m}u\), \(0\le j<m\).
3. Draw \(j\) uniformly from \(0,\ldots,m-1\). With \(a=R_{2\pi j/m}u\) and \(b=R_{2\pi/m}a\), draw a uniform point in \(\operatorname{conv}(0,a,b)\). For example draw two independent uniforms \(U,V\) on \([0,1]\), replace them by \(1-U,1-V\) if their sum exceeds one, and return \(Ua+Vb\). Undo the affine map.

**Identification.** The vertices lie on the affine image of the circumcircle. Pull any interpolating quadratic back to the unit circle. Its restriction is a trigonometric polynomial with frequencies between \(-2\) and \(2\). Multiplying by \(z^2\), \(z=e^{i\theta}\), gives an ordinary complex polynomial of degree at most four. The five vertices give five distinct roots. Hence the quadratic vanishes on the whole circle. In circle coordinates, comparison of the constant, first, and second harmonics shows that it is a scalar multiple of \(x_1^2+x_2^2-1\). This proves uniqueness of the conic and justifies the normalization. An affine map carrying a disk to the unit disk acts orthogonally after the centers are aligned. Both orientations of the normalized polygon therefore give the vertex set in step 2.

**Law and cost.** The origin-to-edge triangles partition the polygon up to their boundaries and have equal areas, so their uniform mixture is uniform. Inverting the affine map preserves normalized area. After \(i\) distinct vertices, a fresh draw gives a new one with probability \((m-i)/m\). The expected number of draws is \(\sum_{i=0}^4 m/(m-i)\le137/12\), uniformly in \(m\). Each further output uses the recovered ellipse and one previously sampled vertex. It requires a random integer of \(O(\log m)\) bits, and no new oracle calls. In the exact-real model with the primitive \(m\)-th root of unity available, repeated squaring evaluates its \(j\)-th power with \(O(\log m)\) multiplications. This is a query bound and real-arithmetic count. Numerical conditioning depends on the sampled points and the affine map.

**Products.** Suppose the unknown body is a Cartesian product in \(r\) known two-dimensional coordinate blocks, each an affine regular \(m_j\)-gon with known \(m_j\ge5\). A product vertex has a uniform vertex in each marginal. Stop when every block has supplied five distinct vertices, recover each factor, and draw independently in them. Product volume gives the uniform law. Five consecutive samples are all distinct in any one marginal with probability at least \(p=5!/5^5\). Across \(k\) disjoint batches the probability that some block still needs samples is at most \(r(1-p)^k\). The expected oracle cost is \(O(1+\log r)\) by summing this bound truncated at one. Thus this class has an exact sampler even when \(\prod_j m_j\) is very large. An arbitrary simplex, when independently promised, also has an exact procedure: collect its \(n+1\) distinct vertices, then use uniform Dirichlet barycentric weights. The latter is a baseline already covered by the project's work on simplex products. [Existing project proof](https://github.com/lefttosolve2/open-math-agents/pull/219662)

## What central symmetry alone permits

Douglas Zare observed that rare vertices can change the hull without being seen in a small oracle sample. Here is a quantitative version with distinct exposed vertices, a known center of symmetry, and full-dimensional, uniformly bounded planar bodies. [Original comment](https://mathoverflow.net/questions/161218#comment411716_161218)

Choose \(k\ge2\) distinct rationals \(t\in[-1/64,1/64]\) including zero. Use the same \(2k\) points \(\pm(1-t^2,t)\) in both instances. Add the pair \((0,\pm1)\) to the first and \((0,\pm9)\) to the second. Write \(K_0,K_1\) for the resulting hulls and \(N=2k+2\). Evenly spaced parameters on \([0,1/64]\) give coordinates of \(O(\log N)\) bits.

Every listed point is exposed. At \((1-t^2,t)\) the functional \((x,y)\mapsto x+2ty\) takes value \(1+t^2\). Its deficit at \((1-u^2,u)\) is \((u-t)^2\); its value on the opposite arc is at most \(-1+3/64^2<0\), and its absolute value on either tip is at most \(18/64\). Central symmetry handles the opposite arc, and the tips uniquely maximize or minimize the vertical coordinate. Both bodies contain the diamond with vertices \((\pm1,0),(0,\pm1)\) and lie in a fixed radius-nine disk. Also \(K_0\subseteq K_1\), \(K_0\subseteq[-1,1]^2\), and \(K_1\) contains the diamond of area \(18\) with tips \((0,\pm9)\). Their normalized uniform laws have total variation distance

\[
  1-\frac{\operatorname{area}(K_0)}{\operatorname{area}(K_1)}
  \ge 1-\frac4{18}=\frac79 .
\]

Couple the uniform vertex oracles by matching the common points and pairing the tips, and give both algorithms the same internal randomness. With a fixed budget of \(q\) calls, a tip is seen with probability at most \(2q/N\). Until the first tip the two transcripts and outputs coincide if the algorithm stops. For a finite-mean stopping rule on the first input, the same bound holds with \(q=\mathbb E_0 T\): the event that the algorithm makes call \(i\) depends on previous draws, so the expected number of tip draws through stopping is \((2/N)\sum_{i\ge1}\Pr_0(T\ge i)\). The coupling inequality and the triangle inequality now give

\[
  \mathbb E_0 T\ \ge\ \frac{N}{2}\left(\frac79-2\varepsilon\right)
\]

for every algorithm with total variation error at most \(\varepsilon\) on both inputs. In particular any fixed error below \(7/18\) costs linearly many vertex queries on this family. The construction uses only the random-vertex oracle; an independent membership or support-function oracle supplies additional information.
