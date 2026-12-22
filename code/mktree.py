# Build a DPLL refutation tree for an unsatisfiable clause set ("no clause monochromatic").
# Tree: ('L', i) leaf: clause i is fully assigned and monochromatic; ('N', v, tTrue, tFalse).
import json, sys
from pysat.solvers import Cadical153
sys.setrecursionlimit(100000)
def build(cls):
    vars_=sorted(set(v for y,xs,ns in cls for v in [y]+list(xs)))
    idx={v:i+1 for i,v in enumerate(vars_)}
    S=Cadical153()
    lits=[[y]+list(xs) for y,xs,ns in cls]
    for l in lits:
        S.add_clause([idx[v] for v in l]); S.add_clause([-idx[v] for v in l])
    def rec(asg):
        # leaf?
        for i,l in enumerate(lits):
            vals=[asg.get(v) for v in l]
            if None not in vals and len(set(vals))==1: return ('L',i)
        # unit
        for i,l in enumerate(lits):
            un=[v for v in l if v not in asg]
            if len(un)==1:
                vals=set(asg[v] for v in l if v in asg)
                if len(vals)==1:
                    v=un[0]; c=vals.pop()
                    a2=dict(asg); a2[v]=not c
                    sub=rec(a2)
                    return ('N',v,('L',i),sub) if c else ('N',v,sub,('L',i))
        # decide: look-ahead on candidate variables
        def prop(a):
            a=dict(a)
            while True:
                ch=False
                for i,l in enumerate(lits):
                    vals=[a.get(v) for v in l]
                    if None not in vals:
                        if len(set(vals))==1: return None
                        continue
                    un=[v for v,x in zip(l,vals) if x is None]
                    if len(un)==1:
                        known=set(x for x in vals if x is not None)
                        if len(known)==1:
                            a[un[0]]=not known.pop(); ch=True
                if not ch: return a
        cands=[v for v in vars_ if v not in asg]
        best=None; bs=-1
        for v in cands:
            sc=1
            for b in (True,False):
                r=prop({**asg, v:b})
                sc*= (10**6 if r is None else (len(r)-len(asg)))
            if sc>bs: bs=sc; best=v
        v=best
        assert not S.solve(assumptions=[idx[u] if b else -idx[u] for u,b in asg.items()]), 'branch satisfiable?'
        t=rec({**asg, v:True}); f=rec({**asg, v:False})
        return ('N',v,t,f)
    return rec({})
def size(t): return 1 if t[0]=='L' else 1+size(t[2])+size(t[3])
if __name__=='__main__':
    d=json.load(open(sys.argv[1])); cls=[(y,tuple(xs),tuple(ns)) for y,xs,ns in d['core']]
    t=build(cls); print(d['k'],len(cls),'tree size',size(t))
