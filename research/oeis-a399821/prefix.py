"""Exhaustive prefix sieve with a cardinality cutoff in half-coordinates."""
from functools import cache
from math import gcd
import sys, time

def primes(n):
    a=[True]*(n+1)
    for j in range(2,int(n**.5)+1):
        if a[j]:a[j*j::j]=[False]*((n-j*j)//j+1)
    return [j for j in range(2,n+1) if a[j]]

def wheel():
    m=3*5*7*11*13
    xs=[i for i in range(m) if gcd(i,m)==1]
    cuts=[i for i in range(len(xs)) if (xs[(i+1)%len(xs)]-xs[i])%m>9]
    ys=xs+[a+m for a in xs]
    return {sum(1<<(x-ys[a+1]) for x in ys[a+1:b+1])
            for a,b in zip(cuts,cuts[1:]+[cuts[0]+len(xs)])}

@cache
def sieve(p,w):
    return ((1<<(p*((w+p-1)//p)))-1)//((1<<p)-1)

def components(s):
    c=s|s<<1
    c|=c<<2
    c|=c<<4
    c|=c<<1
    while c:
        j=(c&-c).bit_length()-1
        s>>=j;c>>=j
        k=((c+1)&-(c+1)).bit_length()-1
        yield s&((1<<k)-1)
        s>>=k;c>>=k

def children(s,p):
    m=sieve(p,s.bit_length())
    if any(not s&(m<<r) for r in range(p)):
        yield s
        return
    for r in range(p):
        yield from components(s&~(m<<r))

def main(cut,cap):
    states=wheel()
    for p in primes(cap):
        if p<17:continue
        states={c for s in states for c in children(s,p) if c.bit_count()>=cut}
        print(p,len(states),max((s.bit_count() for s in states),default=cut-1),
              max((s.bit_length()-1 for s in states),default=0),flush=True)
        if not states:break

if __name__=="__main__":
    main(*map(int,sys.argv[1:]))
