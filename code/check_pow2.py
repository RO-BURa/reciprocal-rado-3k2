# Check the case analysis proof of f2(2^m) <= 3k^2: build exactly the identities of the proof,
# verify each one exactly (Fractions, bounds), and verify by SAT that these clauses alone are unsatisfiable.
from fractions import Fraction as F
from pysat.solvers import Cadical153
import sys
def ident(k, y, parts):
    N=3*k*k
    assert sum(n for n,x in parts)==k, (y,parts)
    assert all(n>=1 for n,x in parts), (y,parts)
    assert sum(F(n,x) for n,x in parts)==F(1,y), (y,parts)
    for v in [y]+[x for n,x in parts]: assert 1<=v<=N and v==int(v)
    return (y, tuple(x for n,x in parts))
def proof_clauses(m):
    k=2**m; C=[]; I=lambda y,parts: C.append(ident(k,y,parts))
    # basic: a and ak
    for a in set([1,2,3,6,2*k,3*k,k//2] + [2**i for i in range(m+2)] + [3*2**i for i in range(m+1)]):
        if a>=1 and a*k<=3*k*k: I(a,[(k,a*k)])
    # Case 1: D(2) != D(3)
    I(2,[(k//2,3*k//2),(k//2,3*k)])
    I(3,[(k//2-1,3*k//2),(1,2*k),(k//2,3*k*k)])
    # Cases 2,3: chain identities (6)-(11), j=0 gives case 2's identities
    if k>=8:
        for j in range(0,m-1):
            p=2**j
            if j>=1:
                I(p,[(1,3*p//2),(k-1,3*p*(k-1))])
                I(3*p//2,[(1,2*p),(k-1,6*p*(k-1))])
                I(3*p,[(k-2,3*p*(k-1)),(2,6*p*(k-1))])
            I(p,[(2,3*p),(k-2,3*p*(k-2))])
            I(p,[(1,2*p),(1,3*p),(k-2,6*p*(k-2))])
            I(4*p,[(k//2-3,3*p*(k-2)),(k//2+3,6*p*(k-2))])
    # New case: D(1) != D(2)
    I(2,[(k//4,k),(3*k//4,3*k)])
    if m%2==0:
        I(3,[((k-1)//3,k),(2*(k-1)//3,2*k*k),(1,3*k*k)])
    elif m>=5:
        I(2,[(3*k//8,k),(5*k//8,5*k)])
        I(2,[(7*k//16,k),(9*k//16,9*k)])
        I(6,[((k-2)//6,k),((k-2)//3,2*k*k),((k+2)//2,3*k*k)])
        I(6,[(5*k//8,5*k),(3*k//8,9*k)])
    if m==2:  # k=4: 12-identity certificate found by SAT (only uses D(1); covers every colouring)
        for y,parts in [(1,[(1,2),(3,6)]),(2,[(1,3),(2,16),(1,24)]),(2,[(1,4),(3,12)]),(3,[(1,4),(2,32),(1,48)]),(3,[(1,6),(1,8),(2,48)])]: I(y,parts)
        for a in [4,6,8,12]: I(a,[(4,4*a)])
    if m==3:  # k=8, case D(1) != D(2)
        I(6,[(1,8),(2,128),(5,192)]); I(1,[(5,6),(2,16),(1,24)]); I(2,[(2,8),(6,24)]); I(16,[(8,128)]); I(24,[(8,192)])
    return k,C
def sat(C):
    vs=sorted(set(v for y,xs in C for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}
    s=Cadical153()
    for y,xs in C:
        l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l); s.add_clause([-a for a in l])
    return s.solve(), len(vs)
for m in range(2,int(sys.argv[1]) if len(sys.argv)>1 else 40):
    k,C=proof_clauses(m); r,nv=sat(C)
    print(m,k,len(C),nv,'SAT(gap!)' if r else 'UNSAT')
