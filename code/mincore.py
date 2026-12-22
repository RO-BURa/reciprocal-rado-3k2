import json, sys
from pysat.solvers import Cadical153
from mktree import build, size
fn=sys.argv[1]; d=json.load(open(fn)); cls=[(y,tuple(xs),tuple(ns)) for y,xs,ns in d['core']]
vs=sorted(set(v for y,xs,ns in cls for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}; n=len(vs)
s=Cadical153(); sel=[]
for i,(y,xs,ns) in enumerate(cls):
    a=n+1+i; sel.append(a); l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l+[-a]); s.add_clause([-x for x in l]+[-a])
cs=list(range(len(cls))); i=0
while i<len(cs):
    trial=cs[:i]+cs[i+1:]
    if not s.solve(assumptions=[sel[j] for j in trial]+[idx[1]]):
        c2=set(s.get_core()); cs=[j for j in trial if sel[j] in c2]
    else: i+=1
new=[cls[j] for j in cs]
print('core',len(cls),'->',len(new),'tree',size(build(cls)),'->',size(build(new)))
d['core']=[[y,list(xs),list(ns)] for y,xs,ns in new]; json.dump(d,open(fn,'w'))
