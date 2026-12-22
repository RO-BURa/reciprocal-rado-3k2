# Lean certificates "Forces k N" for small odd k (direct use of RecipRado.forces_of_cert).
#  - k in {3,5,7}: N = f2(k), clauses from data/cegar_k{k}.json (all solutions found at n = f2(k)).
#  - odd 9 <= k <= 47: N = 6k^2.  Clauses: reduction cores on [1,3k^2] (cases iii, ii, i_b, iv, found by
#    counterexample-guided SAT) together with the same identities multiplied by 2.
import sys, os, json, time
from math import gcd
from functools import reduce
from fractions import Fraction as F
from pysat.solvers import Cadical195
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
sys.setrecursionlimit(1000000)
from valsearch import mono_hybrid
DATA='/mnt/project-files/reciprocal-rado-primepower/data'
def lcm(a,b): return a//gcd(a,b)*b
CASES={'iii':[1,-2],'ii':[1,2,3,-4],'i_b':[1,2,-3,4],'iv':[1,2,3,4]}
def reduction_sols(k):
    # reduction cores from the restricted instance of the earlier project (smooth numbers and k times them;
    # all solutions with at most 3 distinct x values inside that set), see reciprocal-rado/code/generic_small.py
    os.environ['RR_GEN']='/tmp/pp/gen'
    sys.path.append('/mnt/project-files/reciprocal-rado/code')
    from rs import Inst
    from sweep_odd import S_sm
    I=Inst(S_sm(k,7),k); out=[]; seen=set()
    for nm,A in CASES.items():
        fx={abs(a):(a>0) for a in A}
        r=I.solve(fx,core=True)
        assert not r['sat'], (k,nm)
        for y,xs,ns in r['core']:
            key=(y,xs,ns)
            if key in seen: continue
            seen.add(key); out.append((y,sorted(x for x,n in zip(xs,ns) for _ in range(n))))
        print(f'  k={k} case {nm}: core {len(r["core"])}',flush=True)
    assert all(max(xs)<=3*k*k for y,xs in out)
    return out
def reduction_sols_cegar(k):
    n=3*k*k; s=Cadical195(); sols=[]; seen=set()
    def add(y,xs):
        c=tuple(sorted(set([y]+list(xs))))
        if c in seen: return False
        seen.add(c); sols.append((y,sorted(xs))); s.add_clause(list(c)); s.add_clause([-v for v in c]); return True
    for nm,A in CASES.items():
        it=0
        while s.solve(assumptions=A):
            it+=1
            M=s.get_model(); col={v:(1 if (v<=len(M) and M[v-1]>0) else 0) for v in range(1,n+1)}
            rs=mono_hybrid(k,col,n,verbose=False)
            assert rs, f'k={k} case {nm}: a colouring of [1,3k^2] outside case H without monochromatic solution?!'
            new=sum(add(*r) for r in rs); assert new
        print(f'  k={k} case {nm}: UNSAT after {it} iters, total {len(sols)} sols',flush=True)
    return sols
def core(sols):
    """minimal-ish unsat subset (no assumptions) via selector core + deletion pass"""
    def unsat(idx):
        s=Cadical195()
        for i in idx:
            y,xs=sols[i]; c=sorted(set([y]+xs)); s.add_clause(c); s.add_clause([-v for v in c])
        return not s.solve()
    s=Cadical195(); top=max(max(xs+[y]) for y,xs in sols); sel=[]
    for i,(y,xs) in enumerate(sols):
        a=top+1+i; sel.append(a); c=sorted(set([y]+xs)); s.add_clause(c+[-a]); s.add_clause([-v for v in c]+[-a])
    assert not s.solve(assumptions=sel)
    cs=set(s.get_core()); idx=[i for i,a in enumerate(sel) if a in cs]
    for i in list(idx):
        t=[j for j in idx if j!=i]
        if unsat(t): idx=t
    return [sols[i] for i in idx]
