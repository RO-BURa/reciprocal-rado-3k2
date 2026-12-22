# Parametric certificate search: for odd k in a residue class k ≡ r (mod M), find identities whose
# numbers are fixed expressions in k and whose multiplicities are linear in k, such that case H
# (1,2 one colour; 3,4 the other) leaves no colour for w(k).  Then f2(k) <= w(k) for all large k in the class.
import sys, os, json, subprocess, itertools
from fractions import Fraction as F
from pysat.solvers import Cadical195
GEN='/tmp/pp/gen'; GEN4='/tmp/pp/gen4'
def W(fam,k):
    if fam=='a': return 3*k*k+(k-1)//2       # k ≡ 1 (mod 6)
    if fam=='b': return 3*k*k+k-2            # k ≡ 5 (mod 6)
    if fam=='c': return 3*k*k+k              # w = k(3k+1)
    if fam=='d': return 3*k*k+3*k            # w = 3k(k+1)
    raise ValueError
def labels(k,fam,C=6,D=3):
    w=W(fam,k); lab={}
    def add(v,l):
        if 1<=v<=w and v not in lab: lab[v]=l
    add(w,'w'); add(3*k*k,'3k^2')
    for c in range(1,13): add(c,f'{c}')
    for c in range(1,13): add(c*k,f'{c}k')
    for a in (1,2,3):
        for b in range(-D,D+1):
            for c in range(1,C+1):
                add(c*(a*k+b),f'{c}({a}k{b:+d})')
                if (a*k+b)%2==0: add(c*(a*k+b)//2,f'{c}({a}k{b:+d})/2')
            for c in (1,2,3):
                add(c*k*(a*k+b),f'{c}k({a}k{b:+d})')
    return lab
def ids(k,lab):
    S=sorted(lab); out=[]
    inp=f"{k} {len(S)}\n"+" ".join(map(str,S))+"\n"
    for line in subprocess.run([GEN],input=inp,capture_output=True,text=True).stdout.split('\n'):
        if not line: continue
        a=list(map(int,line.split())); d=a[1]; out.append((a[0],tuple(a[2::2][:d]),tuple(a[3::2][:d])))
    # four distinct values with the 4th one fixed to w or 3k^2 (any multiplicity)
    w=max(S); pairs=[(X,q) for X in (w,3*k*k) for q in range(1,k-2)]
    inp=f"{k} {len(S)}\n"+" ".join(map(str,S))+f"\n{len(pairs)}\n"+" ".join(f"{X} {q}" for X,q in pairs)+"\n-1\n"+" ".join('0' for _ in S)+"\n"+" ".join('0' for _ in pairs)+"\n"
    for line in subprocess.run([GEN4],input=inp,capture_output=True,text=True).stdout.split('\n'):
        if not line: continue
        a=list(map(int,line.split())); xs=tuple(a[2::2][:4]); ns=tuple(a[3::2][:4])
        if a[0] in xs: continue
        out.append((a[0],xs,ns))
    D={}
    for y,xs,ns in out:
        if y not in lab or any(x not in lab for x in xs): continue
        key=(lab[y],)+tuple(lab[x] for x in xs)
        D.setdefault(key,set()).add(ns)
    return D
def param(k1,M,fam,**kw):
    ks=[k1,k1+M,k1+2*M]; Ds=[ids(k,labels(k,fam,**kw)) for k in ks]
    pc=[]
    for key,sols in Ds[0].items():
        if key not in Ds[1] or key not in Ds[2]: continue
        for n1 in sols:
            for n2 in Ds[1][key]:
                al=[F(b-a,M) for a,b in zip(n1,n2)]; be=[a-x*k1 for a,x in zip(n1,al)]
                n3=tuple(x*ks[2]+b for x,b in zip(al,be))
                if n3 in Ds[2][key] and all(x>0 or (x==0 and b>=1) for x,b in zip(al,be)):
                    pc.append((key,[str(x) for x in al],[str(x) for x in be]))
    return pc
def solveH(pc):
    vars_=sorted(set(l for key,_,_ in pc for l in key)); idx={l:i+1 for i,l in enumerate(vars_)}
    for v in ('1','2','3','4','w'):
        if v not in idx: return 'missing '+v, None
    s=Cadical195(); sel=[]
    for i,(key,_,_) in enumerate(pc):
        a=len(vars_)+1+i; sel.append(a); l=sorted(set(idx[x] for x in key))
        s.add_clause(l+[-a]); s.add_clause([-x for x in l]+[-a])
    A=[idx['1'],idx['2'],-idx['3'],-idx['4']]
    if s.solve(assumptions=sel+A):
        m=s.get_model(); return 'SAT', {l:m[idx[l]-1]>0 for l in vars_}
    core=set(s.get_core()); cs=[i for i,a in enumerate(sel) if a in core]
    # deletion minimisation
    i=0
    while i<len(cs):
        t=cs[:i]+cs[i+1:]
        if not s.solve(assumptions=[sel[j] for j in t]+A):
            c2=set(s.get_core()); cs=[j for j in t if sel[j] in c2]
        else: i+=1
    return 'UNSAT', [pc[i] for i in cs]
if __name__=='__main__':
    k1,M,fam=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
    import time; t=time.time()
    pc=param(k1,M,fam); print('param identities',len(pc),round(time.time()-t),'s',flush=True)
    st,res=solveH(pc); print(st)
    if st=='UNSAT':
        json.dump({'k1':k1,'M':M,'fam':fam,'core':res},open(f'/mnt/project-files/reciprocal-rado-primepower/data/pfam_{fam}_{k1}_{M}.json','w'),indent=0)
        for key,al,be in res: print('  1/[%s] = '%key[0]+' + '.join(f'({a}k+{b})/[{x}]' for x,a,b in zip(key[1:],al,be)))
