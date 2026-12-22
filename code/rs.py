import subprocess, os
from fractions import Fraction as F
from pysat.solvers import Cadical153
HERE=os.path.dirname(os.path.abspath(__file__))
def gen(S,k,check=True):
    S=sorted(set(S)); inp=f"{k} {len(S)}\n"+" ".join(map(str,S))+"\n"
    out=subprocess.run([os.environ.get('RR_GEN','/tmp/rr/gen')],input=inp,capture_output=True,text=True).stdout
    cls=[]
    for line in out.split('\n'):
        if not line: continue
        a=list(map(int,line.split())); y=a[0]; d=a[1]; xs=a[2::2][:d]; ns=a[3::2][:d]
        if check:
            assert sum(ns)==k and sum(F(n,x) for n,x in zip(ns,xs))==F(1,y), line
        cls.append((y,tuple(xs),tuple(ns)))
    return cls
class Inst:
    def __init__(s,S,k,extra=()):
        s.S=sorted(set(S)); s.k=k; s.idx={v:i+1 for i,v in enumerate(s.S)}
        s.cls=gen(s.S,k)+list(extra)
    def solve(s,fixed=None,core=False,minimize=False):
        sol=Cadical153(); n=len(s.S); sel=[]
        for i,(y,xs,ns) in enumerate(s.cls):
            vs=[s.idx[y]]+[s.idx[x] for x in xs]; a=n+1+i; sel.append(a)
            sol.add_clause(vs+[-a]); sol.add_clause([-v for v in vs]+[-a])
        fx=[]
        for v,c in (fixed or {}).items(): fx.append(s.idx[v] if c else -s.idx[v])
        r=sol.solve(assumptions=sel+fx)
        res={'sat':r,'ncl':len(s.cls)}
        if r:
            m=sol.get_model(); res['model']={v:m[s.idx[v]-1]>0 for v in s.S}
        elif core:
            c=set(sol.get_core()); cs=[i for i,a in enumerate(sel) if a in c]; fs=[l for l in fx if l in c]
            if minimize:  # deletion-based minimization
                i=0
                while i<len(cs):
                    trial=cs[:i]+cs[i+1:]
                    if not sol.solve(assumptions=[sel[j] for j in trial]+fs):
                        c2=set(sol.get_core()); cs=[j for j in trial if sel[j] in c2]; fs=[l for l in fs if l in c2]
                    else: i+=1
            res['core']=[s.cls[i] for i in cs]; res['corefix']=fs
        return res
def S_of(k, codd=15, ds=(1,2,3,4), N=None):
    N=N or 3*k*k; S=set()
    for c in range(1,codd+1,2):
        v=c
        while v<=N: S.add(v); v*=2
        for d in ds:
            v=c*(k-d)
            while v>0 and v<=N: S.add(v); v*=2
    return S
