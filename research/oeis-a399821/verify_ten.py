"""Independent direct verification of an A399821 witness (no optimizer imports)."""
from math import isqrt
from pathlib import Path
import sys

def verify(path):
    a=list(map(int,Path(path).read_text().split()))
    assert a and a[0]==0
    gaps=[y-x for x,y in zip(a,a[1:])]
    assert min(gaps)>0 and max(gaps)<=20
    checked=0
    for p in range(2,len(a)+1):
        if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
        assert len({x%p for x in a})<p,(p,'all residues covered')
        checked+=1
    return len(a),a[-1],max(gaps),checked
if __name__=='__main__':
    n,s,g,c=verify(sys.argv[1])
    print(f'{n} points, span {s}, maximum gap {g}, {c} prime moduli verified')
