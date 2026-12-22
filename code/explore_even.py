import sys, time
from rs import *
def S_gen(k):
    N=3*k*k; S=set(range(1,41))
    for c in range(1,41):
        for e in range(0,5):
            if (c*k)%(2**e)==0:
                v=c*k//2**e
                if v<=N: S.add(v)
    for c in range(1,13):
        for d in range(1,7):
            v=c*(k-d)
            while 0<v<=N: S.add(v); v*=2
            if c*k*(k-d)<=N: S.add(c*k*(k-d))
    for c in (1,2,3): S.add(c*k*k)
    return S
cases={'A':{1:1,2:0},'B':{2:1,3:0},'C1':{1:1,2:1,3:1,4:0},'C2':{1:1,2:1,3:1,4:1}}
for k in map(int,sys.argv[1:]):
    t=time.time(); I=Inst(S_gen(k),k)
    out=[]
    for nm,fx in cases.items():
        r=I.solve(fx,core=True)
        out.append(f"{nm}:{'sat' if r['sat'] else len(r['core'])}")
    print(k,len(I.S),I.solve({})['sat'],' '.join(out),round(time.time()-t,1),flush=True)
