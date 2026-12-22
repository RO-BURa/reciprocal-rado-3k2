import sys
from rs import *
from pysat.solvers import Cadical153
from explore_odd import S_odd
k=int(sys.argv[1]); I=Inst(S_odd(k),k)
fix={1:1,2:1,3:0,4:0}
s=Cadical153(); idx=I.idx
for y,xs,ns in I.cls:
    l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l); s.add_clause([-a for a in l])
base=[idx[v] if c else -idx[v] for v,c in fix.items()]
assert s.solve(assumptions=base); m=s.get_model()
free=[]; forced={}
for v in sorted(I.S):
    lit=idx[v] if m[idx[v]-1]>0 else -idx[v]
    if s.solve(assumptions=base+[-lit]): free.append(v)
    else: forced[v]= lit>0
print('k',k,'free vars:',free)
print('forced R small:',[v for v in sorted(forced) if v<=3*k and forced[v]])
print('forced B small:',[v for v in sorted(forced) if v<=3*k and not forced[v]][:20],'...')
