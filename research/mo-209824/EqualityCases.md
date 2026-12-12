# The unique extremal lattice polygon

Up to affine lattice automorphisms, the only convex lattice polygon for which the least enclosing lattice parallelogram has area $32/15$ times the polygon's area is the [six-vertex polygon $F_8$](ScaleFamily.md). Its area is 30. The uniqueness assertion concerns the polygon, with any redundant points on its boundary or inside it having no effect.

The [upper-bound proof](UpperCertificate.md) restricts equality to boxes with $1\le w\le h\le39$. Write $S$ for the doubled polygon area and $M$ for the smallest enclosing determinant. The equality $15M=16S$ requires $15\mid S$. We enumerate inclusively, retaining $S\le 2wh/(32/15)$ and using the same inclusive inequality for any better known enclosing box. In each branch round the integer lower bound on $S$ up to the next multiple of 15, written $S_0$. An enclosure of the entire pool with determinant at most $16S_0/15-1$ safely excludes the branch. All the remaining face-contact, area and partition arguments are the same as in the strict upper-bound verifier.

At a terminal hull there is no undetermined outer extreme point, so the polygon is uniquely determined. Check that the actual doubled area is divisible by 15 and the least determinant equals $16S/15$ by the exact enclosure test. The complete checked-integer run exhausted 780 boxes and 8,264,322 branch nodes. Exactly two descriptions survived the coordinate and orientation choices, both in the $8\times8$ box.

To compare lattice equivalence, take every cyclic starting vertex and each of the two orders around the polygon. Translate the starting vertex to the origin and use Bézout's identity to send its first edge to $(g,0)$ where $g>0$ is its lattice length. Choose the sign of the second coordinate to keep the ordered polygon counterclockwise. The remaining transformations that fix this edge with that orientation are $(x,y)\mapsto(x+my,y)$ for integers $m$. Use the third vertex, whose second coordinate $v$ is positive, to place its first coordinate in $[0,v)$. The lexicographically least list among these choices is a complete invariant. Both descriptions give the same list as $F_8$:

    (0,0), (1,0), (0,1), (−50,44), (−57,50), (−8,7).

The [classification script](classify.py) generates the equality variant of [the verifier](BoxCertificate.cs), checking the expected edits against its text. The final audit checks every box exactly once, rejects incomplete output, and compares all hulls with the predicted lattice-equivalence class. With a C# compiler providing checked integer arithmetic, the commands are

~~~text
python classify.py BoxCertificate.cs EqualityCases.cs
csc /checked+ /optimize+ /out:EqualityCases.exe EqualityCases.cs
EqualityCases.exe 1 39 32 15 100000000 > equality.log
python classify.py --audit equality.log
~~~
