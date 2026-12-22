# Minimal core under case H of the restricted-CEGAR identities, printed with numbers relative to k.
import sys, json
from collections import Counter
from pysat.solvers import Cadical195
DATA='/mnt/project-files/reciprocal-rado-primepower/data'
def coreH(sols):
    top=max(max(xs+[y]) for y,xs in sols); s=Cadical195(); sel=[]
    for i,(y,xs) in enumerate(sols):
        a=top+1+i; sel.append(a); c=sorted(set([y]+xs)); s.add_clause(c+[-a]); s.add_clause([-v for v in c]+[-a])
    A=[1,2,-3,-4]
    assert not s.solve(assumptions=sel+A)
    cs=set(s.get_core()); idx=[i for i,a in enumerate(sel) if a in cs]
    i=0
    while i<len(idx):
        t=idx[:i]+idx[i+1:]
        if not s.solve(assumptions=[sel[j] for j in t]+A):
            c2=set(s.get_core()); idx=[j for j in t if sel[j] in c2]
        else: i+=1
    return [sols[i] for i in idx]
def name(v,k):
    N=3*k*k
    if v>=N-3*k*k//4 and abs(v-N)<=4*k: return f"N{v-N:+d}"
    if v%k==0 and v>=k: return f"{v//k}k"
    return str(v)
if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        d=json.load(open(f'{DATA}/scegar_k{k}.json')); c=coreH([(y,list(xs)) for y,xs in d['solutions']])
        print(f'k={k} N={d["N"]} rho={d["rho"]} core {len(c)}')
        for y,xs in sorted(c,key=lambda t:(t[0],t[1])):
            cnt=Counter(xs); print('  ',name(y,k),'=',' + '.join(f"{n}/{name(x,k)}" for x,n in sorted(cnt.items())))
