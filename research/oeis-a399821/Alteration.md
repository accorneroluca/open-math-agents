# Protecting scarce survivors in a finite random sieve

An integer tuple is admissible if it misses a residue class modulo every prime. Let $C(n)$ be the largest size of such a tuple with successive gaps at most $2n$, as in [OEIS A399821](https://oeis.org/A399821). Let $W_y$ be the minimum number of survivors in $[0,y]\cap\mathbb Z$ after omitting one residue class for every prime up to $\sqrt{y/\log y}$. For $y=2n-1$, we prove

$$\log C(n)\ge (1-o(1))\sqrt{2W_y\log y},\qquad
\liminf_{n\to\infty}\frac{\log C(n)}{\sqrt{n\log\log n/\log n}}\ge4.$$

The second bound uses the unconditional estimate $W_y\ge(4-o(1))y\log\log y/(\log y)^2$ from Iwaniec's linear sieve, recorded in (1.12) of Banks, Ford and Tao. Under the additional assumption $W_y\sim y/\log y$, our first bound gives $\log C(n)\ge(2-o(1))\sqrt n$. We use the interval estimate of Banks, Ford and Tao and modify the omitted classes in successive ranges of primes to ensure that every window has a survivor. [Banks, Ford and Tao, *Large prime gaps and probabilistic models*, Inventiones Mathematicae (2023)](https://doi.org/10.1007/s00222-023-01199-0) · [Corrected author version, (1.11)–(1.12) and Corollary 6.2](https://ford126.web.illinois.edu/wwwpapers/gaps-model.pdf).

## The initial sieve

Fix $1/4<\beta<1/2$. Set $T=W_y\log y/2$, $N=\lfloor\exp\sqrt{T/\beta}\rfloor$, and $L=\log N$, so $T/L^2\to\beta$. A window consists of any $y+1$ consecutive integers in $[1,N]$. At every prime up to $N$ choose one uniformly random omitted residue, independently. For a window $I$ write $S_z(I)$ for its set of survivors through cutoff $z$ in this initial sieve. If $a$ is a fixed real number in $[\beta/2,1]$ and $J$ is any fixed positive integer, then, uniformly in $I$,

$$\Pr(|S_{N^a}(I)|\le J)\le N^{-\beta/a+o(1)}.\tag{1}$$

Indeed, translation invariance lets us use $[0,y]$. With $w_1=\sqrt{y/\log y}$ and $w_5=y^8$, Corollary 6.2 gives $s=|S_{w_5}(I)|\ge(1/16-o(1))W_y$ outside an event of probability $O(N^{-100})$. Its hypothesis (5.2) holds with $x=N$ since $W_y\log y/L^2\to2\beta$. Equation (1.12) gives $\sqrt{y\log\log y/\log y}\ll L\ll\sqrt y$. In particular $w_5<N^a$. Condition on all classes chosen through $w_5$. By Mertens' theorem, the probability of missing a specified one of these $s$ candidates with every remaining prime through $N^a$ is

$$\Theta=\prod_{w_5<p\le N^a}(1-1/p)=(1+o(1))\frac{8\log y}{aL},$$

Every remaining prime exceeds the window length and can hit at most one candidate. For one candidate $i$, condition on all the remaining primes missing $i$. This conditional law can be sampled by independently replacing every original draw hitting $i$ by a uniform class among the other $p-1$ classes. Consequently for any set $B$ of other candidates the event that all of $B$ are hit becomes at least as likely under this conditioning. Subtracting from the unconditional probability of that event gives $\Pr(i\text{ hit}, B\text{ all hit})\le (1-\Theta)\Pr(B\text{ all hit})$. Inductively any set of $r$ candidates is entirely hit with probability at most $(1-\Theta)^r$.

For all sufficiently large $y$ the good event has $s>J$. If at most $J$ candidates survive, they lie in some $J$-element subset and all the remaining $s-J$ candidates are hit. The probability is at most $\binom{s}{J}(1-\Theta)^{s-J}$. Here $\binom{s}{J}\le(y+1)^J=N^{o(1)}$, while $(s-J)\Theta\ge(1-o(1))W_y\log y/(2aL)=(\beta/a-o(1))L$. Adding the exceptional probability $O(N^{-100})$ and using $\beta/a\le2$ proves (1).

## Successive ranges of primes

There is a finite partition $a_0=\beta/2<a_1<\cdots<a_m=1$ and a fixed $\delta>0$ with

$$\max(0,1-\beta/a_{i+1})+3\delta<a_i\qquad(0\le i<m).\tag{2}$$

In fact $a+\beta/a\ge2\sqrt\beta>1$, so $a-\max(0,1-\beta/a)$ is strictly positive on $[\beta/2,1]$. Uniform continuity gives (2) for sufficiently small mesh and $\delta$. Choose a fixed integer $J>2/\delta$, and put $z_i=N^{a_i}$. Let $\mathcal B_i$ consist of all windows having at most $J$ original survivors through $z_i$. These families are nested.

There exists a realization of the initial sieve with all the following properties. First, $\mathcal B_0$ is empty, because (1) gives expected size $N^{-1+o(1)}$. Second, simultaneously for $i<m$,

$$ |\mathcal B_{i+1}|\le N^{\max(0,1-\beta/a_{i+1})+\delta}\le N^{a_i-2\delta}.$$

This follows from (1), Markov's inequality and the finiteness of the partition. Third, every integer of $[1,N]$ lies in at most $\lceil L\rceil$ of the originally omitted classes at primes $z_0<p\le N$. For a fixed integer the number is a sum of independent Bernoulli variables of bounded total mean, by Mertens' theorem. Its probability of reaching $\lceil L\rceil$ is at most $(O(1)/\lceil L\rceil)^{\lceil L\rceil}$ by the binomial moment bound. A union bound over the $N$ integers proves the third property with probability tending to one. Fix this realization.

For every pair $(I,i)$ with $I\notin\mathcal B_i$, fix a set $U_{I,i}$ of $J$ original $z_i$-survivors in $I$. We now alter certain omitted classes. Start with an empty set of protected integers and keep all primes at most $z_0$ unchanged. In stage $i$, first treat the windows in $\mathcal B_{i+1}\setminus\mathcal B_i$. For each, protect one point of $U_{I,i}$ that has avoided all earlier newly sampled classes, if such a point exists. Retain all preceding protections. The exceptional alternative of finding no such point can be handled by skipping that window; we shall show that an outcome avoids this alternative at every stage.

The protected set $P$ at stage $i$ has size at most $|\mathcal B_{i+1}|\le N^{a_i-2\delta}$. Among primes in $(z_i,z_{i+1}]$, change exactly those whose original omitted class hits $P$. There are at most $|P|\lceil L\rceil$ such primes by the third property. Independently at each changed prime $p$, choose a new omitted class uniformly among the classes avoiding $P$. There are at least $p-|P|$ available. Once a point has been protected, every later stage preserves it.

For any $j$ specified distinct points of one window, the conditional probability, given the past, that all $j$ are hit by newly sampled classes of stage $i$ is at most

$$\left(\frac{|P|\lceil L\rceil}{z_i-|P|}\right)^j\le N^{-\delta j}.$$

Each prime in the band exceeds $y$, so it can hit at most one of the specified points. Sum over injective assignments of their hitting primes and use the independence of the new residues in the band. The estimate holds uniformly in all preceding choices and also holds for $j=0$.

For a fixed $U_{I,i}$, the probability that every one of its $J$ points is hit by some newly sampled class in some stage is at most $m^J N^{-\delta J}$. Assign each of the $J$ points to one of its putative hitting stages. For each such assignment, use the preceding conditional estimate in chronological order and multiply the bounds. There are at most $(m+1)N$ fixed sets $U_{I,i}$. The union bound and $\delta J>2$ show that some execution leaves at least one member of every such set untouched by all newly sampled classes.

In that execution every requested protection succeeds. At its selection a protected point is an original $z_i$-survivor and has avoided earlier edits. The class choices in all subsequent bands preserve it. Hence every window of $\mathcal B_m$ has a final survivor. Every other window has one in $U_{I,m}$, because its untouched member already survived the entire original sieve. This verifies every window in $[1,N]$.

The set of all final survivors is admissible. It misses the chosen classes through $N$, and its cardinality is less than every prime greater than $N$. Neighboring survivors differ by at most $y+1=2n$, and disjoint windows give at least $\lfloor N/(y+1)\rfloor$ survivors. Therefore $\log C(n)\ge(1-o(1))\sqrt{T/\beta}$. Letting $\beta\downarrow1/4$ proves the two asserted lower bounds.

## Realizing all finite patterns in one sequence

There is an infinite admissible increasing sequence in which every finite admissible tuple, up to translation, occurs infinitely often as a block of consecutive entries. To append a prescribed tuple $T$ to an admissible finite prefix $A$, choose classes $r_p,b_p$ omitted by $A,T$, respectively, for each prime $p\le |A|+|T|$. The Chinese remainder theorem supplies arbitrarily large $t$ satisfying $t\equiv r_p-b_p\pmod p$ for these primes. Append $T+t$ wholly above $A$. The new prefix misses $r_p$ at each prescribed modulus and is too small to fill any larger modulus. Repeat over an enumeration that includes every pattern infinitely often. For each fixed prime, the sets of residues missed by the successive prefixes form a nested sequence of nonempty subsets of a finite set and have nonempty intersection. Thus the infinite sequence is admissible and realizes all the finite extrema above.
