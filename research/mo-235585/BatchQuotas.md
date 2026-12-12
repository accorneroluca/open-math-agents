# When larger coupon packages cost more

Gast asks whether increasing the size of an independent, uniformly chosen package reduces the expected number of individual coupons purchased to meet given quotas, and whether this extends to random sizes or nonuniform sampling. Both extensions can fail with all quotas positive. A comparison in terms of normalized containment probabilities gives positive results for both settings and yields the strict equality cases for fixed uniform sizes. [Original question](https://mathoverflow.net/questions/235585/batched-coupon-collector-with-quota)

**Random package sizes.** There are four types, and one copy of each is required. In each round flip a fair coin. On heads buy all four. On tails buy one uniformly chosen type under the first law, or a uniformly chosen pair under the second. These laws can be coupled so that the first batch is always contained in the second, by taking prefixes of a shared random permutation. Their respective expected total purchase costs are
\[
\frac{69}{14}<\frac{59}{11}.
\]
Indeed, for \(j\ge1\) specified types, the probability of missing them all in a single batch of law \(s\in\{1,2\}\) is \(p_{s,j}=\binom{4-j}{s}/(2\binom{4}{s})\). Inclusion–exclusion and a geometric sum give the expected number of batches \(\sum_{j=1}^4(-1)^{j+1}\binom4j/(1-p_{s,j})\). Multiply by the respective mean batch sizes \(5/2,3\) to obtain the displayed costs.

**Nonuniform fixed sizes.** There are two types with weights \(3/4,1/4\), sampled successively without replacement within a batch. Let their quotas be \(3,1\). With singleton batches the expected time to the third type-one coupon is \(4\). An additional type-two coupon is needed only if all three initial draws were type one, an event of probability \((3/4)^3\); the additional expected wait then is 4. Thus the expected cost is \(91/16<6\). Size-two batches cost exactly six coupons.

## A comparison criterion

Let \(\mu,\nu\) be laws of independent, identically distributed batches, each batch a subset of the \(n\) types. For a law \(\eta\), write \(e_\eta=\mathbb E_\eta|S|>0\) and define
\[
h_\eta(D)=\frac{\Pr_\eta(D\subseteq S)}{e_\eta}
\quad (\varnothing\ne D\subseteq[n]).
\]
In the rate-normalized continuous clock, batches of law \(\eta\) arrive at independent Poisson times of rate \(1/e_\eta\). Let \(H_\eta(m)\) be the time to meet the nonnegative integer quota vector \(m\), and \(C_\eta(m)\) the actual number of individual coupons purchased, including the whole last batch.

The following are equivalent:

1. \(h_\mu(D)\le h_\nu(D)\) for every nonempty \(D\).
2. For every quota vector \(m\) and \(t\ge0\), \(\Pr(H_\mu(m)\le t)\le\Pr(H_\nu(m)\le t)\).

Under these conditions \(\mathbb E C_\nu(m)\le\mathbb E C_\mu(m)\). In particular all normalized single-type frequencies must be equal, since they sum to one under each law.

For a proof, choose \(0<b<\min(e_\mu,e_\nu)\). At each tick of a common rate-\(1/b\) Poisson process the \(\eta\)-collector buys an independent batch with probability \(b/e_\eta\) and otherwise buys nothing. Marking gives the required arrival rates. Starting from a fixed tally, a single tick can newly finish a quota only when every remaining deficit equals one. If \(D\) is the set of deficient coordinates, its success probability is then \(b h_\eta(D)\). If a deficit exceeds one, neither law can finish in that tick. Replacing a \(\mu\)-tick by a \(\nu\)-tick therefore weakly increases the completion probability: condition on the sum of all the other independent ticks. Replacing them one at a time proves the comparison conditional on every tick count, hence at every time. Conversely, for quota \(m=\mathbf1_D\) the completion probability at small \(t\) is \(t h_\eta(D)+O(t^2)\), since the probability of two or more arrivals is \(O(t^2)\).

Let \(N\) count original, unthinned batches until completion. The event \(N\ge j\) depends only on the first \(j-1\) batches, so summing \(\mathbb E[|S_j|\mathbf1_{N\ge j}]\) gives \(\mathbb E C_\eta=e_\eta\mathbb E N\). Independent exponential waiting times give \(\mathbb E H_\eta=e_\eta\mathbb E N\) as well. If each required type has positive occurrence probability, these expectations are finite by summing the individual negative-binomial mean waits. Otherwise both laws satisfying the comparison have identical zero-frequency types and the impossible quota has infinite cost under both. The stochastic assertion concerns the Poisson clock; the equality of means transfers its consequence to actual purchases.

**Strictness.** Assume finite expected cost and the criterion. Strict inequality in mean holds exactly when a sum of finitely many batches from the union of the two supports leaves all nonzero deficits equal to one, with deficient set \(D\) satisfying \(h_\mu(D)<h_\nu(D)\). The empty sum is allowed. Indeed every such sum has positive probability as the background for one of the one-tick replacements: arrange the constituent \(\mu\)-batches before that tick and the \(\nu\)-batches after it. The common Poisson clock gives positive probability to the necessary number of ticks for every \(t>0\). Conversely, without any such background every conditional replacement is an equality.

## Uniform sizes and random sizes

For a fixed uniform package size \(k\), \(h_k(D)=\binom{k-1}{d-1}/(d\binom nd)\) where \(d=|D|\). For \(1\le k< l\le n\), the criterion recovers the known comparison. Equality holds **exactly when at most one type has positive quota**. A single quota \(a\) has expected cost \(na\), and zero quotas cost zero. For strictness with two or more positive quotas, take two types of largest positive quotas \(\alpha\ge\beta\).

* If \(k\le n-2\), first cover all the other quotas using \(k\)-sets avoiding these two types. Then use \(\alpha-1\) batches containing the first and omitting the second, and \(\beta-1\) batches containing the second and omitting the first. Now precisely these two types are deficient by one, and \(h_l(D)>h_k(D)\).
* If \(k=n-1\), then \(l=n\). If \(\alpha=1\), the initial state already distinguishes the two laws since at least two types are deficient. Otherwise first omit the second type for \(\alpha-1\) batches and then omit the first for \(\beta-1\) batches. Every other type has received \(\alpha+\beta-2\ge\beta\) copies, leaving the same strict two-type comparison.

Gast proved the first step from one to two for uniform sizes. The full fixed-size weak inequality was previously proved by Connor Anderson and other contributors. Earlier group-drawing work treats collection-time laws and asymptotics. The completion-clock argument above specializes the comparison of convolution laws to the indicators of joint quota completion. [Prior uniform-size proof](https://github.com/connoranderson/open-math-agents/blob/dddd342246042088c4d595983c6bdfe0979bfbf8/proofs/mo-235585.lean), [Stadje on group drawings](https://www.cambridge.org/core/journals/advances-in-applied-probability/article/collectors-problem-with-group-drawings/F31D683D5A36C3CC2E50E321874944FD), [multivariate Poisson order comparisons](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/preservation-of-multivariate-stochastic-orders-under-multivariate-poisson-shock-models/75B7A95CE4EB433C2E4C49F344D1FF5D).

For a random size \(K\), with a uniform subset conditional on \(K\), define its size-biased version by \(\Pr(K^*=k)=k\Pr(K=k)/\mathbb EK\). Then
\[
h_K(D)=\frac{\mathbb E[(K^*-1)_{d-1}]}{n(n-1)_{d-1}},
\]
where \((x)_j\) is the falling factorial. Thus the exact clock comparison amounts to comparison of these \(n-1\) nontrivial factorial moments. Stochastic dominance of the size-biased sizes suffices. The example above shows that stochastic dominance of the original sizes does not suffice.

A positive nonuniform model comes from uniform thinning. Draw any possibly nonuniform \(l\)-subset using law \(\nu\), and take a uniformly chosen \(k\)-subset of it to define law \(\mu\), \(1\le k<l\). For \(d\le l\), \(\Pr_\mu(D\subseteq S)=\Pr_\nu(D\subseteq S)(k)_d/(l)_d\). After normalization, the two rates agree for \(d=1\), and the smaller package has weakly lower rate for every \(d\ge2\). The expected coupon-cost comparison therefore holds for all quotas in this nonuniform setting.
