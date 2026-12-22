# Structured clause set for one odd k (all colourings): ladder (case iv) + parametric cores (ii, i_b, iii)
# + general case-H construction. Writes data/cores_struct/k{k}.json in the cores format.
import json, sys, math
from fractions import Fraction as F
import sympy as sp
import re
K=sp.Symbol('k')
def fix(l):
    s=l.replace('^','**'); s=re.sub(r'(\d)k',r'\1*k',s); s=re.sub(r'(\d)\(',r'\1*(',s); s=re.sub(r'k\(',r'k*(',s); return s
def E(l): return sp.sympify(fix(l),locals={'k':K})
import general_H as GH
def ladder(k):
    out=[]; p=2
    def I(y,parts): out.append((y,[x for n,x in parts],[n for n,x in parts]))
    while 4*p<=2*k:
        I(p,[(1,3*p//2),(k-1,3*p*(k-1))]); I(3*p//2,[(1,2*p),(k-1,6*p*(k-1))])
        I(3*p,[(k-2,3*p*(k-1)),(2,6*p*(k-1))]); I(4*p,[((k-3)//2,3*p*(k-1)),((k+3)//2,6*p*(k-1))])
        p*=2
    p=2
    while not (2*p<k<4*p): p*=2
    I(1,[(4*p-k,2*p),(2*k-4*p,4*p)])
    return out
def param(k):
    fn='../data/paramcore_%s_4.json'%('201' if k%4==1 else '203')
    d=json.load(open(fn)); out=[]
    for nm,core in d['cores'].items():
        for key,al,be in core:
            y=int(E(key[0]).subs(K,k)); xs=[int(E(x).subs(K,k)) for x in key[1:]]
            ns=[int(F(a)*k+F(b)) for a,b in zip(al,be)]
            out.append((y,xs,ns))
    return out
def caseH(k):
    f=GH.factorint(k)
    for q in sorted(p**e for p,e in f.items()):
        m=k//q
        if q*q>=2*k: continue
        fin=GH.final(q,m)
        if fin is None: continue
        C=[]
        def I(y,parts):
            parts=[(n,x) for n,x in parts if n]
            C.append((y,[x for n,x in parts],[n for n,x in parts]))
        I(*fin); ok=True
        for c,x in fin[1]:
            if x in (3,3*k*k,k,2*k): continue
            re=GH.red_engine(k,x)
            if re is None: ok=False;break
            I(*re); I(x,[(k,k*x)])
        if not ok: continue
        for a in (1,2,3,4): I(a,[(k,a*k)])
        I(3*k,[(k,3*k*k)])
        return C
    return None
def caseH_3m(k):
    # k = 3m, 3 does not divide m: identities of proof_3m.md (code/check_3m.py), keeping multiplicities
    if k%3 or (k//3)%3==0: return None
    src=open(__file__.replace('struct_cert.py','check_3m.py')).read().split('def unsat')[0]
    ns_={}
    exec(src,ns_)
    def ident(k_,y,parts):
        parts=[(n,x) for n,x in parts if n!=0]
        return (y,[x for n,x in parts],[int(n) for n,x in parts])
    ns_['ident']=ident
    return ns_['clauses'](k//3)
def merge(y,xs,ns):
    D={}
    for x,n in zip(xs,ns): D[x]=D.get(x,0)+n
    xs=sorted(D); return (y,tuple(xs),tuple(D[x] for x in xs))
def build(k):
    H=caseH(k)
    if H is None: H=caseH_3m(k)
    if H is None: return None
    cls=[merge(*c) for c in ladder(k)+param(k)+H]
    for y,xs,ns in cls:
        assert sum(ns)==k and all(n>=1 for n in ns) and sum(F(n,x) for n,x in zip(ns,xs))==F(1,y), (y,xs,ns)
        assert all(1<=v<=3*k*k for v in (y,)+xs)
    return sorted(set(cls))
if __name__=='__main__':
    import os
    from pysat.solvers import Cadical153
    os.makedirs('../data/cores_struct',exist_ok=True)
    for k in map(int,sys.argv[1:]):
        cls=build(k)
        if cls is None: print(k,'no caseH'); continue
        vs=sorted(set(v for y,xs,ns in cls for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}
        S=Cadical153()
        for y,xs,ns in cls:
            l=[idx[y]]+[idx[x] for x in xs]; S.add_clause(l); S.add_clause([-a for a in l])
        r=S.solve()
        print(k,len(cls),'clauses',len(vs),'vars','SAT?' ,r,flush=True)
        if not r: json.dump({'k':k,'core':[[y,list(xs),list(ns)] for y,xs,ns in cls]},open(f'../data/cores_struct/k{k}.json','w'))
