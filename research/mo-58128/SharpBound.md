# The asymptotic maximum of edges minus four-cliques

Let M(n) be the maximum of e(G)−k₄(G) over simple n-vertex graphs in which every edge belongs to a four-clique. Then

    M(n) = (2/9 + o(1)) n².

The original [MathOverflow question](https://mathoverflow.net/questions/58128) proposed 3/16 as the leading coefficient. Kalinowski, Leck and Roberts proved an upper bound of about 0.232441. Halldon's [counterexample to 3/16](https://github.com/lefttosolve2/open-math-agents/pull/260980) gives 2/9 on an unbounded sequence of orders. Below we prove the matching upper bound and extend the construction to every sufficiently large order. The upper bound uses the graph removal lemma and an elementary edge–triangle inequality. Through the graph correspondence in [*Maximal antichains of minimum size*](https://arxiv.org/abs/1206.3007), the minimum size of a maximal {2,4}-antichain is therefore (5/18+o(1))n².

The [stability theorem](Stability.md) describes all sequences approaching this bound. A generalized [construction](HigherCliques.md) and [matching upper bound](HigherUpper.md) give the sharp leading coefficient for every pair of levels $\{2,r\}$ with $r\ge5$ as well. A [Lean kernel check](SharpCertificate.lean) covers the four-vertex degree profiles, the local counting inequality and the final algebra. The removal and limiting arguments are supplied below.

## Assigning edges to four-cliques

Write e, t and q for the numbers of edges, triangles and four-cliques of G. We may assume e−q≥0, so q=O(n²). By the graph removal lemma, delete o(n²) edges to leave a K₄-free graph. Call a triangle of the original G heavy if at least √n four-cliques contain it. There are at most 4q/√n heavy triangles. Delete all their edges as well. Denote the retained edge set by E₀ and its graph by G₀. We still have |E₀|=e−o(n²).

Assign each retained edge to one original four-clique containing it. Denote the set of cliques receiving edges by 𝒬. For Q in 𝒬 let j(Q) be its number of assigned edges, between one and five because G₀ is K₄-free. For v∈Q write k(Q,v) for its degree in the assigned edge set of Q. Give Q the weight

    wⱼ = max(0,(7j−9)/12)   for j=j(Q).

For j=1,2,3,4,5 these weights are 0, 5/12, 1, 19/12 and 13/6. In each case

    (∑_{v∈Q} √k(Q,v))² ≥ 18wⱼ.

Indeed the minimum of the sum before squaring for the five edge counts is respectively 2, 2+√2, 3√2, 1+2√2+√3, and 2√2+2√3. These follow by listing the possible degree sequences on four vertices. For example, with five edges the degrees are 3,3,2,2 and the square is 20+8√6>39.

Let W=∑_{Q∈𝒬} w_{j(Q)} and let d(v) be the degree in the original G. Since edges are assigned once, ∑_{Q∋v} k(Q,v) ≤ d(v). Applying Cauchy–Schwarz at each vertex and then over vertices gives

    √18 W ≤ ∑ᵥ ∑_{Q∋v} √(k(Q,v) w_{j(Q)})
          ≤ ∑ᵥ √(d(v) ∑_{Q∋v} w_{j(Q)}),
    18 W²/n ≤ ∑_{Q∈𝒬} w_{j(Q)} ∑_{v∈Q} d(v).                    (1)

## Counting triangles with these weights

Discard triangles of G that contain a deleted edge or lie in a four-clique. There are at most n·o(n²)+4q=o(n³) discarded triangles. Each surviving triangle contributes once for each edge uv to the pair (Q,x), where Q owns uv and x is the third vertex of the triangle. Necessarily x is outside Q and its neighbors in Q are exactly u and v. A third neighbor there would extend the triangle to a four-clique. Thus the contribution I(Q,x) is either zero or one and can be one only if d_Q(x)=2, where d_Q(x) counts the neighbors of x in Q.

For each fixed Q and all but O(√n) vertices x, we have

    I(Q,x) + w_{j(Q)} d_Q(x) ≤ 1 + 2w_{j(Q)}.                    (2)

To see this, first take j≤3, so 0≤wⱼ≤1. For d_Q≤2 the inequality follows from I≤1. For d_Q=3 we have I=0 and 3wⱼ≤1+2wⱼ. For d_Q=4, fix a face of Q containing one of its assigned edges. That face is light, since the edges of every heavy triangle were deleted. Fewer than √n vertices can complete this face to a four-clique. Next take j≥4. All four faces of Q are light, since a heavy face would leave at most three edges eligible for assignment. Hence fewer than 4√n external vertices x can see three or more vertices in Q. Add the four vertices of Q itself to the exceptional set if needed. This proves (2). All weights and all local counts are bounded by absolute constants.

Summing (2) over Q and x introduces o(n³) error because |𝒬|≤q=O(n²). Applying (1) yields

    3t ≤ n|𝒬| + 2nW − 18W²/n + o(n³).

For s=W/n², completing the square gives 2s−18s² ≤ 2/9−2s. Also 2W≥(7|E₀|−9|𝒬|)/6 by the definition of the weights. Therefore

    3t/n³ ≤ (5/2) q/n² + 2/9 − (7/6) e/n² + o(1).              (3)

## An edge–triangle inequality in the retained graph

For every K₄-free graph H define, for nonnegative vertex weights summing to one,

    Φ = 4∑_{uv∈E(H)} xᵤxᵥ − 9∑_{uvw triangle in H} xᵤxᵥx𝓌.

If two nonadjacent vertices have positive weights, shifting their total weight between them makes Φ affine, because no monomial uses both variables. Move all of this mass to an endpoint that does not decrease Φ. Repeating leaves support on a clique of at most three vertices. Call their weights a,b,c and pad with zeros if necessary. Since a+b+c=1, Schur's cubic inequality gives

    4(ab+bc+ca)−9abc ≤ 1.

Indeed the difference is ∑cyc a(a−b)(a−c), which is nonnegative: for a≥b≥c, the first two terms sum to (a−b)²(a+b−c) and the last is c(a−c)(b−c). Thus Φ≤1 also at the original uniform weights. With H=G₀ this gives

    3t/n³ ≥ (4e/n²−1)/3 − o(1),

because G contains all triangles of G₀ and |E₀|=e−o(n²). Combining this with (3) and rearranging gives (e−q)/n² ≤ 2/9+o(1).

## Lower bound from Halldon's construction

Halldon's construction has three base sets of size A=4096ᵐ and a fourth set of colors. It keeps T triples and every edge is covered. Its number of base edges is 3T and its number of four-cliques is at most T. The submitted Lean theorem disproves 3/16 by a fixed positive margin. Two estimates in the same [pinned proof](https://github.com/Halldon/open-math-agents/blob/98fcf398fa94b363b5d8a98913e4147289f8d260/proofs/mo-58128.lean) give the limiting coefficient.

The lemma `cost_bound` bounds the total nonnegative cost on all A² pairs by 27·10¹⁶·m·A². Pairs of cost at most m² are kept. Consequently at most 27·10¹⁶·A²/m pairs are lost and T/A²→1. The proof of `small_label` computes the color count C as a fixed constant times m⁶·2187ᵐ. Hence C/A tends to zero exponentially up to a polynomial factor. The number of vertices is (3+o(1))A and e−q≥2T=(2−o(1))A². This gives the lower coefficient 2/9 on the original sequence.

## Extending the construction to every large order

For a positive integer h give each original base vertex h copies indexed by ℤ/hℤ. Between two base parts replace each original edge by all h² edges between its copies. Replace each original color by h² copies indexed by ordered pairs (i,j). A color copy (i,j) joins its old neighbors at label i in base part one, j in part two, and −i−j in part three. The graph remains four-partite.

Projection sends each new four-clique to an old one, because a four-clique meets each part once. Conversely, each old four-clique has exactly h² lifts, one for each color label, which forces the three base labels. Every edge retains a cover. For a base edge and its two labels, any original covering clique lifts by solving i+j+k=0 for the remaining label. For a color edge, its color label determines all three base labels of any original covering clique. The enlarged graph has 3hA+h²C vertices, 3Th² base edges and at most Th² four-cliques.

Given a large target n, take m=⌊log₄₀₉₆(n/log n)⌋, so n/(4096 log n)<A≤n/log n. Take the largest h for which N(h)=3hA+h²C≤n. Then h=O(log n) and hC/A→0 by the explicit color estimate. The next step has N(h+1)−N(h)=3A+(2h+1)C=o(n), so N(h)/n→1 and 3hA/n→1. Add n−N(h) isolated vertices. The resulting graph on exactly n vertices satisfies

    (e−q)/n² ≥ 2Th²/n² → 2/9.

Together with the upper bound, this gives the stated asymptotic formula.

A [second Lean file](Amplification.lean) checks that the lift preserves the cover, that every block gives precisely $h^2$ lifts, and that the resulting graph has the stated counts. To compile this file, save [Halldon's pinned prior proof](https://github.com/Halldon/open-math-agents/blob/98fcf398fa94b363b5d8a98913e4147289f8d260/proofs/mo-58128.lean) as `Prior.lean`, compile it first against the project's statement with Lean 4.33.1, and put the resulting `Prior.olean` on the module search path.
