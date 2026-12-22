import sys, random, subprocess; sys.path.insert(0,'.')
from check import mono
random.seed(1); bad=0
for trial in range(300):
    k=random.choice([3,4,5]); n=random.randint(20,60)
    # random colouring near-structured
    col={v:random.randint(0,1) for v in range(1,n+1)}
    if trial%2:
        col={v:(1 if 3<=v<3*k else 0) for v in range(1,n+1)}
        for _ in range(random.randint(0,6)): v=random.randint(1,n); col[v]^=1
    inp=f"{k} {n} 1\n"+" ".join(str(col[v]) for v in range(1,n+1))+"\n"
    out=subprocess.run(['/tmp/pp/enum'],input=inp,capture_output=True,text=True).stdout.strip()
    a=(out!='NONE'); b=mono(k,col,n) is not None
    if a!=b: bad+=1; print('MISMATCH',k,n,out,mono(k,col,n))
print('bad',bad)