def tree(clauses, nat):
    S_=Cadical195()
    for l in clauses: S_.add_clause([a+1 for a in l]); S_.add_clause([-(a+1) for a in l])
    def prop(a):
        a=dict(a)
        while True:
            ch=False
            for l in clauses:
                vals=[a.get(v) for v in l]
                if None not in vals:
                    if len(set(vals))==1: return None
                    continue
                un=[v for v,x in zip(l,vals) if x is None]
                if len(un)==1:
                    kn=set(x for x in vals if x is not None)
                    if len(kn)==1: a[un[0]]=not kn.pop(); ch=True
            if not ch: return a
    def rec(asg):
        for i,l in enumerate(clauses):
            vals=[asg.get(v) for v in l]
            if None not in vals and len(set(vals))==1: return ('L',i)
        for i,l in enumerate(clauses):
            un=[v for v in l if v not in asg]
            if len(un)==1:
                vals=set(asg[v] for v in l if v in asg)
                if len(vals)==1:
                    v=un[0]; c=vals.pop(); a2=dict(asg); a2[v]=not c
                    sub=rec(a2)
                    return ('N',v,('L',i),sub) if c else ('N',v,sub,('L',i))
        best=None; bs=-1
        for v in range(nat):
            if v in asg: continue
            sc=1
            for b in (True,False):
                r=prop({**asg,v:b}); sc*=(10**6 if r is None else len(r)-len(asg))
            if sc>bs: bs=sc; best=v
        assert not S_.solve(assumptions=[(u+1) if b else -(u+1) for u,b in asg.items()])
        return ('N',best,rec({**asg,best:True}),rec({**asg,best:False}))
    return rec({})
def tlean(t):
    if t[0]=='L': return f"(.leaf {t[1]})"
    return f"(.node {t[1]} {tlean(t[2])} {tlean(t[3])})"
def lean_file(k,N,sols,name):
    # Leaf/node variables are actual numbers (the checker works on numbers directly).
    labs=sorted(set(v for y,xs in sols for v in [y]+xs)); pos={v:i for i,v in enumerate(labs)}
    clauses=[[pos[v] for v in sorted(set([y]+xs))] for y,xs in sols]
    T=tree(clauses,len(labs))
    def relabel(t):
        if t[0]=='L': return t
        return ('N',labs[t[1]],relabel(t[2]),relabel(t[3]))
    T=relabel(T)
    ids=[]
    for y,xs in sols:
        from collections import Counter
        cnt=Counter(xs); M=reduce(lcm,cnt.keys())
        assert sum(cnt.values())==k and sum(F(c,x) for x,c in cnt.items())==F(1,y) and max(cnt)<=N
        ids.append(f"⟨{y}, {M}, [{', '.join(f'({c}, {x})' for x,c in sorted(cnt.items()))}]⟩")
    return f"""import RecipRado.Basic

/-! `Forces {k} {N}` by an explicit certificate ({len(sols)} identities).
Generated by code/lean_gen/smallcert.py.  Author: AI Assistant -/

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace RecipRado.{name}

def cls : List Iden := [{', '.join(ids)}]

def tree : Tree := {tlean(T)}

theorem forces : Forces {k} {N} :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

end RecipRado.{name}
"""
if __name__=='__main__':
    out=sys.argv[1]; ks=list(map(int,sys.argv[2:]))
    for k in ks:
        t=time.time()
        if k<=7:
            d=json.load(open(f'{DATA}/cegar_k{k}.json')); N=d['f2']; sols=[(y,list(xs)) for y,xs in d['solutions']]
        else:
            N=6*k*k; red=reduction_sols(k)
            sols=red+[(2*y,[2*x for x in xs]) for y,xs in red]
        c=core(sols)
        txt=lean_file(k,N,c,f'S{k}')
        open(f'{out}/S{k}.lean','w').write(txt)
        json.dump({'k':k,'N':N,'identities':c},open(f'{DATA}/smallcert_k{k}.json','w'))
        print(f'k={k} N={N}: {len(sols)} -> {len(c)} identities, {time.time()-t:.0f}s',flush=True)
