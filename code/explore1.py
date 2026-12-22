import time
from rs import *
for m in [3,4,5,6]:
    k=2**m; t=time.time(); I=Inst(S_of(k),k)
    for fix in [{1:1,2:0,3:0}, {1:1,2:0,3:0,4:1}, {1:1,2:0,3:0,4:0}, {}]:
        r=I.solve(fix,core=True)
        print(k,len(I.S),fix,r['sat'],r['ncl'],len(r.get('core',[])), round(time.time()-t,1),flush=True)
