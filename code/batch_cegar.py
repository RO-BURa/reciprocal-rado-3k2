import sys, json, os, time
from pysat.solvers import Cadical153
from cegar import run
from sweep_odd import S_sm
OUT='../data/cores'
def minimize(cls):
    vs=sorted(set(v for y,xs,ns in cls for v in [y]+list(xs))); idx={v:i+1 for i,v in enumerate(vs)}; n=len(vs)
    s=Cadical153(); sel=[]
    for i,(y,xs,ns) in enumerate(cls):
        a=n+1+i; sel.append(a); l=[idx[y]]+[idx[x] for x in xs]; s.add_clause(l+[-a]); s.add_clause([-x for x in l]+[-a])
    cs=list(range(len(cls))); i=0
    while i<len(cs):
        trial=cs[:i]+cs[i+1:]
        if not s.solve(assumptions=[sel[j] for j in trial]+[idx[1]]):
            c2=set(s.get_core()); cs=[j for j in trial if sel[j] in c2]
        else: i+=1
    return [cls[j] for j in cs]
if __name__=="__main__":
 for k in map(int,sys.argv[1:]):
     fn=f'{OUT}/k{k}.json'
     if os.path.exists(fn): continue
     t=time.time()
     for B in (3,5,7):
         res=run(k,S_sm(k,B),verbose=False)
         if res:
             core=minimize(res[0])
             json.dump({'k':k,'B':B,'core':core,'method':'lazy+min'},open(fn,'w'))
             print(k,'B',B,'UNSAT core',len(res[0]),'->',len(core),round(time.time()-t,1),flush=True); break
         print(k,'B',B,'sat',flush=True)
     else: print(k,'NOT FORCED',flush=True)
