import time,sys
from rs import *
k=int(sys.argv[1]); N=3*k*k
t=time.time(); I=Inst(range(1,N+1),k); print('clauses',len(I.cls),round(time.time()-t,1),flush=True)
r=I.solve({1:1},core=True); print('N',N,'sat',r['sat'],'core',len(r.get('core',[])),flush=True)
if not r['sat']:
    used=sorted(set(v for y,xs,ns in r['core'] for v in (y,)+xs)); print(used)
r2=Inst(range(1,N),k).solve({}); print('N-1 sat (3-distinct only)',r2['sat'])
