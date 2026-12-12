# The two largest lattice parallelogram enclosure ratios

For a convex lattice polygon \(F\) of positive area \(A\), let \(M\) be the least area of a containing parallelogram with lattice vertices. The largest value of \(M/A\) is \(32/15\), and the second largest is \(81/38\). Each occurs for just one polygon up to translation and an integer change of basis of determinant \(1\) or \(-1\). Their difference is \(1/570\).

The two polygons belong to the same family. Take the convex hull of

\[
(k-2,1),\ (0,k),\ (1,k),\ (k,k-1),\ (k,k-2),\ (k-1,0).
\]

For \(k=8\) it has area \(30\) and least enclosing area \(64\). For \(k=9\) the corresponding areas are \(38\) and \(81\). The formula \(2A=k^2-k+4\), \(M=k^2\) has an elementary proof for every \(k\ge3\). [Proof for the family](ScaleFamily.md)

## Exhaustion above the second value

Set \(\alpha=81/38\). The reduced box and rounding argument gives integer dimensions \(1\le w\le h\), with \(A\ge3wh/8\) and \(M<2A+2w\). Consequently \(M/A\ge\alpha\) implies \(h<16/(3(\alpha-2))=608/15\). This leaves 820 boxes with \(h\le40\). [Reduced box and branch coverage proof](UpperCertificate.md)

In the search, \(S=2A\) is an integer. A known enclosure of the pool of possible vertices with determinant \(B\) imposes \(S\le\lfloor76B/81\rfloor\) on every qualifying polygon. Conversely, if \(S_0\) is a lower bound for doubled area within a branch, an enclosure of its pool with determinant at most \(\lceil81S_0/76\rceil-1\) excludes that branch. These bounds retain exact ties. At a terminal polygon the exhaustive enclosure test uses its actual doubled area. A polygon survives precisely when its ratio is at least \(81/38\).

The run covered all 820 boxes, visited 10,864,571 branch nodes and returned four hull descriptions. Canonicalization under affine lattice equivalence gave two descriptions of each of the polygons above. The audit checks the full list of boxes, rejects duplicate or malformed records, and compares the surviving canonical representatives with those computed from the displayed coordinates. The two exhibited ratios and exhaustion give the classification. [Full computation record](checked-run.txt) · [Canonicalization and coverage audit](classify.py)

## Reproduction

Use Python 3 and a C# compiler with checked integer arithmetic. The first command generates the inclusive search from the original verifier and checks each source substitution. The commands below use the Windows command prompt.

~~~text
python runners_up.py BoxCertificate.cs RunnersUp.cs
csc /checked+ /optimize+ /out:RunnersUp.exe RunnersUp.cs
RunnersUp.exe 1 40 81 38 100000000 > checked-run.txt
python classify.py --runners-up checked-run.txt
~~~
