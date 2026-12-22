import json, sys, random
from pysat.solvers import Cadical153
from mktree import build, size
fn=sys.argv[1]; tries=int(sys.argv[2])
d=json.load(open(fn)); cls=[(y,tuple(xs),tuple(ns)) for y,xs,ns in d['core']]
vs=sorted(set(v for y,xs,ns in cls for v in (y,)+xs)); idx={v:i+1 for i,v in enumerate(vs)}; n=len(vs)
s=Cadical153(); sel=[]
for i,(y,xs,ns) in enumerate(cls):
    a=n+1+i; sel.append(a); l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l+[-a]); s.add_clause([-x for x in l]+[-a])
best=(size(build(cls)),cls); print('start',best[0],flush=True)
for t in range(tries):
    cs=list(range(len(cls))); random.seed(t)
    # prefer removing clauses with many distinct values / large numbers first
    random.shuffle(cs)
    cs.sort(key=lambda j: -max(cls[j][1]) if t%2==0 else random.random())
    i=0
    while i<len(cs):
        trial=cs[:i]+cs[i+1:]
        if not s.solve(assumptions=[sel[j] for j in trial]+[idx[1]]):
            c2=set(s.get_core()); cs=[j for j in trial if sel[j] in c2]
        else: i+=1
    new=[cls[j] for j in cs]; sz=size(build(new))
    print('try',t,len(new),sz,flush=True)
    if sz<best[0]: best=(sz,new); d['core']=[[y,list(xs),list(ns)] for y,xs,ns in new]; json.dump(d,open(fn,'w'))
print('best',best[0])
