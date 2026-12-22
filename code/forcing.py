# Case H (1,2 R; 3,4 B), prime k: for each n, is there one identity that forces n blue
# given [3,n-1] blue, 1,2,3k red, colour(k c) = not colour(c)?
import sys, pickle, os
from rs import *
from explore_odd import S_odd
k=int(sys.argv[1]); N=3*k*k
fn=f'/tmp/rr/cls{k}.pkl'
if os.path.exists(fn): cls=pickle.load(open(fn,'rb'))
else: cls=gen(sorted(S_odd(k)),k,check=False); pickle.dump(cls,open(fn,'wb'))
print('clauses',len(cls),flush=True)
def colour(v,n):  # known colour assuming n red; None if unknown
    if v<=3*k:
        if v in (1,2,n): return 'R'
        if v==3*k: return 'R'
        if 3<=v<n: return 'B'
        if v in (k,2*k) and v<n: return 'B'
        return None
    c=v//k; cc=colour(c,n)
    return None if cc is None else ('B' if cc=='R' else 'R')
witness={}
for n in range(5,3*k):
    if n%k==0: continue
    best=None
    for y,xs,ns in cls:
        vs=(y,)+xs
        if n not in vs and k*n not in vs: continue
        cols=set(colour(v,n) for v in vs)
        if len(cols)==1 and None not in cols:
            if best is None or len(xs)<len(best[1]): best=(y,xs,ns)
    witness[n]=best
fails=[n for n in witness if witness[n] is None]
print('k',k,'n without single-identity witness:',fails)
def f(x): return str(x) if x<=3*k else f'{x//k}k'
for n in list(range(5,40))+[k-1,k+1,k+2,2*k-1,2*k+1]:
    w=witness.get(n)
    if w: print(n, '1/%s = '%f(w[0])+' + '.join('%d/%s'%(m,f(x)) for x,m in zip(w[1],w[2])))
