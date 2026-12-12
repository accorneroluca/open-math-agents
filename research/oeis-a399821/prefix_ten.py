"""Exhaustive connected sieve for C(10), identifying shifts and reversals."""
from functools import cache
from math import gcd, isqrt
import sys, time

def primes(n):
    a = bytearray([1])*(n+1)
    a[:2] = bytes(2)
    for p in range(2,isqrt(n)+1):
        if a[p]: a[p*p::p] = bytes((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]

@cache
def sieve(p,w):
    return ((1<<(p*((w+p-1)//p)))-1)//((1<<p)-1)

def parts(s):
    # The union of [x,x+9] is connected in Z across a gap <=10.
    c=s|s<<1
    c|=c<<2
    c|=c<<4
    c|=c<<2
    while c:
        j=(c&-c).bit_length()-1
        s>>=j;c>>=j
        k=((c+1)&-(c+1)).bit_length()-1
        yield s&((1<<k)-1)
        c>>=k;s>>=k

def reflected(s):
    return min(s,int(format(s,'b')[::-1],2))

def wheel():
    m=3*5*7*11*13
    pts=[x for x in range(m) if gcd(x,m)==1]
    cuts=[i for i in range(len(pts)) if (pts[(i+1)%len(pts)]-pts[i])%m>10]
    pts+= [x+m for x in pts]
    return {reflected(sum(1<<(x-pts[i+1]) for x in pts[i+1:j+1])) for i,j in zip(cuts,cuts[1:]+[cuts[0]+len(pts)//2])}

def children(s,p):
    mask=sieve(p,s.bit_length())
    if any(not (s & mask<<r) for r in range(p)):
        yield s
    else:
        for r in range(p):
            yield from parts(s & ~(mask<<r))

def prefix(cut,stop,cap=300000):
    states=wheel()
    for p in primes(stop):
        if p<17:continue
        born=set()
        for s in states:
            for c in children(s,p):
                if c.bit_count()>=cut:born.add(reflected(c))
            if len(born)>cap:
                print('LIMIT',p,len(born),flush=True);return
        states=born
        print(p,len(states),max((s.bit_count() for s in states),default=cut-1),flush=True)
        if not states:
            print('PROVED C(10) <=',cut-1,flush=True);return
    return states

if __name__=='__main__': prefix(*map(int,sys.argv[1:]))
