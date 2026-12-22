# Constant forcing in case H for k = q*m:  target c (constant), red identity
#   1/y = alpha/c + n1/(k b1) + n2/(k b2),  y in {1,2},  b1<b2 blue constants,
#   alpha constant, n1 = N1 m + c1, n2 = N2 m + c2 with N1 integer >= 0, N2 = q - N1 > 0.
from fractions import Fraction as F
import sys, json
def fam_const(q, c, B):
    res=[]
    for y in (1,2):
        for b1 in sorted(B):
            for b2 in sorted(B):
                if b2<=b1: continue
                for alpha in range(1,4*c):
                    if F(alpha,c)>=F(1,y): break
                    N1=(F(q,y)-F(q*alpha,c)-F(q,b2))*F(b1*b2,b2-b1)
                    if N1.denominator!=1 or N1<0 or N1>=q: continue
                    c1=F(alpha*b1,b2-b1); c2=-alpha-c1
                    if c1.denominator!=1: continue
                    N1=int(N1); c1=int(c1); c2=int(c2); N2=q-N1
                    if N1==0 and c1<1: continue
                    res.append(dict(y=y,alpha=alpha,c=c,b1=b1,b2=b2,N1=N1,c1=c1,N2=N2,c2=c2))
    return res
def closure(q, targets, B0=(3,4), rounds=6):
    B=set(B0); proof={}
    for r in range(rounds):
        ch=False
        for t in targets:
            if t in B: continue
            fs=fam_const(q,t,B)
            if fs:
                f=min(fs,key=lambda f:(-(f['N1']*0)+ max(0,-f['c2'])))  # smallest threshold
                proof[t]=f; B.add(t); ch=True
        if not ch: break
    return B,proof
if __name__=='__main__':
    q=int(sys.argv[1]); need=[int(x) for x in sys.argv[2].split(',')]
    cands=sorted(set(list(range(5,61))+[q*q*e for e in range(1,13)]+[3*q*q*e for e in range(1,7)]+[9*e for e in range(1,20)]))
    B,proof=closure(q,cands)
    print('q',q,'needed',need,'missing',[c for c in need if c not in B])
    for c in need:
        if c in proof:
            f=proof[c]; m0=max(1,-(-(1-f['c2'])//f['N2']))
            print(f"  {c}: 1/{f['y']} = {f['alpha']}/{c} + ({f['N1']}m{f['c1']:+})/({f['b1']}k) + ({f['N2']}m{f['c2']:+})/({f['b2']}k)   (m>={m0})")
    json.dump({str(k):v for k,v in proof.items()},open(f'../data/forceq{q}.json','w'))
