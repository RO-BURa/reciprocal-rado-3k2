import sys
from fractions import Fraction as F
from general_H import red_engine, split_counts
from pysat.solvers import Cadical153
def final_b(q,m,ys=(3,4,5,6),es=range(1,13),js=range(1,13)):
    k=q*m
    for y in ys:
      for e in es:
        if e*q*q>=2*k: continue
        LP=0
        while e*2**(LP+1)*q*q<2*k: LP+=1
        for jb in js:
            if jb*m>=2*k: continue
            LQ=0
            while jb*2**(LQ+1)*m<2*k: LQ+=1
            for s in range(1,q):
                V=F(1,y)-F(s,3*q*q*m)
                for A in range(0,6*q*q):
                    R=V-F(A,e*q*q)
                    if R<0: break
                    B=R*jb*m
                    if B.denominator!=1: continue
                    B=int(B); Ntot=k-s*m
                    if A+B>Ntot or A*2**LP+B*2**LQ<Ntot: continue
                    tP=max(A,Ntot-B*2**LQ); tQ=Ntot-tP
                    cP=split_counts(A,LP,tP); cQ=split_counts(B,LQ,tQ)
                    if cP is None or cQ is None: continue
                    parts=[(c,e*2**i*q*q) for i,c in enumerate(cP) if c]+[(c,jb*2**i*m) for i,c in enumerate(cQ) if c]+[(s*m,3*k*k)]
                    return y,parts
    return None
for k,q in [(3149,47),(4453,61),(13493,103),(247,13),(35,5)]:
    m=k//q; r=final_b(q,m)
    print(k,q,m,r if r is None else (r[0],r[1]))
