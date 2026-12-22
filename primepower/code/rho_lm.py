# rho(k): least t>=1 such that 1/(3k) = sum of k reciprocals from [3k,3k^2-1] ∪ [3k^2+1,3k^2+t] using 3k^2+t.
# Also checks that 3k^2+rho is blue-blocked: 1/y = c/(3k^2+rho) + (k-c) reciprocals from (y, 3k-1], y in [3,3k-1].
import sys, json; sys.path.insert(0,'.')
from math import gcd
from valsearch_lm import Val, get_spf, _find_core
from sympy import factorint
def rho(k,tmax=None):
    N=3*k*k; tmax=tmax or 2*k; spf=get_spf(N+tmax+10)
    for t in range(1,tmax):
        print("  t",t,flush=True)
        w=N+t; V=Val(list(range(3*k,N))+list(range(N+1,w+1)),spf)
        for c in range(1,k):
            a=w-3*k*c; q=3*k*w
            if a<=0: break
            g=gcd(a,q); a//=g; q//=g
            if c==k: continue
            r=_find_core(V,3*k-1,a,q,k-c,frozenset(V.pf(3*k)+V.pf(w)),10**9,cap=w)
            if r: return t,[w]*c+r
    return None,None
def blue_block(k,w):
    spf=get_spf(w+10); V=Val(list(range(3,3*k))+[w],spf)
    for y in range(3,3*k):
        r=V.find(y,k)
        if r and w in r: return (y,r)
if __name__=='__main__':
    lo,hi=int(sys.argv[1]),int(sys.argv[2]); fn=sys.argv[3]
    for k in range(lo,hi,2):
        f=factorint(k)
        if len(f)!=1: continue
        t,r=rho(k); b=blue_block(k,3*k*k+t) if t else None
        rec={'k':k,'rho':t,'red':sorted(r) if r else None,'blue':b}
        with open(fn,'a') as fh: fh.write(json.dumps(rec)+'\n')
        print(k,'rho',t,'blue_blocked',b is not None,flush=True)
