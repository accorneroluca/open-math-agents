# Counting permutations of bounded holeyness

Let \(\delta(S)\) be the number of intervals in \(S\subseteq[n]\), and set \(D(\pi)=\max_S(\delta(\pi S)-\delta(S))\). For each fixed \(k\ge0\), the count \(F_k(n)=|\{\pi\in S_n:D(\pi)\le k\}|\) is eventually a polynomial. We give an exact finite formula valid for every \(n\ge1\). In particular,
\[
F_1(n)=\frac{16n^3-99n^2+101n+222}{3}\qquad(n\ge7).
\]
The six preceding values are \(1,2,6,24,84,242\). We also give an exact algorithm for single cycles and an explicit formula for single cycles of maximal holeyness in every odd size. Helfgott asked both counting questions and gave an exponential upper bound. Alexandersson and Taylor computed the small-size distributions. [Original question and answers](https://mathoverflow.net/questions/340179/how-rare-are-unholey-permutations)

## A bound on the number of breaks

On the positions of \(\pi\), take the consecutive-position edges \(P\) and the edges \(Q\) joining positions whose values differ by one. Write \(R=P\setminus Q\) and \(B=Q\setminus P\). These have the same size \(b\). For a set \(S\) of positions let \(e_R(S)\) count its induced red edges and define \(e_B(S)\) similarly. Counting vertices minus edges in the induced paths gives
\[
D(\pi)=\max_S(e_R(S)-e_B(S)).
\]
Split \(R\) into odd-starting and even-starting edges by their position. One of these matchings has size \(m\ge b/2\). Toss independent fair bits for its pairs and for the remaining singleton positions. Include the two endpoints of a pair together when its bit is one. A matched edge is selected with probability \(1/2\). Every other red edge and every blue edge has selection probability \(1/4\). The expected excess is \(m/4\ge b/8\), proving \(b\le8D(\pi)\).

## A finite formula

The \(b\) breaks partition the word into \(b+1\) maximal runs of consecutive values, increasing or decreasing with unit steps. Each run occupies intervals both in position and in value. Keep singleton runs, and shorten every longer run to its two endpoints, standardizing all values to their new ranks. Neighboring runs remain distinct: a formerly nonconsecutive pair of boundary values has either a whole intervening value interval or an endpoint of one of their runs between it, and that endpoint survives. Conversely, extending any of the two-element runs to an arbitrary length at least two preserves all run boundaries. Runs may be extended independently.

All internal run edges cancel in \(P\cap Q\). The remaining colored edges depend only on the two orders of the runs, their orientations, and which runs are singletons. Positions strictly interior to a run are isolated in the red–blue graph. Thus shortening and re-extending preserve \(D\) exactly. The reduced permutation \(\rho\) determines the two orders and orientations, so there is no multiplicity from alternative decompositions.

Let \(c_k(s,l)\) be the number of permutations of length \(s+2l\) with \(D\le k\) having exactly \(s\) singleton runs and \(l\) two-element runs and no other runs. Only \(1\le s+l\le8k+1\) need be checked. For \(l>0\), distributing the \(n-s-2l\) extra entries over the \(l\) runs gives \(\binom{n-s-l-1}{l-1}\) choices if \(n\ge s+2l\), and zero otherwise. For \(l=0\) the contribution is \(\mathbf1_{n=s}\). Equivalently,
\[
\sum_{n\ge1}F_k(n)z^n=\sum_{s,l}c_k(s,l)\frac{z^{s+2l}}{(1-z)^l}.
\]
This computes the coefficients using only permutations of length at most \(16k+2\). In particular the eventual degree is at most \(8k\), and the displayed binomial sum is polynomial for \(n>16k+2\). The run scheme is an instance of signed monotone inflation, a general technique in the enumeration of polynomial permutation classes. [Homberger and Vatter](https://arxiv.org/abs/1308.4946)

For comparison, the degree is at least \(3k\) when \(k\ge1\). Choose \(3k+1\) consecutive blocks of lengths at least two. Leave blocks \(1,4,7,\ldots,3k+1\) in place and swap the two intermediate blocks within each gap, preserving each block's orientation. Each swap breaks three consecutive boundaries. Its three red edges and three blue edges form an alternating six-cycle on distinct endpoints. Components for different swaps are disjoint, including when their separating block has length two. An alternating six-cycle has maximum excess one: a maximizing set can be a union of whole red edges, and each two of its three red edges are joined by a blue edge. Consequently \(D=k\). All original cuts are breaks and are recoverable from the permutation, giving \(\binom{n-3k-2}{3k}\) distinct examples for \(n\ge6k+2\).

## The first nontrivial polynomial

The accompanying program gives these \(c_1(s,l)\). Rows are \(s\) and columns are \(l\).

| \(s\backslash l\) | 0 | 1 | 2 | 3 | 4 |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 2 | 6 | 22 | 8 |
| 1 | 1 | 4 | 32 | 52 | 12 |
| 2 | 0 | 10 | 66 | 52 | 12 |
| 3 | 0 | 20 | 68 | 36 | 0 |
| 4 | 2 | 32 | 38 | 0 | 0 |
| 5 | 4 | 16 | 0 | 0 | 0 |
| 6 | 4 | 0 | 0 | 0 | 0 |

All other entries vanish. Substitution and expansion give the cubic above for \(n\ge10\), and direct evaluation gives the same cubic at \(n=7,8,9\).

The finite verification uses two reductions. First, any \(S\) can be replaced by the union of the endpoints of its induced red edges: red counts stay the same and blue counts can only drop. Thus at most \(2^b\) sets need examination. Second, deleting and standardizing a position cannot increase \(D\). Indeed, fix a witness on the shorter permutation. Let \(a,b\) be the bits of the two neighbors of the deleted position in the position order, and \(c,d\) the corresponding bits in value order, with missing neighbors represented by zeros. Extending by bit \(x\) changes the edge excess by
\[
x(a+b-c-d)-ab+cd.
\]
If \(ab=0\) take \(x=0\); if \(a=b=1\) take \(x=1\), giving \((1-c)(1-d)\ge0\). Inserting the next-largest value into all accepted permutations is therefore exhaustive. The code checks all reduced permutations up to length eighteen and evaluates the resulting formula against the full counts for these sizes.

## The single-cycle restriction

For arbitrary fixed \(k\) the same finite list of reduced permutations gives an exact cycle-count algorithm. Enumerate the length compositions in the formula, inflate the runs, and keep the result precisely when iterating the first position visits all \(n\) positions. Each candidate costs \(O(n)\) operations. This bounds the total time, after the \(k\)-dependent preprocessing, by \(O_k(n^{8k+1})\). In particular it answers the counting problem for \(n\)-cycles by polynomial work in \(n\) for each fixed \(k\).

At \(k=1\) the cycles form only \(O(n^2)\) of the \(F_1(n)\sim16n^3/3\) permutations. Every one of the \(8+12+12=32\) reduced permutations with four nonsingleton runs maps its pair of endpoints onto itself, as verified in the same enumeration. This property survives all run inflations and precludes a single cycle for \(n>2\). Each remaining reduced pattern contributes \(O(n^2)\) candidates. The first cycle counts for \(n=1,\ldots,12\) are \(1,1,2,6,16,35,60,80,118,146,174,214\). The inflations and cycle test are implemented explicitly in the companion program.

There is a closed form in the opposite, maximal-holeyness regime. For \(n=2d+1,\ d\ge1\), the largest possible value of \(D\) is \(d\), and
\[
\#\{\pi:D(\pi)=d\}=((d+1)!)^2,\qquad
\#\{\pi\text{ an }n\text{-cycle}:D(\pi)=d\}
=\left\lfloor\frac{(d+1)^2}{2}\right\rfloor d!(d-1)! .
\]
To attain \(d\), the image must have \(d+1\) runs, which forces the set \(O=\{1,3,\ldots,2d+1\}\). Its preimage must be an interval \(I\) of length \(d+1\). There are \(d+1\) choices for this interval and \((d+1)!d!\) permutations mapping each interval onto \(O\). This proves Alexandersson’s conjectured leading coefficient.

For the cycle count, regard label \(v\) as a distinct directed edge from \(\mathbf1_{v\in O}\) to \(\mathbf1_{v\in I}\) on two vertices. A single cyclic order of the \(n\) labels gives \(\pi(I)=O\) exactly when it is an Euler tour. Fix one starting edge out of state 1, which removes cyclic rotations. The outdegrees are \(d+1,d\), and there are \(h=|I\setminus O|>0\) cross edges in each direction. The Euler tour count is \(h\,d!\,(d-1)!\). Indeed, the last edge out of state 0 must be one of its \(h\) edges to state 1. Order the remaining exits of state 0 arbitrarily, and order the exits of state 1 with the first edge fixed. Following these ordered exits exhausts both states, since any unused exits in state 0 would leave its last exit to state 1 unused after state 1 had been exhausted, contrary to balance. This is the two-vertex last-exit proof of the BEST theorem. Finally \(h\) counts the even integers in \(I\), and summing over the \(d+1\) consecutive intervals gives \(\lfloor(d+1)^2/2\rfloor\).
