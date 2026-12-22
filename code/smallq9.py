# q=9 (k=9m, 3 ∤ m): Lemma G with the extra split 1/(3m) = 3/k = 6/(2k).
# Builds the explicit blue multiset for 1/3 and checks it exactly; reports the forcing needs.
from fractions import Fraction as F
import math, sys
def build(m,s):
    q=9; k=9*m; sp=s//3
    A=(-sp*pow(m,-1,q))%q; u=(sp+m*A)//q; Bq=(-u)%3
    num=3*(27*m-sp-m*A-9*Bq)
    if num%81: return None
    R=num//81
    if R<0: return None
    N=k-s*m-A            # terms left for Bq/k + R/(3m)
    lo=Bq+R; hi=2*Bq+6*R
    if not lo<=N<=hi: return None
    # greedy: split Bq/k -> 2/(2k) first, then 1/(3m)->2/(6m)->...; count increments
    need=N-lo; parts={81:A,3*k*k:s*m}
    b2=min(Bq,need); need-=b2; parts[k]=Bq-b2; parts[2*k]=2*b2
    # each 1/(3m): options +1 (6m,6m), +2 (3/k), +3 (12m,12m,6m)... use 3/k then 1/k->2/(2k)
    cnt={3*m:R}
    r3=R
    while need>0 and r3>0:
        r3-=1; cnt[3*m]-=1
        add=min(need,5)  # 1/(3m) -> up to 6/(2k)
        if add==1: cnt[6*m]=cnt.get(6*m,0)+2
        elif add==2: parts[k]+=3
        else:
            x=add-2   # 3/k, then split x of them into 2/(2k)
            parts[k]+=3-x; parts[2*k]+=2*x
        need-=add
    if need: return None
    for t,c in cnt.items(): parts[t]=parts.get(t,0)+c
    parts={t:c for t,c in parts.items() if c}
    assert sum(parts.values())==k, (m,s)
    assert sum(F(c,t) for t,c in parts.items())==F(1,3)
    return parts
if __name__=='__main__':
    M=int(sys.argv[1]); bad=[]
    for m in range(5,M,2):
        if m%3==0: continue
        if not any(build(m,s) for s in (6,3)): bad.append(m)
    print('q=9 explicit identity fails for m:',bad[:30],len(bad))
