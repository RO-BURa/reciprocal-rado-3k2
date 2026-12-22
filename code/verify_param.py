# Symbolic check of parametric cores: identity in k, count = k, positivity/range threshold, and propositional UNSAT.
import json, sys, re
import sympy as sp
from fractions import Fraction as F
from pysat.solvers import Cadical153
K=sp.Symbol('k')
def fix(l):
    s=l.replace('^','**'); s=re.sub(r'(\d)k',r'\1*k',s); s=re.sub(r'(\d)\(',r'\1*(',s); s=re.sub(r'k\(',r'k*(',s); return s
def E(l): return sp.sympify(fix(l),locals={'k':K})
def check(fn):
    d=json.load(open(fn)); M=d['M']; r=d['k1']%M
    allok=True; k0=5
    for nm,core in d['cores'].items():
        for key,al,be in core:
            y=E(key[0]); xs=[E(x) for x in key[1:]]
            ns=[sp.Rational(a)*K+sp.Rational(b) for a,b in zip(al,be)]
            ok1=sp.simplify(sum(n/x for n,x in zip(ns,xs))-1/y)==0
            ok2=sp.simplify(sum(ns)-K)==0
            # integrality on class k = r mod M: n(r+Mt) integer for all t  <=> n(r) integer and M*alpha integer
            ok3=all((n.subs(K,r)).is_integer and (sp.Rational(a)*M).is_integer for n,a in zip(ns,al))
            # threshold: smallest k in class from which n>=1, values >=1 and <= 3k^2, and values integral
            kk=r
            while True:
                vals=[v.subs(K,kk) for v in [y]+xs]; nv=[n.subs(K,kk) for n in ns]
                if all(x>=1 for x in nv) and all(v.is_integer and 1<=v<=3*kk*kk for v in vals): break
                kk+=M
            # make sure it stays valid afterwards (linear/rational: check a few more)
            for t in range(1,20):
                k2=kk+M*t; vals=[v.subs(K,k2) for v in [y]+xs]; nv=[n.subs(K,k2) for n in ns]
                assert all(x>=1 for x in nv) and all(v.is_integer and 1<=v<=3*k2*k2 for v in vals)
            k0=max(k0,kk)
            if not (ok1 and ok2 and ok3): allok=False; print('BAD',nm,key,al,be,ok1,ok2,ok3)
        # propositional unsat
        labs=sorted(set(l for key,_,_ in core for l in key)); idx={l:i+1 for i,l in enumerate(labs)}
        s=Cadical153()
        for key,_,_ in core:
            l=[idx[x] for x in key]; s.add_clause(l); s.add_clause([-a for a in l])
        FIXS={'iii':{1:1,2:0},'ii':{1:1,2:1,3:1,4:0},'i_b':{1:1,2:1,3:0,4:1}}
        assum=[idx[str(v)] if c else -idx[str(v)] for v,c in FIXS[nm].items() if str(v) in idx]
        print(fn.split('/')[-1],nm,'clauses',len(core),'UNSAT' if not s.solve(assumptions=assum) else 'SAT!')
    print('class k ≡',r,'mod',M,'all identities valid:',allok,'valid from k >=',k0)
for fn in sys.argv[1:]: check(fn)
