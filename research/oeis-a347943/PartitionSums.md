# Almost every sum of two strict partition numbers has exactly two ordered representations

Let \(q(m)\) count the partitions of \(m\) into distinct parts, with \(q(0)=1\). Let \(a(n)\) count the ordered pairs of nonnegative indices \((i,j)\) with \(q(i)+q(j)=n\), as in [OEIS A347943](https://oeis.org/A347943). Jianing Song conjectured that \(a(n)\in\{0,1,2,4,6\}\) for every \(n>29696\).

**Theorem.** As \(X\to\infty\), put \(L=\log X\), where all logarithms are natural. Then
\[
\#\{0\le n\le X:a(n)=2\}=\frac{9}{2\pi^4}L^4+O(L^3\log L),
\qquad
\#\{0\le n\le X: a(n)>0,\ a(n)\ne2\}=O(L^3\log L).
\]
In particular, the first formula also holds with \(a(n)>0\) in place of \(a(n)=2\). The proportion of represented integers up to \(X\) with exactly two ordered representations is \(1-O(\log\log X/\log X)\). This proves Song's assertion for a subset of relative density one within its represented inputs. The stated exception bound allows infinitely many exceptions to the full conjecture.

**A pointwise gap bound.** By Euler’s odd-part identity, \(q(t)\) also counts partitions into odd parts. Write \(b(t)\) for the number of partitions of \(t\) into odd parts at least 3. Deleting all 1-parts gives \(q(m)=\sum_{j=0}^m b(j)\), so \(q(i+1)-q(i)=b(i+1)\). Every integer \(d\ge5\) has a partition into odd parts at least 3. Use \(d\) alone for odd \(d\), and \(3+(d-3)\) for even \(d\). For each \(j\le t-5\), appending this fixed partition of \(t-j\) is an injection from the partitions counted by \(b(j)\) to those counted by \(b(t)\). Hence
\[
q(t-5)\le (t-4)b(t)\qquad(t\ge5).
\]
In particular \(q\) is nondecreasing and strictly increases from index 4 onward.

**Separation of pairs.** Write \(c=\pi/\sqrt3\). We use the classical asymptotic \(q(i)\sim e^{c\sqrt{i}}/(4\,3^{1/4} i^{3/4})\). [Hardy and Ramanujan, *Asymptotic formulæ in combinatory analysis*, §7](https://ncatlab.org/nlab/files/HardyRamanujanAsymptoticFormulae.pdf)

Set \(K=4/c\) and \(s_i=\lfloor i-K\sqrt i\log i\rfloor\) for sufficiently large \(i\). Then \(s_i/i\to1\), and
\[
 \sqrt{i}-\sqrt{s_i}\ge (i-s_i)/(2\sqrt i)\ge(K/2)\log i .
\]
The asymptotic yields \(q(s_i)/q(i)=O(i^{-2})\) and \(q(i-4)/q(i)\to1\). The gap bound at \(t=i+1\) therefore gives \(q(s_i)<q(i+1)-q(i)\) for all sufficiently large \(i\). Fix \(i_0\) large enough for these statements and \(s_i<i\) to hold for every \(i\ge i_0\).

Call the unordered index pair \(i\ge j\) separated if \(i\ge i_0\) and \(5\le j\le s_i\). Then
\[
q(i)\le q(i)+q(j)<q(i+1).
\]
The sum belongs to a half-open interval that determines \(i\). Subtracting \(q(i)\) determines \(j\), since \(q\) is strictly increasing on indices at least 5. Thus separated pairs have pairwise distinct sums, and each gives two ordered representations. A sum of a separated pair can acquire additional representations only by also being a sum of a pair outside this class.

**Counting.** Put \(M=\max\{i:q(i)\le X\}\). Among all unordered index pairs \(0\le j\le i\le M\), the number outside the separated class is
\[
O\left(1+M+\sum_{i=i_0}^M(\sqrt i\log i+1)\right)=O(M^{3/2}\log M).
\]
Every representation of \(n\le X\) uses indices at most \(M\). Consequently every positive represented value with \(a(n)\ne2\) comes from an unseparated pair, and there are at most \(O(M^{3/2}\log M)\) such values. Conversely, all separated pairs with \(i<M\) have sums below \(q(i+1)\le X\). Their number is \(M^2/2+O(M^{3/2}\log M)\). They yield that many distinct sums. Discarding all values of unseparated pairs loses at most \(O(M^{3/2}\log M)\) sums and leaves only values with \(a(n)=2\). The total number of represented values is at most \((M+1)(M+2)/2\).

Finally \(q(M)\le X<q(M+1)\) and the displayed partition asymptotic give \(L=c\sqrt M+O(\log M)\), so \(M=c^{-2}L^2+O(L\log L)\). Substituting proves both formulas, including the constant \(1/(2c^4)=9/(2\pi^4)\).

**Corollary for A347944.** If \(u_k\) is the \(k\)-th nonnegative integer absent from the sumset, indexed by \(u_1=0\), then
\[
u_k=k-1+\frac{9}{2\pi^4}(\log k)^4+
O\big((\log k)^3\log\log k\big).
\]
Indeed, writing \(R(X)=\#\{0\le n\le X:a(n)>0\}\), counting both types of integers through \(u_k\) gives \(u_k=k-1+R(u_k)\). Since \(R(X)=O((\log X)^4)\), this first gives \(u_k\sim k\) and then \(u_k=k+O((\log k)^4)\). In the formula for \(R(u_k)\) we may therefore replace \(\log u_k\) by \(\log k+O((\log k)^4/k)\).

**Prior work.** The [companion entry A347944](https://oeis.org/A347944) proves density zero among all integers for the represented set. The [Left to Solve record](https://lefttosolve.com/p/oeis-a347943) reports exact bounded checks and an ordered/unordered representation identity. The estimates here address the distribution within the represented set and give its asymptotic counting function.
