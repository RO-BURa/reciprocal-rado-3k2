# Parametric clauses: keep label-tuples whose multiplicities are linear in k across k1, k1+M, k1+2M.
import sys, json
from fractions import Fraction as F
from rs import *
from param import S_param
from pysat.solvers import Cadical153
def labeled(k):
    lab=S_param(k); cls=gen(sorted(lab),k,check=False)
    D={}
    for y,xs,ns in cls:
        key=(lab[y],)+tuple(lab[x] for x in xs)
        D.setdefault(key,[]).append(ns)
    return lab,D
def param_clauses(k1,M):
    ks=[k1,k1+M,k1+2*M]; Ls=[labeled(k) for k in ks]
    out=[]
    for key,sols in Ls[0][1].items():
        if key not in Ls[1][1] or key not in Ls[2][1]: continue
        for n1 in sols:
            for n2 in Ls[1][1][key]:
                al=[F(b-a,M) for a,b in zip(n1,n2)]; be=[a-x*k1 for a,x in zip(n1,al)]
                n3=tuple(int(x*ks[2]+b) for x,b in zip(al,be))
                if n3 in [tuple(s) for s in Ls[2][1][key]] and all(x>0 or (x==0 and b>=1) for x,b in zip(al,be)):
                    out.append((key,al,be))
    return out,Ls[0][0]
FIX={'iii':{1:1,2:0},'ii':{1:1,2:1,3:1,4:0},'i_b':{1:1,2:1,3:0,4:1}}
if __name__=='__main__':
    k1=int(sys.argv[1]); M=int(sys.argv[2])
    pc,lab=param_clauses(k1,M)
    inv={v:k for k,v in lab.items()}
    print('param clauses',len(pc),flush=True)
    vars_=sorted(set(l for key,_,_ in pc for l in key)); idx={l:i+1 for i,l in enumerate(vars_)}
    S=Cadical153(); sel=[]
    for i,(key,al,be) in enumerate(pc):
        a=len(vars_)+1+i; sel.append(a); l=[idx[x] for x in key]
        S.add_clause(l+[-a]); S.add_clause([-x for x in l]+[-a])
    res={}
    for nm,fx in FIX.items():
        if not all(str(v) in idx for v in fx): print(nm,'missing var'); continue
        assum=sel+[idx[str(v)] if c else -idx[str(v)] for v,c in fx.items()]
        r=S.solve(assumptions=assum)
        if r: print(nm,'SAT'); continue
        core=set(S.get_core()); cs=[i for i,a in enumerate(sel) if a in core]
        print(nm,'UNSAT core',len(cs))
        res[nm]=[(pc[i][0],[str(x) for x in pc[i][1]],[str(x) for x in pc[i][2]]) for i in cs]
    json.dump({'k1':k1,'M':M,'cores':res},open(f'../data/paramcore_{k1}_{M}.json','w'),indent=0)
