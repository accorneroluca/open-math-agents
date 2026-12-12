"""Specialize BoxCertificate.cs to enumerate all polygons of ratio >=81/38."""
from pathlib import Path
from sys import argv

src,target = map(Path,argv[1:])
text=src.read_text(encoding="utf-8-sig")
changes=[
    ("Ceil(2*den*OuterBox(outer,w*h),num)-1","2*den*OuterBox(outer,w*h)/num"),
    ("num*minA/(2*den)","(Ceil(num*minA,2*den)-1)"),
    ('Console.Write("Uncovered hull:");','Console.Write("Equality hull:");'),
    ("Console.WriteLine();return false;","Console.WriteLine();return true;"),
    ("Ceil(2*w*h*den,num)-1","(2*w*h*den/num)"),
    ("if(L<1||", "if(n!=81||d!=38||L<1||"),
]
for before,after in changes:
    if text.count(before)!=(2 if before=='num*minA/(2*den)' else 1):
        raise ValueError(before)
    text=text.replace(before,after)
target.write_text(text,encoding="utf-8")
