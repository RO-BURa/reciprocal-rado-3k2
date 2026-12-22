# Red-engine forcing families for k=3m in case H.
# Labels: ('c',v) constant v, ('m',j) = j*m. Blue-known set B (labels). Target t.
# Identity: 1/y = alpha/t + n1/(k*b1) + n2/(k*b2), y in {1,2}; k=3m.
# All multiplicities affine in m: x = X*m + x0 (rational X, x0); integrality per class m mod L.
from fractions import Fraction as F
from itertools import combinations_with_replacement as cwr
import math
def val(lbl):  # value as (coef_m, const)  i.e. v = a*m + b
    return (F(0),F(lbl[1])) if lbl[0]=='c' else (F(lbl[1]),F(0))
def families(t, B, L, need):
    out=[]
    for y in (1,2):
        for b1,b2 in cwr(sorted(B),2):
            if b1==b2: continue
            # unknowns alpha=(A,A0), n1=(N1,c1), n2=(N2,c2); identity times k=3m:
            # 3m/y = 3m*alpha/t + n1/b1 + n2/b2 ; count alpha+n1+n2=3m
            # handle cases by label types: terms are rational functions of m; require polynomial identity.
            res=solve(y,t,b1,b2)
            for fam in res: out.append((y,t,b1,b2)+fam)
    return out
def solve(y,t,b1,b2):
    # brute: alpha = A*m + A0 with A in small rationals, A0 small ints; derive n1,n2 from 2x2 system at symbolic m via two sample m values
    sols=[]
    tv=val(t); bv1=val(b1); bv2=val(b2)
    def ev(lbl,m): a,b=val(lbl); return a*m+b
    Acands=[F(p,q) for q in (1,2,3,4,6,8,9,12,18,24,27,36,54) for p in range(0,3*q+1)]
    for A in Acands:
        for A0 in range(-30,31):
            if A==0 and A0<=0: continue
            ok=True; coefs=[]
            ns=[]
            for m in (1000003, 2000003, 3000007):
                k=3*m; al=A*m+A0
                V=F(k,y)-F(k)*al/ev(t,m); N=k-al
                d1=ev(b1,m); d2=ev(b2,m)
                n1=(V-N/d2)/(1/d1-1/d2); n2=N-n1
                ns.append((m,n1,n2))
            # check n1,n2 affine in m
            (m1,a1,c1),(m2,a2,c2),(m3,a3,c3)=ns
            s1=(a2-a1)/(m2-m1); s2=(c2-c1)/(m2-m1)
            if a3!=a1+s1*(m3-m1) or c3!=c1+s2*(m3-m1): continue
            N1=(s1,a1-s1*m1); N2=(s2,c1-s2*m1)
            if s1<0 or s2<0 or (s1==0 and N1[1]<1) or (s2==0 and N2[1]<1): continue
            sols.append(((A,F(A0)),N1,N2))
            break
    return sols
def classes(fam,L):
    y,t,b1,b2,(A,A0),(N1,c1),(N2,c2)=fam
    return [r for r in range(L) if all((X*r+x0).denominator==1 for X,x0 in ((A,A0),(N1,c1),(N2,c2)))]
if __name__=='__main__':
    L=27*8*5*7*4
    need=[r for r in range(L) if r%2==1 and r%3!=0]
    B={('c',3),('c',4),('m',3),('m',6)}
    targets=[('c',27),('c',54),('m',1),('m',2),('m',4),('m',7),('m',8),('c',9),('c',6),('c',8),('c',12),('c',18),('c',36)]
    for rnd in range(4):
        for t in targets:
            if t in B: continue
            fams=families(t,B,L,need)
            cov=set()
            for f in fams: cov|=set(classes(f,L))
            miss=[r for r in need if r not in cov]
            print('round',rnd,'target',t,'families',len(fams),'missing classes',len(miss),flush=True)
            if not miss: B.add(t)
    print('forced:',sorted(B))
