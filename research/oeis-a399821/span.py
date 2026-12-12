"""Exhaustive span bounds with explicit length-only pruning; also find witnesses."""
from clusters import parts, primes, sieve_mask, verify, wheel
from pathlib import Path
from sys import argv


def canonical(s):
    rev=int(bin(s)[:1:-1],2)
    return min(s,rev)


def search(n, lower, width, maxp):
    states,last=wheel(n)
    print("wheel",n,last,len(states),max(s.bit_length()-1 for s in states),flush=True)
    lower//=2
    largest=max(s.bit_count() for s in states)
    for p in primes(min(largest,maxp)):
        if p<=last:continue
        out=set()
        for s in states:
            if s.bit_length()-1<lower:continue
            m=sieve_mask(p,s.bit_length())
            if p>s.bit_count() or any(not s&(m<<r) for r in range(p)):
                out.add(s)
                continue
            for r in range(p):
                for chunk in parts(s&~(m<<r),n):
                    if chunk.bit_length()-1>=lower:
                        out.add(canonical(chunk))
        states=sorted(out,key=lambda a:(a.bit_length(),a.bit_count(),a),reverse=True)
        if width:
            states=states[:width]
        print(p,len(states),2*(states[0].bit_length()-1) if states else 0,flush=True)
        if not states:
            print("No span >=",2*lower,"exhaustive" if width==0 else "beam")
            return
        if len(states)>60000:
            print("Size limit; highest exhaustive span bound",2*(states[0].bit_length()-1))
            return
        if p>=max(v.bit_count() for v in states):break
    for s in states[:100]:
        values=[2*j for j in range(s.bit_length()) if (s>>j)&1]
        try:
            result=verify(values,n)
        except AssertionError:
            continue
        print("verified witness",result)
        if width:
            Path(argv[5]).write_text(" ".join(map(str,values))+"\n")
        return


if __name__=="__main__":
    search(*map(int,argv[1:5]))
