# Lemma G (general q incl. 3|q): construction with s chosen in [1,q-1] (3|s if 3|q), verify exactly.
from fractions import Fraction as F
import math, sys
from lemmaG import forcing_alpha
from general_H import red_engine
def construct(q,m,s):
    k=q*m
    if q%3==0:
        if s%3: return None
        sp=s//3
        A=(-sp*pow(m,-1,q))%q
        u=(sp+m*A)//q
        Bq=(-u)%(q//3)
        num=3*(q*q*m//3-sp-m*A-q*Bq)
        if num%(q*q): return None
        R=num//(q*q)
    else:
        A=(-s*pow(3*m,-1,q))%q
        u=(s+3*m*A)//q
        Bq=(-u*pow(3,-1,q))%q
        num=q*q*m-s-3*m*A-3*q*Bq
        if num%(q*q): return None
        R=num//(q*q)
    if R<0: return None
    assert F(A,q*q)+F(Bq,k)+F(R,3*m)+F(s,3*q*q*m)==F(1,3)
    LQ=0
    while 2*3*2**(LQ+1)*m<=3*k: LQ+=1
    N=k-s*m-A
    if not (Bq+R<=N<=2*Bq+R*2**LQ): return None
    return A,Bq,R,LQ
def ok(q,m,use_red_engine=False):
    k=q*m
    for s in range(q-1,0,-1):
        c=construct(q,m,s)
        if c is None: continue
        A,Bq,R,LQ=c
        ts=[3*2**i*m for i in range(LQ+1)]+([q*q] if A>0 else [])
        good=True
        for t in ts:
            if (red_engine(k,t) if use_red_engine else forcing_alpha(k,t)) is None: good=False;break
        if good: return s
    return None
if __name__=='__main__':
    for q in map(int,sys.argv[2:]):
        bad=[m for m in range(q+2,int(sys.argv[1]),2) if math.gcd(q,m)==1 and ok(q,m) is None]
        bad2=[m for m in bad if ok(q,m,True) is None]
        print('q',q,'m fails (interval rule):',len(bad),'max',max(bad) if bad else None,'| fails even with search:',len(bad2),'max',max(bad2) if bad2 else None,bad2[:10])
