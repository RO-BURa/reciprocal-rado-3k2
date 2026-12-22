# Complete search for 1/y = 1/x_1+...+1/x_k (y < x_i, x_i in C, repetition allowed), unordered and
# driven by prime powers of the remaining denominator.
# Fact: if the remaining sum is a/q (lowest terms) and p^e || q with e >= 1, then some remaining term x
# has p^e | x (otherwise every remaining term, hence their sum, has p-adic valuation of denominator < e).
# So it suffices to branch over terms divisible by p^e for one such p^e (the one with fewest candidates).
# Bounds on one term x of j terms summing to r with all terms in [xmin, xmax]:
#   1/x < r (if j > 1), r - 1/x <= (j-1)/xmin, r - 1/x >= (j-1)/xmax.
# Memo: failed states (a, q, j) for this y (the allowed set depends only on y).
import bisect, sys
from math import gcd
sys.setrecursionlimit(100000)
class Val:
    def __init__(self,C,spf):
        self.C=sorted(C); self.S=set(C); self.mult={}; self.spf=spf
    def pf(self,v):
        out=[]
        while v>1:
            p=self.spf[v]; out.append(p)
            while v%p==0: v//=p
        return out
    def multiples(self,pe):
        M=self.mult.get(pe)
        if M is None: M=self.mult[pe]=[c for c in self.C if c%pe==0]
        return M
    def find(self,y,k,budget=10**12):
        C=self.C; lo=bisect.bisect_right(C,y)
        if lo>=len(C): return None
        xmin=C[lo]; xmax=C[-1]; memo=set(); cnt=[0]; S=self.S
        def rec(a,q,j,cand):
            cnt[0]+=1
            if cnt[0]>budget: raise TimeoutError
            if a*xmin>j*q or a*xmax<j*q: return None
            if j==1: return [q] if (a==1 and q>y and q in S) else None
            key=(a,q,j)
            if key in memo: return None
            xl=max(q//a+1, xmin)
            d=a*xmax-(j-1)*q
            if d>0: xl=max(xl,-(-(q*xmax)//d))
            d2=a*xmin-(j-1)*q
            xu=min((q*xmin)//d2,xmax) if d2>0 else xmax
            if q==1:
                cands=C[bisect.bisect_left(C,xl):bisect.bisect_right(C,xu)]
            else:
                cands=None
                for p in cand:
                    if q%p: continue
                    pe=p; t=q//p
                    while t%p==0: t//=p; pe*=p
                    M=self.multiples(pe)
                    sub=M[bisect.bisect_left(M,xl):bisect.bisect_right(M,xu)]
                    if cands is None or len(sub)<len(cands): cands=sub
                    if not sub: break
                assert cands is not None
            for x in cands:
                na=a*x-q; nq=q*x; g=gcd(na,nq)
                nc=cand
                for p in self.pf(x):
                    if p not in nc: nc=nc|{p}
                r=rec(na//g,nq//g,j-1,nc)
                if r: return [x]+r
            if len(memo)>2000000: memo.clear()
            memo.add(key); return None
        return rec(1,y,k,frozenset(self.pf(y)))
    def find_from(self,y,a0,q0,j0,extra_primes,budget=10**12):
        """Like find, but the remaining sum a0/q0 with j0 terms is given (y fixes the allowed set C ∩ (y,∞))."""
        self._a0=(a0,q0,j0,extra_primes)
        C=self.C; lo=bisect.bisect_right(C,y)
        if lo>=len(C): return None
        saved=self.find
        # reuse find's machinery by a small wrapper: emulate rec start
        res=[None]
        def run():
            return _find_core(self,y,a0,q0,j0,frozenset(extra_primes),budget)
        return run()
def _find_core(self,y,a0,q0,j0,cand0,budget,cap=None):
    C=self.C; lo=bisect.bisect_right(C,y)
    xmin=C[lo]; xmax=C[-1] if cap is None else C[bisect.bisect_right(C,cap)-1]; memo=set(); cnt=[0]; S=self.S
    def rec(a,q,j,cand):
        cnt[0]+=1
        if cnt[0]>budget: raise TimeoutError
        if a*xmin>j*q or a*xmax<j*q: return None
        if j==1: return [q] if (a==1 and q>y and q<=xmax and q in S) else None
        key=(a,q,j)
        if key in memo: return None
        xl=max(q//a+1, xmin)
        d=a*xmax-(j-1)*q
        if d>0: xl=max(xl,-(-(q*xmax)//d))
        d2=a*xmin-(j-1)*q
        xu=min((q*xmin)//d2,xmax) if d2>0 else xmax
        if q==1: cands=C[bisect.bisect_left(C,xl):bisect.bisect_right(C,xu)]
        else:
            cands=None
            for p in cand:
                if q%p: continue
                pe=p; t=q//p
                while t%p==0: t//=p; pe*=p
                M=self.multiples(pe)
                sub=M[bisect.bisect_left(M,xl):bisect.bisect_right(M,xu)]
                if cands is None or len(sub)<len(cands): cands=sub
                if not sub: break
        for x in cands:
            na=a*x-q; nq=q*x; g=gcd(na,nq); nc=cand
            for p in self.pf(x):
                if p not in nc: nc=nc|{p}
            r=rec(na//g,nq//g,j-1,nc)
            if r: return [x]+r
        if len(memo)>2000000: memo.clear()
        memo.add(key); return None
    return rec(a0,q0,j0,cand0)
def sieve(n):
    spf=list(range(n+1))
    for i in range(2,int(n**0.5)+1):
        if spf[i]==i:
            for j in range(i*i,n+1,i):
                if spf[j]==j: spf[j]=i
    return spf
_SPF=[None]
def get_spf(n):
    if _SPF[0] is None or len(_SPF[0])<=n: _SPF[0]=sieve(max(n,1000)*2)
    return _SPF[0]
def mono_multi(k,col,n,cap=60,b0=300,bmax=10**11,verbose=True):
    """list of monochromatic solutions (y, xs); [] means none exists (complete search)."""
    spf=get_spf(n)
    V={}; pend=[]
    for c in (0,1):
        Cl=[v for v in range(1,n+1) if col[v]==c]
        if Cl: V[c]=Val(Cl,spf); pend+=[(c,y) for y in Cl]
    out=[]; B=b0
    while pend:
        nxt=[]
        for c,y in pend:
            try: r=V[c].find(y,k,B)
            except TimeoutError: nxt.append((c,y)); continue
            if r: out.append((y,r))
            if len(out)>=cap: return out
        if out: return out
        pend=nxt; B*=4
        if B>bmax: raise RuntimeError(f'budget exceeded, pending {pend}')
        if verbose and B>b0*4**5: print('  escalate',B,len(pend),pend[:6],file=sys.stderr,flush=True)
    return out
def mono_hybrid(k,col,n,cap=60,b0=300,bmax=10**11,verbose=True):
    """Like mono_multi, but each y tries the ordered searches of check.py first (they tend to find
    solutions with few distinct values, which give strong clauses) and the prime-power search second."""
    import check
    spf=get_spf(n); V={}; Ch={}; pend=[]
    for c in (0,1):
        Cl=[v for v in range(1,n+1) if col[v]==c]
        if Cl: V[c]=Val(Cl,spf); Ch[c]=check.Checker(k,Cl); pend+=[(c,y) for y in Cl]
    out=[]; B=b0
    while pend:
        nxt=[]
        for c,y in pend:
            r=None; done=False
            for f in (Ch[c].desc, Ch[c].asc):
                try: r=f(y,B); done=True; break
                except check.Budget: pass
            if not done:
                try: r=V[c].find(y,k,B*4); done=True
                except TimeoutError: pass
            if not done: nxt.append((c,y)); continue
            if r: out.append((y,r))
            if len(out)>=cap: return out
        if out: return out
        pend=nxt; B*=4
        if B>bmax: raise RuntimeError(f'budget exceeded, pending {pend}')
        if verbose and B>b0*4**5: print('  escalate',B,len(pend),pend[:6],file=sys.stderr,flush=True)
    return out
