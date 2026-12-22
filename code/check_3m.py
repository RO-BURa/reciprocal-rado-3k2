# Check of the k = 3m argument (case H: 1,2 red; 3,4 blue), m odd, 3 does not divide m.
from fractions import Fraction as F
import json, sys
from pysat.solvers import Cadical153
fams=[[F(x) for x in f] for f in json.load(open('../data/fam3m_final_j12346.json'))]
def ident(k,y,parts):
    parts=[(n,x) for n,x in parts if n!=0]
    assert all(n>=1 and float(n).is_integer() for n,x in parts), (y,parts)
    assert sum(n for n,x in parts)==k, (y,parts)
    assert sum(F(n,x) for n,x in parts)==F(1,y), (y,parts)
    assert all(1<=v<=3*k*k for v in [y]+[x for n,x in parts])
    return (y,tuple(x for n,x in parts))
def clauses(m):
    k=3*m; C=[]
    I=lambda y,p: C.append(ident(k,y,[(int(n),x) for n,x in p]))
    for a in (1,2,3,4,9,3*k, m,2*m,4*m,27,54):
        if a*k<=3*k*k: I(a,[(k,a*k)])
    # 9 blue
    I(2,[(2,9),(m+6,3*k),(2*m-8,4*k)])
    # 27, 54 blue
    I(1,[(20,27),(2*m+10,3*k),(m-30,9*k)])
    I(1,[(40,54),(2*m+20,3*k),(m-60,9*k)])
    # m, 2m, 4m blue
    a=-(-3*m//4)
    assert 27*m-33*a>=0; I(1,[(a,m),(27*m-33*a,3*k),(32*a-24*m,4*k)])
    a=-(-24*m//14); assert 27*m-15*a>=0; I(1,[(a,2*m),(27*m-15*a,3*k),(14*a-24*m,4*k)])
    a=-(-6*m//5); assert 9*m-6*a>=0; I(2,[(a,4*m),(9*m-6*a,3*k),(5*a-6*m,4*k)])
    # final identity
    for y,s,c,a,j1,j2,u1,v1,u2,v2 in fams:
        n1=u1*m+v1; n2=u2*m+v2
        if n1.denominator==1 and n2.denominator==1 and n1>=1 and n2>=1:
            I(int(y),[(int(a),int(c)),(n1,int(j1)*m),(n2,int(j2)*m),(int(s)*m,3*k*k)]); break
    else: raise Exception('no final family')
    return C
def unsat(C):
    vs=sorted(set(v for y,xs in C for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}
    s=Cadical153()
    for y,xs in C:
        l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l); s.add_clause([-a for a in l])
    return not s.solve(assumptions=[idx[1],idx[2],-idx[3],-idx[4]])
lo,hi=int(sys.argv[1]),int(sys.argv[2])
bad=[]; first=None
for m in range(lo,hi,2):
    if m%3==0: continue
    try:
        ok=unsat(clauses(m))
    except Exception as e:
        ok=False
    if not ok: bad.append(m)
print('m in [%d,%d): argument fails for'%(lo,hi), bad[:50], 'count',len(bad))
