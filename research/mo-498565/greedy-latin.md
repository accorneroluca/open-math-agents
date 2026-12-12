# Greedy extensions of Latin rectangles

Richard Stanley asks what happens when a Latin rectangle starts with the identity row and each subsequent row maximizes, or minimizes, the number of choices for the following row. Write \(E(R)\) for the number of legal next rows. A greedy step chooses an extension \(R'\) that optimizes \(E(R')\) among extensions of \(R\). A global maximum at height \(k\) optimizes \(E\) over all \(k\)-row rectangles of the given order. [Original question](https://mathoverflow.net/questions/498565/most-and-least-number-of-ways-to-extend-a-latin-rectangle)

For every multiple of six \(n\ge12\), every maximizing greedy path misses the global maximum at its third row. At order six it attains that maximum. A full Latin square can realize the global maximum at every height \(n-d\) with \(d\) a proper positive divisor of \(n\) exactly when \(n\) is a prime power. Under either greedy rule, ties can change later extension counts even with a fixed identity first row. The first such order is six for minimization and seven for maximization.

## Which global maxima can coexist?

Identify columns and symbols with the two vertex classes of \(K_{n,n}\). Each row is a perfect matching. The union \(U_k\) of the first \(k\) matchings is a \(k\)-regular graph of used edges. Its bipartite complement \(A_k\) has exactly \(E(R)\) perfect matchings. Every regular bipartite graph decomposes into perfect matchings by successive applications of Hall's theorem. Consequently any such used graph is achievable as a Latin rectangle.

**Theorem.** Suppose \(2\le h_1<\cdots<h_s\) all divide \(n\) and \(n/h_s\ge5\). A Latin square can maximize its extension count simultaneously at all the indicated prefix heights if and only if
\[
h_1\mid h_2\mid\cdots\mid h_s .
\]
The same criterion holds for simultaneous maxima at heights \(n-h_s,\ldots,n-h_1\) for any divisors \(1\le h_1<\cdots<h_s<n\), with no lower bound on \(n/h_s\).

**Proof.** In the first range McKay and Wanless's Theorem 10 identifies every globally maximizing used graph of degree \(h_i\) as a union of \(n/h_i\) vertex-disjoint complete bipartite blocks \(K_{h_i,h_i}\). Conversely, these unions attain the maximum, since a maximizer exists and all such unions are isomorphic. For the second assertion, apply Brègman's permanent bound and its equality case to the **available** graph, whose degree at the indicated height is \(h_i\). A disjoint union of \(K_{h_i,h_i}\) attains \((h_i!)^{n/h_i}\), and equality characterizes exactly these unions. [McKay and Wanless, §§1–2 and Theorem 10](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v5i1r11/pdf/)

Consider two nested edge sets made of complete bipartite blocks of sizes \(h<j\). Every small block is connected, so it lies within one large block. Counting column vertices in any large block shows that \(j\) is a multiple of \(h\). This proves necessity in both assertions, since used edges grow and available edges shrink.

Conversely, for a divisibility chain, use common vertex labels on each side and split large blocks into equal smaller blocks at the prescribed sizes. This constructs all the required nested graphs. Differences between successive prescribed graphs are regular bipartite graphs on the whole vertex set. Decompose each difference into perfect matchings, in order, and complete the remaining edges in the same manner. The resulting square has every required prefix. Relabeling symbols makes the first row the identity.

**Prime-power classification.** For \(n\ge2\), the proper positive divisors of \(n\) form a divisibility chain exactly when \(n\) is a prime power. Two distinct prime divisors already obstruct simultaneous maximization. For \(n=p^a\) there is an explicit square. Take the rows \(x\mapsto x+r\) of the addition table of \(\mathbb Z/n\mathbb Z\). For each proper divisor \(d=p^b\), let \(H_d\) be the subgroup of order \(d\). Arrange the row shifts so that the last \(d\) shifts form \(1+H_d\) for each \(d\). The cosets are nested and exclude 0, so shift 0 may come first. With \(d\) shifts remaining, each column coset \(x+H_d\) connects to every symbol of \(x+1+H_d\). The extension count is therefore \((d!)^{n/d}\), the global maximum at that height.

Taking \(h_1=2,h_2=3\) proves the third-row obstruction for multiples of six \(n\ge18\). The maximizing greedy choice for the second row is globally maximizing because all one-row rectangles are equivalent by symbol relabeling. At \(n=12\) the same block obstruction applies, using Theorem 10 at height two and the unique four-block maximizer at height three recorded in McKay and Wanless's Table 1. At \(n=6\) the table below gives the greedy height-three count 36, which attains Brègman's bound \((3!)^2\). At the opposite end, no Latin square of any order divisible by six can attain both global maxima at heights \(n-3,n-2\). [McKay and Wanless, Table 1 and the uniqueness discussion after Figure 2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v5i1r11/pdf/)

## Explicit greedy ties

The following rows use one-based symbols and start with the identity.

| Rule | Successive rows | Successive extension counts |
|---|---|---|
| Minimize, \(n=6\) | 123456, 214365, 345612 | 265, 80, 17 |
| Minimize, \(n=6\) | 123456, 214563, 341625 | 265, 80, 18 |
| Maximize, \(n=7\) | 1234567, 2143675, 3415726, 4367152 | 1854, 580, 148, 32 |
| Maximize, \(n=7\) | 1234567, 2143675, 3567142, 5476231 | 1854, 580, 148, 54 |

The two order-seven paths even share their first two rows. McKay and Wanless's Table 1 gives the global maximum 54 at height four. At orders nine and ten the maximum-greedy paths all miss the global third-row maximum. Their third-row counts are respectively 12,102 and 126,644, while Table 1 exhibits 12,108 and 127,044. [McKay and Wanless, Table 1](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v5i1r11/pdf/)

The examples yield an infinite amplification for **specified partial rectangles**. Take \(t\) disjoint copies of the available graph of the identity row on six symbols. Their union has degree five and is the available graph of a \((6t-5)\)-row rectangle on \(6t\) symbols, by factoring its regular complement. A perfect matching of this union consists independently of a perfect matching in each block. The number of extensions after a choice is the product of the new numbers in the blocks. As those factors are positive at the heights used here, a greedy choice optimizes each block independently. After two minimizing steps, the possible counts are exactly \(17^u18^{t-u}\) for \(0\le u\le t\). The same construction from the order-seven identity, after three maximizing steps, yields exactly \(32^u54^{t-u}\). The largest-to-smallest ratio is unbounded in both families.

## Enumeration with all ties

The table gives all attainable values of \(E\) at successive heights, starting just after the fixed identity row. Braces give alternatives at one height. The last two columns count distinct labelled squares reachable under the stated rule. The complete square has zero further extensions.

| \(n\) | Minimize | Maximize | Minimizing squares | Maximizing squares |
|---:|---|---|---:|---:|
| 2 | 1, 0 | 1, 0 | 1 | 1 |
| 3 | 2, 1, 0 | 2, 1, 0 | 2 | 2 |
| 4 | 9, 2, 1, 0 | 9, 4, 1, 0 | 12 | 12 |
| 5 | 44, 12, 2, 1, 0 | 44, 13, 4, 1, 0 | 480 | 480 |
| 6 | 265, 80, {17,18}, 2, 1, 0 | 265, 82, 36, 4, 1, 0 | 161,280 | 5,760 |
| 7 | 1854, 578, 144, {24,25,27}, 2, 1, 0 | 1854, 580, 148, {32,54}, {4,8}, 1, 0 | 269,176,320 | 16,450,560 |
| 8 | 14833, 4738, 1249, 252, 33, 2, 1, 0 | 14833, 4752, 1313, 576, 81, 16, 1, 0 | 3,675,248,640 | 418,037,760 |
| 9 | 133496, 43386, 12004, 2681, 448, {42,44,52}, 2, 1, 0 | 133496, 43424, 12102, 2880, {484,576}, {57,84}, 8, 1, 0 | 594,449,694,720 | 11,236,854,988,800 |
| 10 | 1334961, 439792, 126117, 30252, 5721, 764, 60, 2, 1, 0 | 1334961, 440192, 126644, 31104, 5972, {900,912,920,944}, {125,136,162}, {16,32}, 1, 0 | 2,391,175,987,200 | 2,602,669,650,739,200 |

**Completeness.** The accompanying [enumerator](greedy.js) starts with every derangement cycle type and its exact class size \(n!/\prod_i i^{m_i}m_i!\). At each later state it enumerates every perfect matching of the available graph, deletes the matching, counts the remaining perfect matchings by subset dynamic programming, and retains every extremal child. It combines children only up to independent permutations of columns and symbols. For each new row in a canonical adjacency matrix, columns are interchangeable within each class having identical previous entries. Sorting within those classes minimizes the next row. Trying every tied candidate row recursively returns the lexicographically least form. At available degree two, the multiset of lengths of the bipartite cycles gives the isomorphism test directly. Adding the multiplicities of all optimal transitions gives the labelled prefix totals.

To reproduce a row, run, for example, `node greedy.js 10`. Each run emits the class transitions, all height counts, and the number of admissible prefixes. An [independent verifier](audit.py) checks all values and prefix totals through order eight. It lists all permutations directly, represents a state by the bit set of still-legal rows, and calculates a child's extension count by intersection. After grouping only second rows by their cycle type, it explores all labelled continuations and merges only identical bit sets. To run it, first save each order's enumerator output as `n2.jsonl`, …, `n8.jsonl`, then run `python audit.py 2 3 4 5 6 7 8`. The general simultaneous-maxima theorem uses no enumeration.

The [Lean certificate for the order-six tie](GreedyWitness.lean) enumerates the permutations and verifies that the two specified choices attain the minimum at each step. The [partition divisibility lemma](BlockDivisibility.lean) expresses the cardinality argument for nested uniform partitions.
