**Theorem.** A positive decimal palindrome $k$ has a palindromic fourth power if and only if $k=1$ or $k=10^m+1$ for some $m\ge1$. There is no bound on the number of digits of $k$.

Consequently, a counterexample to the OEIS conjecture must have a nonpalindromic fourth root. Conversely, any nonpalindromic root with palindromic fourth power is a counterexample. This reduces Question 3 of Simmons's *Palindromic powers* to his Question 4. The known family follows by expanding $(10^m+1)^4$. Shevelev's digit-sum-three exclusion and the open two-block reduction cover different cases. [Simmons, pp. 5–6](https://oeis.org/A002778/a002778_2.pdf) · [OEIS A056810](https://oeis.org/A056810) · [OEIS A186080](https://oeis.org/A186080) · [two-block reduction](https://github.com/lefttosolve2/open-math-agents/pull/186609)

**The shortest possible fourth-power length.** Put $d=\lfloor\log_{10}k\rfloor$. Write $k=P(10)$, where the coefficients of $P$ are the digits of $k$. The coefficients $c_i$ of $P^4$ are symmetric in positions $0,\ldots,4d$. Suppose $k^4$ has $4d+1$ digits $w_i$. These too are symmetric in the same positions.

In fact $c_i=w_i$ everywhere. If $j$ were the least index of disagreement, the equality of the two evaluations at 10 would give $c_j\equiv w_j\pmod {10}$. Since $c_j\ge0$ and $0\le w_j\le9$, this forces $c_j\ge w_j+10$. By symmetry the greatest index of disagreement is $h=4d-j$, and $c_h\ge w_h+10$. At index $h$ the excess is at least $10\cdot10^h$, while all smaller coefficients combined can fall short of the canonical digits by at most $10^h-1$. This contradicts equality at 10.

Thus every coefficient of $P^4$ is at most 9. If $P$ has three distinct nonzero positions $u,v,w$, the 12 permutations of $(u,u,v,w)$ already contribute at least 12 to a single coefficient. When $d>0$, the two end positions are nonzero and equal by palindromicity, so $P=a(1+X^d)$. Its middle coefficient in $P^4$ is $6a^4\le9$, forcing $a=1$. When $d=0$, $k^4\le9$ forces $k=1$.

**The other three lengths.** Write the number of decimal digits of $k^4$ as $4d+e+1$, where $e\in\{1,2,3\}$. At any width $1\le t\le d+1$, let $w$ be the first $t$ digits of $k$, and $M=10^{t-1}$. Palindromicity of $k$ fixes its last $t$ digits by reversing $w$. Raise the resulting residue to the fourth power modulo $10^t$ and reverse those $t$ digits, retaining zero padding. Palindromicity of $k^4$ forces the resulting integer $v$ to be its first $t$ digits. In particular $v\ge M$.

The normalized root $k/10^d$ belongs to $[w/M,(w+1)/M)$, and $k^4/10^{4d+e}$ belongs to $[v/M,(v+1)/M)$. The two intervals for the normalized fourth power must intersect. Clearing denominators gives the necessary strict inequalities

$$
w^4 < (v+1)M^3 10^e,\qquad vM^3 10^e < (w+1)^4.
$$

Starting from the empty prefix, append all ten digits and discard each child violating a necessary condition. For every retained full-width candidate $w$, check whether $w$ is a palindrome, its fourth power has the specified length, and that fourth power is a palindrome. Every possible root either occurs in one of these checks or extends to a prefix at every earlier level. Therefore an empty level rules out all longer roots.

| $e$ | First empty level | Total retained nonempty prefixes | Full-width palindromes with the specified fourth-power length | Those with palindromic fourth power |
|---|---:|---:|---:|---:|
| 1 | 7 | 11 | 1 | 0 |
| 2 | 94 | 14,147 | 11 | 0 |
| 3 | 2 | 1 | 1 | 0 |

For $e=1,3$ the full-width candidates in the fourth column are respectively 2 and 8. For $e=2$ they are 4, 33, 333, 3333, 33333, 333333, 3330333, 3333333, 33333333, 333333333 and 3330330330333.

The following standalone Python verifier uses exact integers. The variable `r` stores the reversed root prefix, and `v` the forced power prefix. If the appended digit is `b`, the new reversed root is $r+bM$. Its fourth power agrees with the previous one modulo $M$, so only the digit at place $M$ needs to be appended to $v$.

```python
def exhaust(e):
    states, M, retained, full = [(0, 0, 0)], 1, 0, []
    for t in range(1, 95):
        children = []
        scale = M**3 * 10**e
        for prefix, reversed_prefix, power_prefix in states:
            for b in range(10):
                w = 10*prefix + b
                r = reversed_prefix + b*M
                v = 10*power_prefix + (r**4 // M) % 10
                if min(w, v) < M:
                    continue
                if w**4 >= (v+1)*scale or v*scale >= (w+1)**4:
                    continue
                children.append((w, r, v))
                if w == r and M**4 * 10**e <= w**4 < M**4 * 10**(e+1):
                    full.append(w)
                    s = str(w**4)
                    assert s != s[::-1]
        retained += len(children)
        if not children:
            return t, retained, len(full)
        states, M = children, 10*M
    raise AssertionError("nonempty final level")

assert [exhaust(e) for e in (1, 2, 3)] == [(7, 11, 1), (94, 14147, 11), (2, 1, 1)]
```
