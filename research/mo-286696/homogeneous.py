"""Independent homogeneous elimination using 36 by 36 integer evaluation matrices."""

from itertools import permutations

import sympy as sp
from sympy.polys.matrices import DomainMatrix


def interpolate_values(vals, t):
    """Interpolate at consecutive integers with Newton forward differences."""
    answer = 0
    basis = 1
    for k in range(len(vals)):
        answer += vals[0] * basis
        vals = [b-a for a,b in zip(vals, vals[1:])]
        basis = sp.expand(basis*(t-k)/(k+1))
    return sp.Poly(answer, t).primitive()[1]


def main():
    x,y,z,t = sp.symbols("x y z t")
    vs = x,y,z
    n = x*x+y*y+z*z
    v = sp.Matrix(vs)
    a = sp.Matrix([[-1,1,1],[0,-2,1],[0,0,-3]])
    spectral = []
    for j in (1,2,3):
        ej=sp.eye(3)
        for l in (1,2,3):
            if l!=j:
                ej=ej*(a+l*sp.eye(3))/(l-j)
        spectral.append((v.T*ej*v)[0].expand())
    score = sum(q*r/(i+j) for i,q in enumerate(spectral,1)
                for j,r in enumerate(spectral,1)).expand()
    print("spectral quadratics:",spectral,flush=True)
    print("score x 60:",(60*score).expand(),flush=True)
    residual=(60*score-60*t*n*n).expand()
    d0=[sp.Poly(residual.diff(var).subs(t,0),*vs).as_dict() for var in vs]
    d1=[sp.Poly(residual.diff(var).diff(t),*vs).as_dict() for var in vs]
    mons=[(i,j,7-i-j) for i in range(8) for j in range(8-i)]
    index={p:i for i,p in enumerate(mons)}
    accumulated=None
    for order in permutations(range(3)):
        const=sp.zeros(36)
        slope=sp.zeros(36)
        for i,m in enumerate(mons):
            j=next(j for j in order if m[j]>=3)
            multiplier=tuple(m[k]-3*(j==k) for k in range(3))
            for coeff,mat in [(d0[j],const),(d1[j],slope)]:
                for exponent,value in coeff.items():
                    col=index[tuple(u+w for u,w in zip(multiplier,exponent))]
                    mat[i,col]=value
        values=[DomainMatrix.from_Matrix(const+k*slope).det() for k in range(37)]
        det=interpolate_values(values,t)
        accumulated=det if accumulated is None else sp.gcd(accumulated,det)
        factors=sp.factor_list(accumulated)[1]
        print("order",order,"gcd factors",[(f.degree(),e) for f,e in factors],flush=True)
        if len(factors)==2 and max(f.degree() for f,e in factors)==9:
            break
    print("gcd",[(f.as_expr(),e) for f,e in factors],flush=True)
    assert sorted((f.degree(),e) for f,e in factors)==[(1,4),(9,1)]
    poly=next(f for f,e in factors if f.degree()==9)
    intervals = [(sp.Rational(14,100), sp.Rational(15,100)),
                 (sp.Rational(22,100), sp.Rational(23,100)),
                 (sp.Rational(63,100), sp.Rational(64,100))]
    assert poly.count_roots(-sp.oo,sp.oo) == 3
    assert all(poly.count_roots(a,b) == 1 for a,b in intervals)
    print("isolating intervals:", intervals)
    for prime, degrees in [(11,[1,1,2,5]),(23,[2,7]),(31,[9])]:
        fact=sp.factor_list(poly.as_expr(),t,modulus=prime)[1]
        assert all(e==1 for f,e in fact)
        assert sorted(sp.degree(f,t) for f,e in fact)==degrees
        print(prime,[(sp.degree(f,t),f) for f,e in fact],flush=True)


if __name__=="__main__":
    main()
