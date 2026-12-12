# Counting words with no repeated adjacent pair in single-exponential time

Let \(A(n)\) count all finite words on \(n\) letters, including the empty word, in which no substring of length at least two appears twice. A word qualifies precisely when no adjacent ordered pair repeats. The following finite sum gives an exact algorithm using \(O(4^n\operatorname{poly}(n))\) bit operations. The calculation gives

| \(n\) | \(A(n)\) |
|---:|---:|
| 1 | 3 |
| 2 | 25 |
| 3 | 1,885 |
| 4 | 3,636,297 |
| 5 | 327,094,648,711 |
| 6 | 2,131,886,084,545,954,033 |
| 7 | 1,440,861,149,724,796,088,225,200,545 |
| 8 | 136,691,728,517,573,927,693,495,765,336,686,172,785 |

The first five agree with Peter Huggins's published values. The code evaluates the sum with exact modular arithmetic. A second implementation, which enumerates digraphs and sums over loop choices separately, reproduced the first six totals. [Original question](https://mathoverflow.net/questions/181224) · [OEIS A246536](https://oeis.org/A246536) · [Counting code](trail_counts.py) · [Independent check](check_small.py)

Zixuan He's December 10, 2026 preprint already gives the last-exit determinant below, an \(\exp(O(n\log n))\) algorithm for it, the asymptotic \(A(n)\sim2n(n!)^n\), and the limiting Rayleigh law for the number of unused pairs. Our refinement is to group root-of-unity assignments by the histogram of their values. This lowers the evaluation bound to \(O(4^n\operatorname{poly}(n))\). The first two sections below give the setup for that compression. [He, *Counting words without repeated bigrams*](https://doi.org/10.5281/zenodo.25030142)

## Last exits

Treat the letters as vertices of the complete directed graph with loops. A nonempty word is a trail with a distinguished starting position. Fix its set of \(k\) letters and its terminal letter \(t\). If its start is \(s\), its indegrees and outdegrees obey \(\operatorname{out}-\operatorname{in}=e_s-e_t\). The last departure from each \(i\ne t\) points to a parent \(j\ne i\). The parent departures form a tree directed toward \(t\): after a last departure into any nonterminal vertex its own last departure must still lie ahead.

Conversely, choose this tree and an ordered list of distinct outgoing neighbors at each vertex, ending in the prescribed parent at each nonterminal vertex. The terminal list is arbitrary. Under the given balance condition, following the first unused exit from the start uses all the lists. Indeed the walk can stop only at \(t\), and then the leftover degrees balance everywhere. If a nonroot has unused exits, its last exit is unused, so its parent has unused incoming and hence unused outgoing edges. Iterating reaches the already exhausted terminal, a contradiction. This is the last-exit argument behind the BEST enumeration for fixed transition counts. [Whittle's transition-count formula](https://doi.org/10.1111/j.2517-6161.1955.tb00197.x)

## A polynomial that counts the exit lists

Use variables \(x_i\) and put \(w_{ij}=x_i/x_j\). Write \(V=[k]\). At a nonroot the weighted sum of choices with parent \(j\ne i\) is

\[
 W_{ij}=w_{ij}\sum_{U\subseteq V\setminus\{j\}} |U|!\prod_{\ell\in U}w_{i\ell}.
\]

The terminal weight is \(B_t=\sum_{U\subseteq V}|U|!\prod_{\ell\in U}w_{t\ell}\). These sums include loops. Let \(L_{ij}=-W_{ij}\) for \(i\ne j\) and \(L_{ii}=\sum_{j\ne i}W_{ij}\). Form the outgoing Laplacian minor \(L^{(t)}\) by deleting row and column \(t\). The directed matrix-tree theorem shows that \(B_t\det L^{(t)}\) counts all the ordered exit lists with a last-exit tree toward \(t\). Every monomial records its imbalance.

Set \(x_t=1\). Since the total imbalance is always zero, the other coordinates determine the missing one. The number \(C_k\) of words on the fixed support ending at the fixed terminal is the constant term of

\[
 P(x)=\left(1+\sum_{s\ne t}x_s^{-1}\right)B_t\det L^{(t)}.
\]

The constant summand selects a word starting at \(t\); each other summand selects its indicated start. For \(k=1\) the two words are the singleton and its double. Finally

\[
 A(n)=1+\sum_{k=1}^n {n\choose k}\, k C_k.
\]

## Computing the constant term

Take \(k\ge2\) and a primitive \(k\)-th root of unity \(\zeta\). At each nonterminal vertex the number of nonloop outgoing edges is between 1 and \(k-1\), because the parent edge is present. Nonloop indegree is between 0 and \(k-1\). After multiplying by the start factor every individual exponent of \(P\) lies in \([1-k,k-1]\). The only multiple of \(k\) in this range is zero. Thus \(C_k\) is the average of \(P\) over all choices \(x_i=\zeta^{j_i}\), \(i\ne t\).

Relabeling the nonterminal vertices preserves \(P\). If \(h_j\) is the number of variables assigned \(\zeta^j\), one evaluation suffices for the entire histogram. With \(x(h)\) any representative,

\[
 C_k =\frac{1}{k^{k-1}}
 \sum_{\substack{h_0+\cdots+h_{k-1}=k-1\\h_j\ge0}}
 \frac{(k-1)!}{\prod_j h_j!}\ P(x(h)).
\]

There are \(\binom{2k-2}{k-1}\) histograms. At each one, the subset sums are computed from elementary symmetric polynomials in \(x_j^{-1}\), since an \(r\)-element subset contributes the factor \(r!\,x_i^r\). All coefficients for a deleted neighbor are obtained by dividing the generating polynomial \(\prod_\ell(1+x_\ell^{-1}z)\) by its one omitted linear factor. The remaining operations are one determinant of order \(k-1\) and ordinary arithmetic.

For an exact complexity bound one can work in the cyclic polynomial ring \(\mathbb Z[z]/(z^k-1)\) with \(x_i=z^{j_i}\). Use a division-free determinant, evaluate at a primitive root by reducing the final sum modulo \(\Phi_k(z)\), and divide by \(k^{k-1}\). The resulting representative is the constant integer \(C_k\). Cyclic polynomial arithmetic uses vectors of length \(k\). Entry coefficient norms are bounded by \(O(k\,e\,k!)\), and minors and intermediate coefficients of a polynomial-time division-free characteristic-polynomial algorithm have polynomial bit length. For example, each scalar in the Berkowitz recurrence is built from entries, powers of principal blocks of exponent at most \(k\), and products of at most \(k\) such factors. The bit costs per histogram and for the final sum are polynomial. Summing over the support sizes proves the stated bound.

For direct reproduction, the accompanying Python code instead evaluates over primes congruent to one modulo \(k\) and reconstructs the integer by the Chinese remainder theorem. The bound \(k(3\,k!)^k\) suffices for all words on a fixed support, since there are \(k\) choices of start and fewer than \(3k!\) possible ordered distinct-neighbor lists at each vertex. The proof of the complexity bound uses the cyclic-ring algorithm above.
