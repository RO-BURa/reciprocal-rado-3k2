# Fast upper bound for rho(k) using only lower terms k(3k-s) (see rho_research.md). Author: AI Assistant
# rho_mult(k): least v>=1 with 1/(3k) = b/(3k^2+v) + sum_s a_s/(k(3k-s)), b = k - sum a_s >= 1.
# Equivalent: sum_s a_s f_s = v, f_s = 3(ks+v)/(3k-s), s = 1..v-1.  Exact DP over Fractions.
import sys
from fractions import Fraction as F
from sympy import factorint, primefactors
def rho_mult(k, vmax=None, maxstates=400000):
    vmax = vmax or 3*k
    for v in range(1, vmax+1):
        w = 3*k*k+v
        S=[]
        for s in range(1, v):
            d=3*k-s
            if d < 3: break
            f=F(3*(k*s+v), d)
            if f > v: continue
            dd=f.denominator
            if dd>1 and max(primefactors(dd))>=v: continue
            S.append((s,f))
        # DP: value -> min count, with back pointers
        best={F(0):(0,None,None)}
        for s,f in S:
            new=dict(best)
            for val,(cnt,_,_) in best.items():
                x=val+f; c=cnt+1
                while x<=v:
                    if x not in new or new[x][0]>c: new[x]=(c,val,(s,c-cnt))
                    x+=f; c+=1
            best=new
            if len(best)>maxstates: break
        if F(v) in best and best[F(v)][0] <= k-1:
            # reconstruct
            cnts={}; val=F(v)
            while val!=0:
                c,prev,(s,a)=best[val]; cnts[s]=cnts.get(s,0)+a; val=prev
            A=sum(cnts.values())
            tot=F(k-A,w)+sum(F(a,k*(3*k-s)) for s,a in cnts.items())
            assert tot==F(1,3*k)
            return v,cnts
    return None,None
if __name__=='__main__':
    ks=[int(a) for a in sys.argv[1:]]
    for k in ks:
        v,c=rho_mult(k); print(k,v,round(v/k,3) if v else None,c,flush=True)
