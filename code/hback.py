# Backbone of case H over k-parametric clauses (valid on a whole class mod M).
import sys
from param2 import param_clauses
from pysat.solvers import Cadical153
k1=int(sys.argv[1]); M=int(sys.argv[2])
pc,lab=param_clauses(k1,M)
vars_=sorted(set(l for key,_,_ in pc for l in key)); idx={l:i+1 for i,l in enumerate(vars_)}
s=Cadical153()
for key,_,_ in pc:
    l=[idx[x] for x in key]; s.add_clause(l); s.add_clause([-a for a in l])
H=[idx['1'],idx['2'],-idx['3'],-idx['4']]
assert s.solve(assumptions=H); m=s.get_model()
forcedR=[];forcedB=[]
for v in vars_:
    lit=idx[v] if m[idx[v]-1]>0 else -idx[v]
    if not s.solve(assumptions=H+[-lit]): (forcedR if lit>0 else forcedB).append(v)
print('param clauses',len(pc),'labels',len(vars_))
print('forced R:',forcedR)
print('forced B:',forcedB)
