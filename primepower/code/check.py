# Complete search for a monochromatic solution of 1/y = 1/x_1+...+1/x_k (y < x_i, repetition allowed)
# inside one colour class C. Two complete strategies, raced with growing node budgets:
#  - descending x with prefix-lcm denominator test (remaining sum p/q needs q | lcm(C ∩ (y, x]))
#  - ascending x with suffix-lcm test (q | lcm(C ∩ [x, max]))
import sys, bisect
from math import gcd
sys.setrecursionlimit(10000)
def lcm(a,b): return a//gcd(a,b)*b
class Budget(Exception): pass
MAXB=10**12
class Checker:
    def __init__(self,k,C):
        self.k=k; self.C=sorted(C); self.Cset=set(C); C=self.C
        self.P=[]; L=1
        for v in C: L=lcm(L,v); self.P.append(L)
        self.Q=[0]*len(C); L=1
        for i in range(len(C)-1,-1,-1): L=lcm(L,C[i]); self.Q[i]=L
    def desc(self,y,budget):
        k=self.k; C=self.C; lo_idx=bisect.bisect_right(C,y)
        if lo_idx>=len(C): return None
        xmin=C[lo_idx]; cnt=[0]; memo=set()
        def rec(p,q,j,hi_idx,acc):
            cnt[0]+=1
            if cnt[0]>budget: raise Budget
            if hi_idx<lo_idx or self.P[hi_idx]%q: return None
            key=(p,q,j,hi_idx)
            if key in memo: return None
            r=rec2(p,q,j,hi_idx,acc)
            if r is None: memo.add(key)
            return r
        def rec2(p,q,j,hi_idx,acc):
            if p*C[hi_idx] < j*q or p*xmin > j*q: return None
            if j==1:
                return acc+[q] if (p==1 and q in self.Cset and q<=C[hi_idx]) else None
            lo=-(-j*q//p); num=p*xmin-(j-1)*q
            hi=(q*xmin)//num if num>0 else C[hi_idx]
            i=min(hi_idx, bisect.bisect_right(C,hi)-1)
            while i>=lo_idx and C[i]>=lo:
                x=C[i]; a=p*x-q; b=q*x; g=gcd(a,b)
                if a>0:
                    r=rec(a//g,b//g,j-1,i,acc+[x])
                    if r: return r
                i-=1
            return None
        return rec(1,y,k,len(C)-1,[])
    def asc(self,y,budget):
        k=self.k; C=self.C; lo_idx=bisect.bisect_right(C,y)
        if lo_idx>=len(C): return None
        xmax=C[-1]; cnt=[0]; memo=set()
        def rec(p,q,j,i0,acc):
            cnt[0]+=1
            if cnt[0]>budget: raise Budget
            if i0>=len(C) or self.Q[i0]%q: return None
            key=(p,q,j,i0)
            if key in memo: return None
            r=rec2(p,q,j,i0,acc)
            if r is None: memo.add(key)
            return r
        def rec2(p,q,j,i0,acc):
            # remaining j terms >= C[i0]: r <= j/C[i0], r >= j/xmax
            if p*C[i0] > j*q or p*xmax < j*q: return None
            if j==1:
                return acc+[q] if (p==1 and q in self.Cset and q>=C[i0]) else None
            # x >= 1/(r - (j-1)/xmax) ; x <= j/r
            num=p*xmax-(j-1)*q
            lo=-(-(q*xmax)//num) if num>0 else C[i0]
            hi=j*q//p
            i=max(i0, bisect.bisect_left(C,lo))
            while i<len(C) and C[i]<=hi:
                x=C[i]; a=p*x-q; b=q*x; g=gcd(a,b)
                if a>0:
                    r=rec(a//g,b//g,j-1,i,acc+[x])
                    if r: return r
                i+=1
            return None
        return rec(1,y,k,lo_idx,[])
    def find(self,y):
        B=2000
        while True:
            for f in (self.desc,self.asc):
                try: return ('done',f(y,B))
                except Budget: pass
            B*=4
def mono_multi(k,col,n,cap=60,b0=300):
    """Return a list of monochromatic solutions (y, xs). Empty list means none exists (complete)."""
    import time as _t
    chs={}
    for c in (0,1):
        Cs=[v for v in range(1,n+1) if col[v]==c]
        if Cs: chs[c]=(Checker(k,Cs),Cs)
    pending=[(c,y) for c in chs for y in chs[c][1]]
    out=[]; B=b0
    while pending:
        nxt=[]
        for c,y in pending:
            ch=chs[c][0]; r=None; done=False
            for f in (ch.desc,ch.asc):
                try: r=f(y,B); done=True; break
                except Budget: pass
            if r: out.append((y,r))
            elif not done: nxt.append((c,y))
            if len(out)>=cap: return out
        if out: return out
        pending=nxt; B*=4
        if B>=MAXB:
            raise Budget(pending)
        if B>=300*4**6: print('  escalate budget',B,'pending',len(pending),file=sys.stderr,flush=True)
    return out
def mono(k,col,n):
    r=mono_multi(k,col,n,cap=1)
    return r[0] if r else None
