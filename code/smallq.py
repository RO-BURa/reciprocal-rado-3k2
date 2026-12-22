# Class-based proof for fixed small q: for every class r of m mod 2q^2 (m odd, gcd(m,q)=1),
# q = 9 is handled separately by smallq9.py; this script is meant for q = 5, 7, 11, 13, 17.
# find s such that for ALL m >= m0 in the class the construction of Lemma G works:
#   A, Bq fixed by (r,s); R affine in m; counts and forcing conditions affine/monotone in m.
from fractions import Fraction as F
import math, sys, json
from lemmaG2 import construct
def params(q,r,s):
    # A,Bq depend on m mod q^2 only; evaluate at representative m=r (mod 2q^2) large
    return construct(q,r+2*q*q*1000,s)
def force_t(q,t_kind,i,m):
    return None
def class_ok(q,r,s):
    # returns m0 or None. Check affine conditions symbolically via two sample points + positivity of slopes.
    M=2*q*q
    vals=[]
    for t in (1000,2000):
        m=r+M*t; c=construct(q,m,s)
        if c is None: return None
        vals.append((m,c))
    (m1,(A1,B1,R1,L1)),(m2,(A2,B2,R2,L2))=vals
    if (A1,B1,L1)!=(A2,B2,L2): return None
    A,Bq,LQ=A1,B1,L1
    # R = a*m + b
    a=F(R2-R1,m2-m1); b=R1-a*m1
    k_of=lambda m:q*m
    # count conditions: Bq + R <= q m - s m - A <= 2Bq + R*2^LQ
    # lower: (a - (q-s)) m + b + Bq + A <= 0  ; upper: (q-s) m - A - 2Bq - (a m + b) 2^LQ <= 0
    c1=a-(q-s); d1=b+Bq+A
    c2=(q-s)-a*2**LQ; d2=-A-2*Bq-b*2**LQ
    if c1>0 or c2>0: return None
    if (c1==0 and d1>0) or (c2==0 and d2>0): return None
    m0=0
    for c,d in ((c1,d1),(c2,d2)):
        if c<0: m0=max(m0, math.ceil(d/(-c)))
    # forcing t=q^2 (if A>0): alpha = j q with q/6 < j <= q/4 (fixed); n1=(3q-12j)m+3jq>=0, n2=(12j-2q)m-4jq>=0
    if A>0:
        js=[j for j in range(1,q) if 6*j>q and 4*j<=q]
        if not js: return ('need49',m0)
        j=js[0]; m0=max(m0, math.ceil(F(4*j*q,12*j-2*q)))
    # m-type t=3*2^i*m, i<=LQ: interval length linear in m; find explicit m0 by solving length >= d (d=2^max(i-2,0))
    for i in range(LQ+1):
        x=F(3*2**i,q)          # t/k
        if x>F(3,2): return None
        d=2**max(i-2,0)
        # len = t(2-x)/(2(3-x)(4-x)), t=3*2^i*m
        coef=3*2**i*(2-x)/(2*(3-x)*(4-x))
        m0=max(m0, math.ceil(d/coef))
    return m0
if __name__=='__main__':
    out={}
    for q in map(int,sys.argv[1:]):
        M=2*q*q; worst=0; bad=[]; special=0
        for r in range(1,M,2):
            if math.gcd(r,q)!=1: continue
            best=None
            for s in range(q-1,0,-1):
                res=class_ok(q,r,s)
                if res is None: continue
                if isinstance(res,tuple): best=('49',s,res[1]); break
                if best is None or res<best[1]: best=(s,res)
            if best is None: bad.append(r)
            else:
                out.setdefault(q,{})[r]=best
                worst=max(worst,best[-1])
                if best[0]=='49': special+=1
        print('q',q,'classes',len([r for r in range(1,M,2) if math.gcd(r,q)==1]),'unresolved',len(bad),bad[:10],'max m0',worst,'classes needing 49-chain',special,flush=True)
    json.dump({str(q):{str(r):v for r,v in d.items()} for q,d in out.items()},open('../data/smallq_classes.json','w'))
