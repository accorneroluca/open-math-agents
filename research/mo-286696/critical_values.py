"""Compute directly the exact critical values on the unit sphere; requires SymPy."""

import sympy as s
from verify_radicals import quartic, cycle_type

x,y,z=s.symbols("x y z")


def main():
    A=((-1,1,1),(0,-2,1),(0,0,-3))
    denominator,coeffs=quartic(A)
    assert denominator==60
    f=sum(c*x**a*y**b*z**k for (a,b,k),c in coeffs.items())
    fx,fy,fz=[s.diff(f,a) for a in (x,y,z)]
    P=(fx-x*fz).subs(z,1).expand()
    Q=(fy-y*fz).subs(z,1).expand()
    prs=s.subresultants(P,Q,y)
    roots=s.factor_list(prs[-1])[1]
    recovery=s.Poly(prs[-2],y)
    assert recovery.degree()==1
    a,b=recovery.all_coeffs()
    assert s.degree(s.gcd(fz.subs({z:0,y:1}),(x*fy-y*fx).subs({z:0,y:1})),x)==0
    assert fz.subs({x:1,y:0,z:0})!=0
    t=s.symbols('t')
    for r,e in roots:
        assert e==1 and s.gcd(a,r)==1
        ry=s.rem(-b*s.invert(a,r,x),r,x)
        N=s.rem(1+x*x+ry*ry,r,x)
        ff=s.Poly(f.subs(z,1),y)
        val=0
        for cj in ff.all_coeffs():
            val=s.rem(val*ry+cj,r,x)
        obj=s.rem(val*s.invert(60*N*N,r,x),r,x)
        result=s.Poly(s.resultant(r,t-obj,x),t).clear_denoms(convert=True)[1].primitive()[1]
        if result.LC()<0:
            result=-result
        print("coordinate factor",r,flush=True)
        print("critical value factors",s.factor_list(result.as_expr())[1],flush=True)
        if s.degree(r,x)==9:
            coefficients=[int(c) for c in reversed(result.all_coeffs())]
            assert len(coefficients)==10
            print("value coefficients (ascending)",coefficients,flush=True)
            print("real value intervals",s.polys.polytools.intervals(result,eps=s.Rational(1,100000)),flush=True)
            witnesses={}
            for prime in s.primerange(2,500):
                degrees=cycle_type(coefficients,int(prime))
                if degrees==[9]: witnesses.setdefault("transitive",(prime,degrees))
                if degrees and 7 in degrees: witnesses.setdefault("primitive",(prime,degrees))
                if degrees and degrees.count(2)==1 and all(i==2 or i%2 for i in degrees):
                    witnesses.setdefault("swap",(prime,degrees))
                if len(witnesses)==3: break
            print("Galois witnesses",witnesses,flush=True)
            assert len(witnesses)==3


if __name__=="__main__":
    main()
