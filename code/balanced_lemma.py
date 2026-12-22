# Balanced construction (k = q*m, gcd=1, 3 does not divide q, q < m):
#  1/3 = A/q^2 + Bq/k + sum_i n_i/(3*2^i*m) + (s m)/(3k^2),  0<=A<q, 0<=Bq<q, denominators <= 1.5k (2k used only as split of k)
from fractions import Fraction as F
import sys, math
from sympy import factorint
from general_H import red_engine, split_counts
def construct(q,m):
    k=q*m
    if q%3==0 or math.gcd(q,m)!=1: return None
    LQ=0
    while 3*2**(LQ+1)*m*2<=3*k: LQ+=1      # 3*2^L*m <= 1.5k
    for s in range(q-1,0,-1):
        inv=pow(3*m,-1,q); A=(-s*inv)%q
        u=(s+3*m*A); assert u%q==0; u//=q
        Bq=(-u*pow(3,-1,q))%q
        num=q*q*m-s-3*m*A-3*q*Bq
        if num<0 or num%(q*q): continue
        R=num//(q*q)
        N=k-s*m-A
        # pools: Bq copies of 1/k (split to 1/(2k): +1 each), R copies of 1/(3m) splittable LQ levels
        lo=Bq+R; hi=2*Bq+R*2**LQ
        if not (lo<=N<=hi): continue
        tQ=max(R,N-2*Bq); tK=N-tQ
        cQ=split_counts(R,LQ,tQ); cK=split_counts(Bq,1,tK)
        if cQ is None or cK is None: continue
        parts=[(A,q*q)]+[(c,k*2**i) for i,c in enumerate(cK) if c]+[(c,3*2**i*m) for i,c in enumerate(cQ) if c]+[(s*m,3*k*k)]
        parts=[(c,x) for c,x in parts if c]
        assert sum(c for c,x in parts)==k and sum(F(c,x) for c,x in parts)==F(1,3), (q,m,s)
        return parts
    return None
def forcing_ok(k,parts):
    for c,x in parts:
        if x in (3,k,2*k,3*k*k): continue
        if x>1.5*k: return False
        if red_engine(k,x) is None: return False
    return True
if __name__=='__main__':
    qmax=int(sys.argv[1]); bad=[]; tested=0
    from sympy import primerange
    pps=sorted(set(p**e for p in primerange(5,qmax*5) for e in range(1,4) if p**e<=qmax*5))
    for q in pps:
        if q<15 or q>qmax or q%3==0: continue
        for m in pps:
            if m<=q or m>=5*q or math.gcd(q,m)!=1: continue
            tested+=1
            p=construct(q,m)
            if p is None or not forcing_ok(q*m,p): bad.append((q,m))
    print('tested',tested,'failures',len(bad),bad[:30])
