# Generic checker of the case-H argument for k = q*m (q fixed), given:
#   data/famq{q}_j{J}.json  final families,  data/forceq{q}.json  constant forcing chain.
from fractions import Fraction as F
import json, sys, math
from pysat.solvers import Cadical153
def load(q,J):
    fams=[[F(x) for x in f] for f in json.load(open(f'../data/famq{q}_j{J}.json'))]
    fc=json.load(open(f'../data/forceq{q}.json'))
    return fams,fc
def ident(k,y,parts):
    parts=[(int(n),x) for n,x in parts if n!=0]
    assert all(n>=1 for n,x in parts), (y,parts)
    assert sum(n for n,x in parts)==k, (y,parts)
    assert sum(F(n,x) for n,x in parts)==F(1,y), (y,parts)
    assert all(1<=v<=3*k*k for v in [y]+[x for n,x in parts]), (y,parts)
    return (y,tuple(x for n,x in parts))
def red_engine_m(q,m,j):
    # 1/y = alpha/(j m) + n1/(3k) + n2/(4k): n1 = 12V-3N, n2 = 4N-12V, V = k/y - k*alpha/(j m), N = k-alpha
    k=q*m
    for y in (1,2):
        for alpha in range(1,k):
            V=F(k,y)-F(k*alpha,j*m); N=k-alpha
            n1=12*V-3*N; n2=4*N-12*V
            if n1.denominator==1 and n2.denominator==1 and n1>=0 and n2>=0:
                return y,[(alpha,j*m),(n1,3*k),(n2,4*k)]
    return None
def clauses(q,m,fams,fc):
    k=q*m; C=[]; I=lambda y,p: C.append(ident(k,y,p))
    # final identity
    fin=None
    for y,s,c,a,j1,j2,u1,v1,u2,v2 in fams:
        n1=u1*m+v1; n2=u2*m+v2
        if n1.denominator==1 and n2.denominator==1 and n1>=1 and n2>=1:
            fin=(int(y),[(a,int(c)),(n1,int(j1)*m),(n2,int(j2)*m),(s*m,3*k*k)]); break
    if fin is None: raise Exception('final')
    I(*fin)
    blue_needed=set([fin[0]]+[x for n,x in fin[1]][:-1])
    # constants forcing chain (all constants in fc, include their b's)
    for t,f in fc.items():
        t=int(t)
        I(f['y'],[(f['alpha'],t),(f['N1']*m+f['c1'],f['b1']*k),(f['N2']*m+f['c2'],f['b2']*k)])
        for b in (f['b1'],f['b2'],t): I(b,[(k,b*k)])
    # m-multiples
    for x in blue_needed:
        if x%m==0 and x//m not in (q,2*q) and x>=m:
            r=red_engine_m(q,m,x//m)
            if r is None: raise Exception('mult %d'%(x//m))
            I(*r); I(x,[(k,x*k)])
    for a in (1,2,3,4):
        I(a,[(k,a*k)])
    I(3*k,[(k,3*k*k)])
    return C
def unsat(C):
    vs=sorted(set(v for y,xs in C for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}
    s=Cadical153()
    for y,xs in C:
        l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l); s.add_clause([-a for a in l])
    return not s.solve(assumptions=[idx[1],idx[2],-idx[3],-idx[4]])
if __name__=='__main__':
    q,J,lo,hi=map(int,sys.argv[1:5])
    fams,fc=load(q,J); bad=[]
    for m in range(lo,hi,2):
        if math.gcd(m,q)!=1: continue
        try: ok=unsat(clauses(q,m,fams,fc))
        except Exception as e: ok=False
        if not ok: bad.append(m)
    print('q',q,'m in [%d,%d) fails:'%(lo,hi),bad[:40],'count',len(bad),'max',max(bad) if bad else None)
