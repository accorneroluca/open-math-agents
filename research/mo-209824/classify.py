"""Specialize the checked box verifier to enumerate shapes with exact ratio 32/15.

Usage: python classify.py BoxCertificate.cs EqualityCases.cs
       python classify.py --list output.log
"""
import ast
import re
import sys
from pathlib import Path


def build(source, target):
    text = source.read_text(encoding="utf-8-sig")
    changes = [
        ("if(minA>cap)return true;", "minA=15*Ceil(minA,15);if(minA>cap)return true;"),
        ("Ceil(2*den*OuterBox(outer,w*h),num)-1", "2*den*OuterBox(outer,w*h)/num"),
        ("num*minA/(2*den)", "(num*minA/(2*den)-1)"),
        ('Console.Write("Uncovered hull:");', '''if(A%15!=0)return true;
                if(!Exact(inner,num*A/(2*den)))throw new Exception("higher ratio");
                Console.Write("Equality hull:");'''),
        ("Console.WriteLine();return false;", "Console.WriteLine();return true;"),
        ("Ceil(2*w*h*den,num)-1", "(2*w*h*den/num)"),
        ("if(L<1||", "if(n!=32||d!=15||L<1||"),
    ]
    for before, after in changes:
        expected = 2 if before == "num*minA/(2*den)" else 1
        if text.count(before) != expected:
            raise ValueError(before)
        text = text.replace(before, after)
    target.write_text(text, encoding="utf-8")


def bezout(a, b):
    if b == 0:
        return abs(a), (1 if a>0 else -1), 0
    g, p, q = bezout(b, a%b)
    return g, q, p-(a//b)*q


def canonical(polygon):
    representatives = []
    for direction in (1,-1):
        for start,(u,v) in enumerate(polygon):
            seq = [polygon[(start+direction*j)%len(polygon)] for j in range(len(polygon))]
            a,b = seq[1][0]-u,seq[1][1]-v
            g,p,q = bezout(a,b)
            assert p*a+q*b == g
            coords = [(p*(x-u)+q*(y-v), direction*(a*(y-v)-b*(x-u))//g)
                      for x,y in seq]
            sx,sy = coords[2]
            assert sy > 0
            shear = sx//sy
            representatives.append(tuple((x-shear*y,y) for x,y in coords))
    return min(representatives)


if __name__ == "__main__":
    if sys.argv[1] in ("--list","--audit","--runners-up"):
        from collections import Counter
        result = Counter()
        boxes = set()
        nodes = 0
        for path in sys.argv[2:]:
            for line in Path(path).read_text(encoding="utf-8-sig").splitlines():
                if line.startswith("Equality hull:"):
                    poly = [ast.literal_eval(pair) for pair in re.findall(r"\(\d+,\d+\)",line)]
                    result[canonical(poly)] += 1
                else:
                    row = re.fullmatch(r"(\d+) x (\d+): PASS\s+(\d+) nodes",line)
                    if not row:
                        raise ValueError(line)
                    w,h,count=map(int,row.groups())
                    if (w,h) in boxes:
                        raise ValueError("Duplicate box")
                    boxes.add((w,h))
                    nodes+=count
        for poly, count in sorted(result.items()):
            print(count, poly)
        print("Affine equivalence classes:",len(result))
        if sys.argv[1] != "--list":
            sizes=(8,) if sys.argv[1]=="--audit" else (8,9)
            high=39 if len(sizes)==1 else 40
            assert boxes == {(w,h) for h in range(1,high+1) for w in range(1,h+1)}
            expected=set()
            for k in sizes:
                # The input hull for canonicalization is counterclockwise.
                ps=[(k-2,1),(0,k),(1,k),(k,k-1),(k,k-2),(k-1,0)]
                expected.add(canonical(list(reversed(ps))))
            assert set(result)==expected
            print("Verified",len(boxes),"boxes,",nodes,"nodes and exactly",len(expected),"expected classes")
    else:
        build(Path(sys.argv[1]), Path(sys.argv[2]))
