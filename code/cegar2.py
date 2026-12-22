# Lazy clause generation with 3-distinct identities (gen) plus 4-term identities containing 3k^2 (gen4).
import sys, json, subprocess, os, time
from fractions import Fraction as F
from pysat.solvers import Cadical153
from sympy import factorint, divisors
GEN='/tmp/rr/gen'; GEN4='/tmp/rr/gen4'
def n4_options(k):
    f=factorint(k); qs=[p**e for p,e in f.items()]; opts=set()
    for q in qs:
        m=k//q
        for t in range(1,q): opts.add(m*t)
    return sorted(o for o in opts if o<=k-3)
def run(k, S, limit=5000, verbose=True, extraX=None):
    S=sorted(set(S)|{3*k*k}); idx={v:i+1 for i,v in enumerate(S)}; n=len(S)
    pairs=[(X,q) for X in (extraX or [3*k*k]) for q in n4_options(k)]
    Sm=[v for v in S if v<3*k*k]   # x1..x3, y range for gen4 (exclude 3k^2 itself)
    act=[]; seen=set(); sol=Cadical153(); it=0
    while True:
        it+=1
        if not sol.solve(assumptions=[idx[1]]): break
        m=sol.get_model() or []; col=[1 if (i<len(m) and m[i]>0) else 0 for i in range(n)]
        inp=f"{k} {n}\n"+" ".join(map(str,S))+f"\n{limit}\n"+" ".join(map(str,col))+"\n"
        out=subprocess.run([GEN],input=inp,capture_output=True,text=True).stdout.split('\n')
        if len([l for l in out if l])==0:
            colm=[col[idx[v]-1] for v in Sm]
            inp4=f"{k} {len(Sm)}\n"+" ".join(map(str,Sm))+f"\n{len(pairs)}\n"+" ".join(f"{X} {q}" for X,q in pairs)+f"\n{limit}\n"+" ".join(map(str,colm))+"\n"+" ".join(str(col[idx[X]-1]) for X,q in pairs)+"\n"
            out=subprocess.run([GEN4],input=inp4,capture_output=True,text=True).stdout.split('\n')
        new=0
        for line in out:
            if not line or line in seen: continue
            seen.add(line); a=list(map(int,line.split())); d=a[1]
            xs=a[2::2][:d]; ns=a[3::2][:d]; vs=[a[0]]+xs
            act.append((a[0],xs,ns)); l=[idx[v] for v in vs]; sol.add_clause(l); sol.add_clause([-x for x in l]); new+=1
        if verbose: print(' iter',it,'added',new,'total',len(act),flush=True)
        if new==0: return None
    s2=Cadical153(); sel=[]
    for i,(y,xs,ns) in enumerate(act):
        a=n+1+i; sel.append(a); l=[idx[y]]+[idx[x] for x in xs]
        s2.add_clause(l+[-a]); s2.add_clause([-x for x in l]+[-a])
    assert not s2.solve(assumptions=sel+[idx[1]])
    core=set(s2.get_core()); cs=[act[i] for i,a in enumerate(sel) if a in core]
    for y,xs,ns in cs: assert sum(ns)==k and sum(F(q,x) for q,x in zip(ns,xs))==F(1,y)
    return [[y,list(xs),list(ns)] for y,xs,ns in cs], len(act)
if __name__=='__main__':
    from sweep_odd import S_sm
    from batch_cegar import minimize
    k=int(sys.argv[1]); B=int(sys.argv[2])
    t=time.time(); res=run(k,S_sm(k,B),verbose=False)
    if res:
        core=minimize(res[0])
        json.dump({'k':k,'B':B,'core':core,'method':'lazy4+min'},open(f'../data/cores/k{k}.json','w'))
        print(k,'UNSAT core',len(res[0]),'->',len(core),round(time.time()-t,1))
    else: print(k,'SAT',round(time.time()-t,1))
