# Case 1,2,3,4 same colour, odd k >= 5: ladder (6),(7),(8),(11') + binary split closes it.
from fractions import Fraction as F
from pysat.solvers import Cadical153
def I(k,C,y,parts):
    assert sum(n for n,x in parts)==k and all(n>=1 for n,x in parts) and sum(F(n,x) for n,x in parts)==F(1,y)
    assert all(1<=v<=3*k*k for v in [y]+[x for n,x in parts]); C.append((y,tuple(x for n,x in parts)))
def clauses(k):
    C=[]; p=2
    while 4*p<=2*k:
        I(k,C,p,[(1,3*p//2),(k-1,3*p*(k-1))]); I(k,C,3*p//2,[(1,2*p),(k-1,6*p*(k-1))])
        I(k,C,3*p,[(k-2,3*p*(k-1)),(2,6*p*(k-1))]); I(k,C,4*p,[((k-3)//2,3*p*(k-1)),((k+3)//2,6*p*(k-1))])
        p*=2
    p=2
    while not (2*p<k<4*p): p*=2
    I(k,C,1,[(4*p-k,2*p),(2*k-4*p,4*p)])
    return C
bad=[]
for k in range(5,4001,2):
    C=clauses(k); vs=sorted(set(v for y,xs in C for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}
    s=Cadical153()
    for y,xs in C:
        l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l); s.add_clause([-a for a in l])
    if s.solve(assumptions=[idx[v] for v in (1,2,3,4) if v in idx]): bad.append(k)
print('odd k in [5,4000] where ladder fails:',bad)
