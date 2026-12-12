"""Verify three rational disk configurations by lower-bounding every path."""
from math import isqrt

axes=[(1000,0),(-1000,0),(0,1000),(0,-1000)]
octagon=axes+[(i,j) for i in (-707,707) for j in (-707,707)]
hexagon=axes[:2]+[(i,j) for i in (-500,500) for j in (-866,866)]
competitors=[
    hexagon+[(250,144),(-250,144),(0,-288)],
    octagon+[(250,0),(-250,0)],
    octagon+[(400,0),(-400,0),(0,400),(0,-400)],
]

def lower_bound(points):
    n=len(points)
    assert len(set(points))==n and all(x*x+y*y<=10**6 for x,y in points)
    # Coordinates are thousandths of the disk radius; lengths are millionths.
    dist=[[isqrt(10**6*((x-z)**2+(y-w)**2)) for z,w in points] for x,y in points]
    dp={}
    for mask in range(1,1<<n):
        used=[i for i in range(n) if mask>>i&1]
        for i in used:
            rest=mask^(1<<i)
            dp[mask,i]=min((dp[rest,j]+dist[j][i] for j in used if j!=i),default=0)
    return min(dp[(1<<n)-1,i] for i in range(n))

for pts,threshold in zip(competitors,[6500000,6570000,7286000]):
    length=lower_bound(pts)
    print(len(pts),length)
    assert length>threshold
