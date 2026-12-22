import sys, subprocess, os
from pysat.solvers import Cadical153
from sweep_odd import S_sm
GEN='/tmp/rr/gen'
k=int(sys.argv[1]); B=int(sys.argv[2])
S=sorted(S_sm(k,B)); idx={v:i+1 for i,v in enumerate(S)}; n=len(S)
sol=Cadical153(); seen=set()
while True:
    assert sol.solve(assumptions=[idx[1]])
    m=sol.get_model() or []; col=[1 if (i<len(m) and m[i]>0) else 0 for i in range(n)]
    inp=f"{k} {n}\n"+" ".join(map(str,S))+"\n5000\n"+" ".join(map(str,col))+"\n"
    out=subprocess.run([GEN],input=inp,capture_output=True,text=True).stdout.split('\n')
    new=0
    for line in out:
        if not line or line in seen: continue
        seen.add(line); a=list(map(int,line.split())); d=a[1]; vs=[a[0]]+a[2::2][:d]
        l=[idx[v] for v in vs]; sol.add_clause(l); sol.add_clause([-x for x in l]); new+=1
    if new==0: break
c1=col[idx[1]-1]
same=[v for v in S if v<=3*k and col[idx[v]-1]==c1]
print('k',k,'colour class of 1 within [1,3k]:',same)
