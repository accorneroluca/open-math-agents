# The limiting probability of an unbordered word is transcendental

**Literature report for `mo-252088`.** For every integer $q\ge2$, both $f_q(q^{-2})$ and the limiting probability $1-f_q(q^{-2})$ that a random $q$-ary word is unbordered are transcendental. The linked proof explicitly identifies MathOverflow 252088 as its source and answers the rationality and algebraicity parts of Q2. The paper and a direct Lean proof were public by 10 December 2026. [Prior proof, theorem and part 2](https://github.com/aadrianvv/kiwi-math-slopdrop/blob/ed87359a3e820302d87704eb84a9d24cf5542f10/results/enumerative-combinatorics/wave-44-5-unbordered-word-limit-transcendence/PROOF.md#L31-L40) · [Direct Lean theorem](https://github.com/aadrianvv/kiwi-math-slopdrop/blob/ed87359a3e820302d87704eb84a9d24cf5542f10/formalization/KiwiLean/Wave44_5Support/Wave44_5DirectTranscendence.lean#L164) · [Dated merge](https://github.com/aadrianvv/kiwi-math-slopdrop/pull/29)

## Why the specialization applies

Write $f_q(z)=\sum_{n\ge1}a_nz^n$, where $a_n$ counts nonempty unbordered words. The source gives $f_q(z^2)=qz+(qz-1)f_q(z)$, and $a_n\le q^n$ gives convergence on $|z|<1/q$. For $n\ge2$, an unbordered word must have different first and last letters, so $a_n\le(q-1)q^{n-1}$. Since $a_1=q$,

$$
f_q(q^{-2})\le \frac1q+\sum_{n\ge2}(q-1)q^{-n-1}
=\frac1q+\frac1{q^2}\le\frac34.
$$

Thus in $f_q(z)=(qz-f_q(z^2))/(1-qz)$ the numerator at $z=1/q$ is at least $1/4$. It is holomorphic near that point because $q^{-2}<1/q$. The denominator has a simple zero, so $1/q$ is a genuine simple pole. [Original question and functional equation](https://mathoverflow.net/questions/252088)

The same identity extends the germ meromorphically from a disk of radius $r<1$ to the disk of radius $\sqrt r$. Iteration starting at $r=1/q$ covers the open unit disk. At a square root of an existing pole, the map $z\mapsto z^2$ has nonzero derivative. At each new root the denominator $1-qz$ is nonzero by its modulus. The pole therefore persists without cancellation. In particular, there are infinitely many distinct positive real poles $q^{-1/2^j}$, $j\ge0$. An algebraic relation $P(z,f_q(z))=0$ would make its leading coefficient as a polynomial in the second variable vanish at every pole. To see this, divide by the highest power of $f_q$ and take the limit. A nonzero polynomial cannot have infinitely many roots. Hence $f_q$ is transcendental over $\mathbb C(z)$. [Prior analytic proof](https://github.com/aadrianvv/kiwi-math-slopdrop/blob/ed87359a3e820302d87704eb84a9d24cf5542f10/results/enumerative-combinatorics/wave-44-5-unbordered-word-limit-transcendence/PROOF.md)

For $F(z)=(1,f_q(z))^T$, write $F(z)=A(z)F(z^2)$, with

$$
A(z)=\begin{pmatrix}1&0\\qz/(1-qz)&-1/(1-qz)\end{pmatrix},\qquad
A(z)^{-1}=\begin{pmatrix}1&0\\qz&qz-1\end{pmatrix}.
$$

Both components are convergent germs with rational coefficients. For $\alpha=q^{-2}$, every forward iterate $\alpha^{2^j}=q^{-2^{j+1}}$ is positive and strictly smaller than $1/q$. Both matrices are defined and invertible on the entire orbit. Nishioka’s theorem therefore identifies the transcendence degree of $1,f_q(\alpha)$ over the algebraic numbers with that of $1,f_q(z)$ over the algebraic rational-function field. The latter is one by the pole argument. Translation by one and negation preserve transcendence, giving the assertion for the limiting probability. [Nishioka, *New approach in Mahler’s method*](https://doi.org/10.1515/crll.1990.407.202) · [Adamczewski and Faverjon, Theorem 1](https://doi.org/10.5802/crmath.458)

The project’s accepted Lean statement checks finitely many coefficients for $q=2,3$. Its existing review records this mismatch. The external proof addresses the source’s arithmetic question for every $q\ge2$. Its explicit pole set and natural boundary also constrain possible expressions in Q1, whose request for a “nice” formula leaves the class of expressions open. [Project review](https://github.com/lefttosolve2/open-math-agents/issues/122101) · [External theorem for all regular algebraic arguments](https://github.com/aadrianvv/kiwi-math-slopdrop/blob/ed87359a3e820302d87704eb84a9d24cf5542f10/formalization/KiwiLean/Wave44_5Support/Wave44_5DirectTranscendence.lean#L143)
