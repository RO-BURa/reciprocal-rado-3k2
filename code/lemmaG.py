# Lemma G check: k = q*m, gcd(q,m)=1, 3 does not divide q, q >= 19, m > q (q, m odd).
# Construction with s = q-3 (any s in [(3q+3)/4+1, q-3] works by the proof); verify exactly.
from fractions import Fraction as F
import math, sys
def forcing_alpha(k,t):
    # y=2 interval, divisibility d | alpha with d = t/gcd(t,12k); return alpha or None
    d=t//math.gcd(t,12*k)
    lo=F(k*t,2*(3*k-t)); hi=F(k*t,4*k-t)
    a=-(-lo.numerator//(lo.denominator*d))*d if lo>0 else d
    a=max(a,d)
    while F(a)<lo: a+=d
    if F(a)<=hi: return a
    return None
def construct(q,m,s):
    k=q*m
    A=(-s*pow(3*m,-1,q))%q
    u=(s+3*m*A)//q; assert (s+3*m*A)%q==0
    Bq=(-u*pow(3,-1,q))%q
    num=q*q*m-s-3*m*A-3*q*Bq
    assert num%(q*q)==0
    R=num//(q*q)
    LQ=0
    while 2*3*2**(LQ+1)*m<=3*k: LQ+=1
    N=k-s*m-A
    lo=Bq+R; hi=2*Bq+R*2**LQ
    return A,Bq,R,LQ,N,lo,hi
def check(q,m):
    k=q*m
    s=q-3
    A,Bq,R,LQ,N,lo,hi=construct(q,m,s)
    assert R>=0, 'R'
    assert lo<=N<=hi, ('count',q,m,lo,N,hi)
    assert F(A,q*q)+F(Bq,k)+F(R,3*m)+F(s,3*q*q*m)==F(1,3)
    # forcing: t=q^2 (if A>0) and t=3*2^i*m, i<=LQ (all <= 1.5k)
    ts=[3*2**i*m for i in range(LQ+1)]+([q*q] if A>0 else [])
    for t in ts:
        assert 2*t<=3*k, ('t too big',q,m,t)
        a=forcing_alpha(k,t); assert a is not None, ('force',q,m,t)
        V=F(k,2)-F(k*a,t); n1=12*V-3*(k-a); n2=4*(k-a)-12*V
        assert n1.denominator==1 and n2.denominator==1 and n1>=0 and n2>=0
    return True
if __name__=='__main__':
    qmax,mmax=int(sys.argv[1]),int(sys.argv[2]); n=0
    for q in range(19,qmax+1,2):
        if q%3==0: continue
        for m in range(q+2,mmax+1,2):
            if math.gcd(q,m)!=1: continue
            check(q,m); n+=1
    print('Lemma G verified for',n,'pairs (q<=%d, m<=%d)'%(qmax,mmax))
