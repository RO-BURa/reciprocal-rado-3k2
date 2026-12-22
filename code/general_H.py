# General construction for case H, k = q*m (q = a prime-power factor, gcd(q,m)=1, q < m):
#  final: 1/3 = sum_i p_i/(3*2^i*q^2) + sum_i n_i/(3*2^i*m) + (s m)/(3k^2)
#  forcing (red engine, y in {1,2}, b in {3,4}): every denominator t used is < 2k.
from fractions import Fraction as F
from sympy import factorint
from pysat.solvers import Cadical153
import sys, math
def red_engine(k,t):
    for y in (1,2):
        # alpha interval with b1=3,b2=4
        if y==1: lo=F(2*k*t,3*k-t); hi=F(3*k*t,4*k-t)
        else:
            if t>=2*k: continue
            lo=F(k*t,2*(3*k-t)); hi=F(k*t,4*k-t)
        a=max(1,math.ceil(lo))
        while a<=hi and a<k:
            V=F(k,y)-F(k*a,t); N=k-a; n1=12*V-3*N; n2=4*N-12*V
            if n1.denominator==1 and n2.denominator==1 and n1>=0 and n2>=0:
                return y,[(a,t),(int(n1),3*k),(int(n2),4*k)]
            a+=1
    return None
def split_counts(base, levels, target):
    # base copies at level 0; each split of one copy at level i (<levels) -> 2 copies at level i+1 ; returns list counts per level achieving total target
    if target<base or base<0: return None
    cnt=[0]*(levels+1); cnt[0]=base; tot=base
    for i in range(levels):
        need=target-tot
        if need<=0: break
        x=min(cnt[i],need); cnt[i]-=x; cnt[i+1]+=2*x; tot+=x
    return cnt if tot==target else None
def final(q,m):
    k=q*m
    for e in (3,1,2,4,5,6,7,8,9,10,12):
        if e*q*q>=2*k: continue
        LP=0
        while e*2**(LP+1)*q*q<2*k: LP+=1
        for jb in (3,1,2,4,5,6):
            if jb*m>=2*k: continue
            LQ=0
            while jb*2**(LQ+1)*m<2*k: LQ+=1
            for s in range(q-1,0,-1):
                # 1/3 - s/(3q^2 m) = A/(e q^2) + B/(jb m)
                V=F(1,3)-F(s,3*q*q*m)
                for A in range(0,4*q*q):
                    R=V-F(A,e*q*q)
                    if R<0: break
                    B=R*jb*m
                    if B.denominator!=1: continue
                    B=int(B); Ntot=k-s*m
                    maxP=A*2**LP; maxQ=B*2**LQ
                    if A+B>Ntot or maxP+maxQ<Ntot: continue
                    tP=max(A,Ntot-maxQ); tQ=Ntot-tP
                    cP=split_counts(A,LP,tP); cQ=split_counts(B,LQ,tQ)
                    if cP is None or cQ is None: continue
                    parts=[(c,e*2**i*q*q) for i,c in enumerate(cP) if c]+[(c,jb*2**i*m) for i,c in enumerate(cQ) if c]+[(s*m,3*k*k)]
                    assert sum(c for c,x in parts)==k and sum(F(c,x) for c,x in parts)==F(1,3)
                    return 3,parts
    return None
def check(k):
    f=factorint(k)
    for q in sorted(p**e for p,e in f.items()):
        m=k//q
        if q*q>=2*k: continue
        fin=final(q,m)
        if fin is None: continue
        C=[]
        def I(y,parts):
            parts=[(n,x) for n,x in parts if n]
            assert sum(n for n,x in parts)==k and sum(F(n,x) for n,x in parts)==F(1,y) and all(1<=x<=3*k*k for n,x in parts)
            C.append((y,tuple(x for n,x in parts)))
        I(*fin)
        ok=True
        for c,x in fin[1]:
            if x in (3,3*k*k,k,2*k): continue
            re=red_engine(k,x)
            if re is None: ok=False; break
            I(*re); I(x,[(k,k*x)])
        if not ok: continue
        for a in (1,2,3,4): I(a,[(k,a*k)])
        I(3*k,[(k,3*k*k)])
        vs=sorted(set(v for y,xs in C for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}
        s=Cadical153()
        for y,xs in C:
            l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l); s.add_clause([-a for a in l])
        if not s.solve(assumptions=[idx[1],idx[2],-idx[3],-idx[4]]): return q
    return None
if __name__=='__main__':
    lo,hi=int(sys.argv[1]),int(sys.argv[2])
    fails=[]
    for k in range(lo,hi,2):
        f=factorint(k)
        if len(f)<2: continue
        if f.get(3,0)==1: continue   # k = 3m, 3 does not divide m: covered by proof_3m.md
        if check(k) is None: fails.append(k)
    print('odd non-prime-power k in [%d,%d): general H-argument fails (k=3m with 3∤m skipped) for %d:'%(lo,hi,len(fails)), fails[:60], 'max', max(fails) if fails else None)
