"""Rational audit of the six-point disk path upper bound.

Uses the exact rational arc and determinant enclosures from independent.py.
"""
from independent import TURN, S, arc, boundary_distance, ceil_sqrt, outside_edge
from math import isqrt
import sys

N=6
M=N-1
TARGET=2*S+3*isqrt((5*S*S-S*ceil_sqrt(5*S*S))//2)
plan=[]
for mask in range(1,1<<N):
    if mask.bit_count()<2:
        continue
    for end in range(N):
        if mask>>end&1:
            prev=mask^(1<<end)
            plan.append((N*mask+end, [(N*prev+j,N*j+end) for j in range(N) if prev>>j&1]))


def shortest_upper(edges):
    dp=[0]*(N*(1<<N))
    for index,pred in plan:
        dp[index]=min(dp[i]+edges[j] for i,j in pred)
    return min(dp[-N:])


def verify(k):
    if not 3<=k<=5:
        raise ValueError(k)
    hi=((k-1)*TURN+k-1)//k
    box=[(0,(TURN+2)//3)]+[(0,hi)]*(k-3)+[(TURN//2,hi)]+[(-S,S)]*(2*(N-k))
    visits=local=0
    def rec():
        nonlocal visits,local
        visits+=1
        ang=[(0,0)]+box[:k-1]
        # All gaps are at most the last, and the first is at most the penultimate.
        if ang[1][0]>ang[-1][1]-ang[-2][0]:
            return
        if any(ang[i][0]>ang[j][1] for j in range(k) for i in range(j)):
            return
        if any(ang[i+1][0]-ang[i][1]>TURN-ang[-1][0] for i in range(k-1)):
            return
        pts=[arc(*iv) for iv in ang]
        for j in range(k-1,len(box),2):
            p=box[j]+box[j+1]
            close_x=max(0,p[0],-p[1])
            close_y=max(0,p[2],-p[3])
            if close_x**2+close_y**2>S*S:
                return
            if len(pts)>k and pts[-1][0]>p[1]:
                return
            if any(outside_edge(pts[i],pts[(i+1)%k],p) for i in range(k)):
                return
            pts.append(p)
        if k==M and all(max(96*abs(M*u-i*TURN) for u in iv)<=M*TURN
                for i,iv in enumerate(ang)) and max(map(abs,pts[M]))<=S//16:
            local+=1
            return
        edges=[0]*(N*N)
        for i in range(N):
            for j in range(i):
                a,b=pts[i],pts[j]
                dx=max(a[1]-b[0],b[1]-a[0])
                dy=max(a[3]-b[2],b[3]-a[2])
                D=min(2*S,ceil_sqrt(dx*dx+dy*dy))
                if i<k:
                    D=min(D,boundary_distance(max(0,ang[i][0]-ang[j][1]),ang[i][1]-ang[j][0]))
                edges[N*i+j]=edges[N*j+i]=D
        if shortest_upper(edges)<=TARGET:
            return
        def priority(j):
            a,b=box[j]
            return 0 if b-a<=1 else (b-a)*(5*S if j<k-1 else TURN)
        j=max(range(len(box)),key=priority)
        assert priority(j), ("Unresolved cell",box)
        a,b=box[j]
        mid=(a+b)//2
        box[j]=(a,mid)
        rec()
        box[j]=(mid,b)
        rec()
        box[j]=(a,b)
    rec()
    print(f"{k} hull vertices: {visits} boxes, {local} local boxes, all certified",flush=True)


if __name__=="__main__":
    for arg in sys.argv[1:] or ["3","4","5"]:
        verify(int(arg))
