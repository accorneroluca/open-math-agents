"""Reproduce the exact ternary quartic, stationary resultant, and finite-field cycle types."""

from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import gcd,lcm


def quartic(A):
    pairs=list(combinations_with_replacement(range(3),2))
    idx={key:i for i,(a,b) in enumerate(pairs) for key in ((a,b),(b,a))}
    L=[[F(0)]*12 for ij in pairs]
    for row,(i,j) in enumerate(pairs):
        L[row][row+6]=1
        for k in range(3):
            L[row][idx[k,j]]-=A[i][k]
            L[row][idx[i,k]]-=A[j][k]
    for i in range(6):
        k=next(k for k in range(i,6) if L[k][i])
        L[i],L[k]=L[k],L[i]
        L[i]=[x/L[i][i] for x in L[i]]
        for k in range(6):
            if k!=i:
                ratio=L[k][i]
                L[k]=[x-ratio*y for x,y in zip(L[k],L[i])]
    f={}
    for i,ij in enumerate(pairs):
        for j,kl in enumerate(pairs):
            a=tuple((ij+kl).count(h) for h in range(3))
            f[a]=f.get(a,0)+L[i][j+6]*(1 if ij[0]==ij[1] else 2)
    den=lcm(*(c.denominator for c in f.values()))
    return den,{a:int(c*den) for a,c in f.items() if c}


def determinant(M):
    """Fraction-free elimination with row interchanges."""
    m=[r.copy() for r in M]
    prior=1
    sign=1
    for i in range(len(m)-1):
        k=next((k for k in range(i,len(m)) if m[k][i]),None)
        if k is None:
            return 0
        if k!=i:
            m[i],m[k]=m[k],m[i]
            sign*=-1
        p=m[i][i]
        for j in range(i+1,len(m)):
            for k in range(i+1,len(m)):
                a=p*m[j][k]-m[j][i]*m[i][k]
                assert a%prior==0
                m[j][k]=a//prior
        prior=p
    return sign*m[-1][-1]


def stationary(f):
    P,Q={},{}
    def add(poly,key,c):
        poly[key]=poly.get(key,0)+c
    for (a,b,c),u in f.items():
        if a: add(P,(a-1,b),u*a)
        if b: add(Q,(a,b-1),u*b)
        if c:
            add(P,(a+1,b),-c*u)
            add(Q,(a,b+1),-c*u)
    return ({k:c for k,c in d.items() if c} for d in (P,Q))


def resultant(P,Q):
    m=max(b for a,b in P)
    n=max(b for a,b in Q)
    limit=n*max(a for a,b in P)+m*max(a for a,b in Q)
    def at(poly,t,degree):
        r=[0]*(degree+1)
        for (a,b),c in poly.items():
            r[degree-b]+=c*t**a
        return r
    values=[]
    for t in range(limit+1):
        U,V=at(P,t,m),at(Q,t,n)
        M=[[0]*i+U+[0]*(n-1-i) for i in range(n)]
        M+=[[0]*j+V+[0]*(m-1-j) for j in range(m)]
        values.append(determinant(M))
    out=[F(0)]*(limit+1)
    binom=[F(1)]
    for k in range(limit+1):
        for i,v in enumerate(binom):
            out[i]+=values[0]*v
        values=[b-a for a,b in zip(values,values[1:])]
        nxt=[F(0)]*(len(binom)+1)
        for i,v in enumerate(binom):
            nxt[i]-=k*v/(k+1)
            nxt[i+1]+=v/(k+1)
        binom=nxt
    while out and not out[-1]:
        out.pop()
    assert all(c.denominator==1 for c in out)
    out=[int(c) for c in out]
    common=gcd(*out)*(1 if out[-1]>0 else -1)
    return [c//common for c in out]


def trim(u):
    while u and u[-1]==0:
        u.pop()
    return u


def divmod_poly(u,v,p):
    u=trim([a%p for a in u])
    v=trim([a%p for a in v])
    lead=pow(v[-1],-1,p)
    while len(u)>=len(v):
        k=len(u)-len(v)
        c=u[-1]*lead
        for i,b in enumerate(v):
            u[i+k]=(u[i+k]-c*b)%p
        trim(u)
    return u


def gcdpoly(u,v,p):
    while v:
        u,v=v,divmod_poly(u,v,p)
    return u


def times(u,v,mod,p):
    a=[0]*(len(u)+len(v)-1)
    for i,x in enumerate(u):
        for j,y in enumerate(v):
            a[i+j]+=x*y
    return divmod_poly(a,mod,p)


def power(u,e,mod,p):
    acc=[1]
    while e:
        if e%2:
            acc=times(acc,u,mod,p)
        u=times(u,u,mod,p)
        e//=2
    return acc


def cycle_type(R,p):
    if R[-1]%p==0:
        return None
    f=[c%p for c in R]
    if len(gcdpoly(f,trim([i*f[i]%p for i in range(1,len(f))]),p))!=1:
        return None
    factors=[]
    h=[0,1]
    for k in range(1,len(f)):
        h=power(h,p,f,p)
        hmx=(h+[0,0])[:max(2,len(h))]
        hmx[1]=(hmx[1]-1)%p
        count=len(gcdpoly(f,trim(hmx),p))-1-sum(j for j in factors if k%j==0)
        assert count>=0 and count%k==0
        factors.extend([k]*(count//k))
        if sum(factors)==len(R)-1:
            return factors
    raise AssertionError("finite-field factor count")


if __name__=="__main__":
    denominator,f=quartic(((-1,1,1),(0,-2,1),(0,0,-3)))
    assert denominator==60
    R=resultant(*stationary(f))
    small=[2,-2,30,55,50]
    large=[-896,-8256,-27992,-68312,-102074,-124354,-46711,-7786,5610,2420]
    product=[0]*14
    for i,c in enumerate(small):
        for j,d in enumerate(large):
            product[i+j]+=c*d
    assert R==product
    V=[-553013811957577,34046441306911374,-920123214708070812,14259188684824077384,
       -138992333114010988800,879232995092066112000,-3586285983792015360000,
       9012024340834959360000,-12471029730902016000000,7036591977529344000000]
    assert cycle_type(V,23)==[2,7] and cycle_type(V,31)==[9]
    print("Verified the quartic and both stationary-coordinate factors; value cycle types (2,7) and (9).")
