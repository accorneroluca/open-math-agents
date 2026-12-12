# The centered regular polygon ceases to be globally optimal by nine points

For every $n\ge9$, placing $n-1$ points at the vertices of a regular inscribed polygon and one at its center gives a strict local maximum of shortest open Hamilton path length which is strictly below the global maximum. Strict local maximality is proved in the [six-point and local results](SixPoints.md). The global separation follows from three small configurations with rational coordinates.

The centered regular $(n-1)$-gon has shortest path length

$$ C_n=1+2(n-2)\sin(\pi/(n-1))\qquad (n\ge7). $$

This sequence is increasing, since $\sin t/t$ decreases on $(0,\pi)$. It is bounded above by $1+2\pi$. The global optimum $H_n$ is nondecreasing by adding a point and shortcutting it in any proposed path.

Specify the following coordinates in thousandths of the disk radius. Let $A=\{(\pm1000,0),(0,\pm1000)\}$ and $B=A\cup\{(\pm707,\pm707)\}$ with independent signs.

| Number of points | Configuration | Certified lower bound on its shortest path |
|---:|---|---:|
| 9 | $(\pm1000,0),(\pm500,\pm866),(250,144),(-250,144),(0,-288)$ | $6.525596$ |
| 10 | $B\cup\{(\pm250,0)\}$ | $6.591854$ |
| 12 | $B\cup\{(\pm400,0),(0,\pm400)\}$ | $7.488909$ |

All points are distinct and in the disk. For integer coordinates $(x,y),(u,v)$ in the table, replace their distance in millionths by the integer lower bound $\lfloor\sqrt{10^6((x-u)^2+(y-v)^2)}\rfloor$. Minimize the sum of these lower bounds over all Hamilton paths by the subset recurrence $D(S,i)=\min_{j\in S\setminus\{i\}}(D(S\setminus\{i\},j)+d_{ji})$ with singleton value zero. The [integer verifier](interior-competitors.py) computes the three displayed bounds using only square roots of integers, addition and comparisons.

For $n=9$, $C_9<1+14\pi/8<6.5$. For $n=10,11$, use $C_n\le C_{11}=1+9(\sqrt5-1)/2<6.57$ and the ten-point bound. For all $n\ge12$, the last configuration gives $H_n\ge7.488909>1+2\pi>C_n$. Thus the local family is globally suboptimal throughout the claimed range.
