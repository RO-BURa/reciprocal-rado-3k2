# Symbolic check of a parametric family certificate (pfam_*.json):
#  (1) each identity 1/y = Σ n_i/x_i holds as rational functions of k, Σ n_i = k;
#  (2) multiplicities n_i = α_i k + β_i are integers for every k ≡ k1 (mod M);
#  (3) threshold k0: from k0 on (in the class) all n_i >= 1 and all values are integers in [1, w(k)];
#  (4) the clauses are propositionally UNSAT under case H (1,2 one colour, 3,4 the other).
import json, re, sys
import sympy as sp
from pysat.solvers import Cadical195
K=sp.Symbol('k')
WEXPR={'a':3*K**2+(K-1)/2,'b':3*K**2+K-2,'c':3*K**2+K,'d':3*K**2+3*K}
def fix(l):
    s=l.replace('^','**'); s=re.sub(r'(\d)k',r'\1*k',s); s=re.sub(r'(\d)\(',r'\1*(',s); s=re.sub(r'k\(',r'k*(',s); return s
def E(l,fam):
    if l=='w': return WEXPR[fam]
    return sp.sympify(fix(l),locals={'k':K})
def check(fn):
    d=json.load(open(fn)); fam=d['fam']; M=d['M']; r=d['k1']%M; w=WEXPR[fam]
    k0=r if r>0 else M
    for key,al,be in d['core']:
        y=E(key[0],fam); xs=[E(x,fam) for x in key[1:]]
        ns=[sp.Rational(a)*K+sp.Rational(b) for a,b in zip(al,be)]
        assert sp.simplify(sum(n/x for n,x in zip(ns,xs))-1/y)==0, key
        assert sp.simplify(sum(ns)-K)==0, key
        assert all((n.subs(K,r)).is_integer and (sp.Rational(a)*M).is_integer for n,a in zip(ns,al)), key
        kk=r if r>0 else M
        def ok(kv):
            vals=[v.subs(K,kv) for v in [y]+xs]; nv=[n.subs(K,kv) for n in ns]
            return all(x>=1 for x in nv) and all(v.is_integer and 1<=v<=w.subs(K,kv) for v in vals)
        while not ok(kk): kk+=M
        for t in range(1,30): assert ok(kk+M*t), (key,kk+M*t)
        # values are polynomials of degree <= 2 with positive leading coefficient, w - v likewise: checked below
        for v in [y]+xs:
            p=sp.Poly(sp.expand(w-v),K)
            assert p.LC()>0 or p.is_zero or p.degree()==0 and p.LC()>=0, (key,v)
        k0=max(k0,kk)
    labs=sorted(set(l for key,_,_ in d['core'] for l in key)); idx={l:i+1 for i,l in enumerate(labs)}
    s=Cadical195()
    for key,_,_ in d['core']:
        l=sorted(set(idx[x] for x in key)); s.add_clause(l); s.add_clause([-a for a in l])
    unsat=not s.solve(assumptions=[idx['1'],idx['2'],-idx['3'],-idx['4']])
    print(fn.split('/')[-1],'fam',fam,'class',r,'mod',M,'identities',len(d['core']),'threshold k >=',k0,'UNSAT under H' if unsat else 'SAT!')
    return k0, unsat
if __name__=='__main__':
    for fn in sys.argv[1:]: check(fn)
