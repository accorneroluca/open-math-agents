"""Write the exhaustive normalized prefix states, identifying reflections."""
from prefix import primes,wheel,children
import sys
B=int(sys.argv[1]);cap=int(sys.argv[2]);states=wheel()
for p in primes(cap):
    if p<17:continue
    states={c for s in states for c in children(s,p) if c.bit_count()>=B}
out=set()
for s in states:
    w=s.bit_length()
    rev=int(format(s,"b")[::-1],2)
    out.add(min(s,rev))
with open(sys.argv[3],"w") as f:
    print(len(out),file=f)
    for s in sorted(out,key=lambda s:(s.bit_count(),s)):
        xs=[i for i in range(s.bit_length()) if s>>i&1]
        print(len(xs),*xs,file=f)
print(B,cap,len(states),len(out),max(s.bit_length() for s in out))
