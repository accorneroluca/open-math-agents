"""Find and independently check admissible tuples with consecutive gaps ≤2n.

Work in half-coordinates: multiplication by two does not affect odd moduli.
The beam finds lower bounds. No optimality claim follows from a truncated beam.
"""
from functools import cache
from math import gcd
from pathlib import Path
from sys import argv


def primes(n):
    a = bytearray([1])*(n+1)
    if n>=0: a[0]=0
    if n>=1: a[1]=0
    for i in range(2,int(n**.5)+1):
        if a[i]:
            a[i*i::i] = bytes((n-i*i)//i+1)
    return [i for i in range(2,n+1) if a[i]]


def parts(points, gap):
    if not points:
        return
    cover = points
    step = 1
    while step < gap:
        take = min(step,gap-step)
        cover |= cover << take
        step += take
    while cover:
        d = (cover & -cover).bit_length()-1
        cover >>= d
        points >>= d
        run = ((cover+1) & -(cover+1)).bit_length()-1
        yield points & ((1<<run)-1)
        cover >>= run
        points >>= run


def wheel(n):
    m=1
    for p in primes(80)[1:]:
        m *= p
        values = [i for i in range(m) if gcd(i,m)==1]
        cuts = [i for i in range(len(values)) if (values[(i+1)%len(values)]-values[i])%m>n]
        if cuts:
            data = values + [v+m for v in values]
            masks=set()
            for a,b in zip(cuts,cuts[1:]+[cuts[0]+len(values)]):
                group=data[a+1:b+1]
                masks.add(sum(1<<(t-group[0]) for t in group))
            return masks,p
    raise ValueError(n)


@cache
def sieve_mask(p, size):
    return ((1<<(p*((size+p-1)//p)))-1)//((1<<p)-1)


def beam(n, width):
    states, last = wheel(n)
    limit = max(s.bit_count() for s in states)
    print("first wheel",last,len(states),limit,flush=True)
    for p in primes(limit):
        if p<=last:
            continue
        current = set()
        for s in states:
            if p>s.bit_count():
                current.add(s)
                continue
            m = sieve_mask(p,s.bit_length())
            mask = m
            for _ in range(p):
                if not s&mask:
                    current.add(s)
                    break
                mask <<= 1
            else:
                for r in range(p):
                    current.update(parts(s&~(m<<r),n))
        states = sorted(current,key=lambda s:(s.bit_count(),s.bit_length(),s),reverse=True)[:width]
        if p<=53 or len(states)==1:
            print(p,len(states),states[0].bit_count(),flush=True)
        if p>=states[0].bit_count():
            break
    best = states[0]
    return [2*i for i in range(best.bit_length()) if (best>>i)&1]


def verify(values, n):
    assert values[0]==0 and all(0<b-a<=2*n for a,b in zip(values,values[1:]))
    for p in primes(len(values)):
        assert len({x%p for x in values})<p
    return len(values),values[-1]


if __name__=="__main__":
    n=int(argv[1])
    path=Path(argv[3])
    if argv[2]=="verify":
        chosen=list(map(int,path.read_text().split()))
    else:
        chosen=beam(n,int(argv[2]))
        path.write_text(" ".join(map(str,chosen))+"\n")
    print("certified (cardinality,span)",verify(chosen,n))
