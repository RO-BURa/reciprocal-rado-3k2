import sys, random, subprocess; sys.path.insert(0,'.')
from checkc import mono_multi
random.seed(2); bad=0
for trial in range(400):
    k=random.choice([3,4,5,6]); n=random.randint(20,70)
    col={v:random.randint(0,1) for v in range(1,n+1)}
    if trial%2:
        col={v:(1 if 3<=v<3*k else 0) for v in range(1,n+1)}
        for _ in range(random.randint(0,6)): v=random.randint(1,n); col[v]^=1
    inp=f"{k} {n} 1\n"+" ".join(str(col[v]) for v in range(1,n+1))+"\n"
    out=subprocess.run(['/tmp/pp/enum'],input=inp,capture_output=True,text=True).stdout.strip()
    a=(out!='NONE'); r=mono_multi(k,col,n,b0=3,verbose=False); b=bool(r)
    from fractions import Fraction as F
    for y,xs in r: assert len(xs)==k and sum(F(1,x) for x in xs)==F(1,y) and all(col[x]==col[y] for x in xs) and all(x>y for x in xs)
    if a!=b: bad+=1; print('MISMATCH',k,n,out,r[:1])
print('bad',bad)
