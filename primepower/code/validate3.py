import sys, random, subprocess; sys.path.insert(0,'.')
from valsearch import Val
from sympy import primefactors
from fractions import Fraction as F
random.seed(3); bad=0
for trial in range(500):
    k=random.choice([2,3,4,5,6]); n=random.randint(10,70)
    col={v:random.randint(0,1) for v in range(1,n+1)}
    if trial%2:
        col={v:(1 if 3<=v<3*k else 0) for v in range(1,n+1)}
        for _ in range(random.randint(0,6)): v=random.randint(1,n); col[v]^=1
    inp=f"{k} {n} 1\n"+" ".join(str(col[v]) for v in range(1,n+1))+"\n"
    out=subprocess.run(['/tmp/pp/enum'],input=inp,capture_output=True,text=True).stdout.strip()
    a=(out!='NONE'); found=None
    for c in (0,1):
        Cl=[v for v in range(1,n+1) if col[v]==c]; V=Val(Cl,__import__("valsearch").get_spf(n))
        for y in Cl:
            r=V.find(y,k)
            if r: found=(y,r); break
        if found: break
    if found:
        y,xs=found; assert len(xs)==k and sum(F(1,x) for x in xs)==F(1,y) and all(col[x]==col[y] and x>y for x in xs)
    if a!=bool(found): bad+=1; print('MISMATCH',k,n,out,found)
print('bad',bad)
