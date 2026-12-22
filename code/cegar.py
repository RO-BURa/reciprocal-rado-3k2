# Lazy clause generation: add only identities that are monochromatic under the current model.
import sys, json, subprocess, os, time
from fractions import Fraction as F
from pysat.solvers import Cadical153
GEN=os.environ.get('RR_GEN','/tmp/rr/gen')
def run(k, S, limit=5000, fix1=True, verbose=True):
    S=sorted(set(S)); idx={v:i+1 for i,v in enumerate(S)}; n=len(S)
    act=[]; seen=set()
    sol=Cadical153()
    it=0
    while True:
        it+=1
        r=sol.solve(assumptions=[idx[1]] if fix1 else [])
        if not r: break
        m=sol.get_model() or []; col=[1 if (i<len(m) and m[i]>0) else 0 for i in range(n)]
        inp=f"{k} {n}\n"+" ".join(map(str,S))+f"\n{limit}\n"+" ".join(map(str,col))+"\n"
        out=subprocess.run([GEN],input=inp,capture_output=True,text=True).stdout.split('\n')
        new=0
        for line in out:
            if not line or line in seen: continue
            seen.add(line); a=list(map(int,line.split())); d=a[1]
            vs=[a[0]]+a[2::2][:d]; act.append((a[0],a[2::2][:d],a[3::2][:d]))
            l=[idx[v] for v in vs]; sol.add_clause(l); sol.add_clause([-x for x in l]); new+=1
        if verbose: print(' iter',it,'added',new,'total',len(act),flush=True)
        if new==0: return None  # genuine colouring of S
    # core extraction on active set
    s2=Cadical153(); sel=[]
    for i,(y,xs,ns) in enumerate(act):
        a=n+1+i; sel.append(a); l=[idx[y]]+[idx[x] for x in xs]
        s2.add_clause(l+[-a]); s2.add_clause([-x for x in l]+[-a])
    assert not s2.solve(assumptions=sel+([idx[1]] if fix1 else []))
    core=set(s2.get_core()); cs=[act[i] for i,a in enumerate(sel) if a in core]
    for y,xs,ns in cs: assert sum(ns)==k and sum(F(q,x) for q,x in zip(ns,xs))==F(1,y)
    return [[y,list(xs),list(ns)] for y,xs,ns in cs], len(act)
if __name__=='__main__':
    from sweep_odd import S_sm
    k=int(sys.argv[1]); B=int(sys.argv[2])
    t=time.time(); res=run(k,S_sm(k,B))
    if res:
        json.dump({'k':k,'B':B,'core':res[0],'method':'lazy'},open(f'../data/cores/k{k}.json','w'))
        print(k,'UNSAT core',len(res[0]),'active',res[1],round(time.time()-t,1))
    else: print(k,'SAT',round(time.time()-t,1))
