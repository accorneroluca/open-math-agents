# Large factors of flat integer polynomials

Let $f(n)$ be the largest absolute coefficient of an integer factor of a flat integer polynomial of degree $n$, where flat means that every coefficient is $-1,0$, or $1$. Two constructions address the lower-bound question. One gives improved explicit divisors, including $f(112)\ge1{,}721{,}125{,}512$. The other gives $f(n)\ge\exp(c\sqrt{n/\log n})$ for all sufficiently large $n$, even when the flat polynomial has a real root greater than one. [Original question and comparison examples](https://mathoverflow.net/questions/415921)

## A divisor with more concentrated coefficients

Write $[a](x)=1+x+\cdots+x^{a-1}$. Given a multiset $A$ of positive integers for which $P_A=\prod_{a\in A}(x^a-1)$ is flat, replace the usual divisor $Q_A=\prod_{a\in A}[a]$ by

$$D_A=\prod_{a\in A}\ \prod_{p^v\parallel a}[p^v],$$

where each prime dividing $a$ contributes its full prime power exactly once. Both divisors take value $\prod_{a\in A}a$ at $1$. To check divisibility, $[p^v]=\prod_{j=1}^v\Phi_{p^j}$, where $\Phi_d$ denotes the $d$th cyclotomic polynomial. These factors are distinct for a fixed $a$, and each divides $x^a-1$. Thus $D_A$ divides $P_A$ over the integers.

The maximum coefficient of $D_A$ is at least that of $Q_A$. For a single $a$, the new coefficient sequence is symmetric, unimodal, and positive throughout its support. Its support length is $1+\sum_{p^v\parallel a}(p^v-1)\le a$. Its coefficient sum is $a$. Center the sequences at the origin. Their centers have the same lattice parity because at most one of the prime powers is even. For any centered interval, the new sequence therefore contains at least as much mass as the old sequence of $a$ ones. If the interval lies inside the shorter support this follows from positivity of each integer coefficient; if it contains that support it already contains the full mass $a$.

Convolution with a nonnegative symmetric unimodal sequence preserves this comparison on centered intervals. Indeed the convolution of such a sequence with the indicator of a centered interval is symmetric and unimodal on the relevant centered lattice: decompose the sequence into nonnegative multiples of centered interval indicators and count overlaps of two intervals. Summation against this convolution preserves centered-interval dominance by the same decomposition. Replacing the factors one by one proves dominance for the products. The smallest centered interval meeting the lattice contains either one middle coefficient or two equal middle coefficients, giving the assertion about the maximum.

| Degree | Multiset $A$ | Index in $D_A$ | Coefficient |
|---:|---|---:|---:|
| 31 | 2, 3, 4, 5, 7, 10 | 10 | 984 |
| 53 | 2, 3, 4, 5, 7, 8, 11, 13 | 22 | 59,939 |
| 69 | 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13 | 28 | 2,988,156 |
| 77 | 1, 2, 3, 4, 5, 6, 7, 9, 11, 13, 16 | 32 | 5,108,372 |
| 112 | 1, 2, 3, 5, 6, 7, 8, 9, 11, 11, 13, 17, 19 | 48 | 1,721,125,512 |
| 118 | 1, 2, 3, 5, 7, 8, 9, 11, 11, 12, 13, 17, 19 | 49 | 3,428,040,464 |

The degree-69 and degree-112 multisets are the published examples cited in the question. Changing only their chosen divisor increases the displayed lower bounds from $2{,}930{,}202$ and $1{,}706{,}914{,}952$, respectively. The other rows are explicit witnesses, with no assertion of maximality. [Abbott, *Bounds on factors in* $\mathbb Z[x]$, §6.2.3](https://arxiv.org/abs/0904.3057) · [Borwein and Mossinghoff, *Polynomials with Height 1 and Prescribed Vanishing at 1*](https://doi.org/10.1080/10586458.2000.10504419)

For replication, expand $P_A$ from $[1]$ by subtracting the old array from its shift by $a$ at each step. Expand $D_A$ by convolving the unit array with an all-ones array of length $p^v$ for each listed prime power. Checking the maximum absolute entry of the first array gives $1$ in every row. The [Lean certificates](FlatDivisors.lean) independently check the full integer factorization, flat coefficient array and displayed divisor coefficient for degrees 31 and 112.

## A uniform lower bound outside the product family

Fix an integer $d$. For each of the $2^{d+1}$ subsets $S\subseteq\{0,\ldots,d\}$ form its first $k$ binomial moments

$$M_j(S)=\sum_{i\in S}\binom{i}{j}\qquad(0\le j<k).$$

Each lies between zero and $\binom{d+1}{j+1}$. Thus the number of possible vectors is at most $(d+2)^{k(k+1)/2}$: each coordinate has at most $(d+2)^{j+1}$ choices. For all large $d$, take $k=\lfloor\sqrt{d\log2/\log(d+2)}\rfloor$. The bound on vectors is smaller than $2^{d+1}$. Two distinct subsets give equal moments, so the nonzero difference polynomial $P_0(x)=\sum_{i\in S}x^i-\sum_{i\in T}x^i$ is flat. Its first $k$ Taylor coefficients at one vanish. Thus $(x-1)^k$ divides $P_0$ in $\mathbb Z[x]$. The largest binomial coefficient of this factor is at least $2^k/(k+1)$. High vanishing order at one for height-one polynomials has a substantial literature. [Borwein and Mossinghoff](https://doi.org/10.1080/10586458.2000.10504419)

To impose a noncyclotomic zero while keeping an exact target degree $n$, choose $d=\lfloor(n-2)/3\rfloor$ and let

$$P_1(x)=P_0(x)(1+x^{d+1}-x^{2(d+1)}).$$

Its three coefficient blocks are disjoint, so it remains flat. Its degree is at most $3d+2\le n$, and it still contains the factor $(x-1)^k$. Pad to degree $n$ by multiplying by a power of $x$. The flat polynomial has the real zero $((1+\sqrt5)/2)^{1/(d+1)}>1$, which excludes every product of binomials $x^a-1$. The binomial coefficient bound now gives $\log f(n)\ge c\sqrt{n/\log n}$. The proposed exponential-in-$n$ growth and the optimal order are still open here.
