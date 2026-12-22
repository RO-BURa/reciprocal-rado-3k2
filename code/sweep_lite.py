# Memory-light sweep: stream gen output into the SAT solver; keep clauses as raw lines.
import sys, time, json, os, subprocess
from fractions import Fraction as F
from pysat.solvers import Cadical153
from sweep_odd import S_sm
OUT='../data/cores'
GEN=os.environ.get('RR_GEN','/tmp/rr/gen')
def run(k,B):
    S=sorted(globals()['S_sm'](k,B)); idx={v:i+1 for i,v in enumerate(S)}; n=len(S)
    p=subprocess.Popen([GEN],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
    p.stdin.write(f"{k} {len(S)}\n"+" ".join(map(str,S))+"\n"); p.stdin.close()
    sol=Cadical153(); lines=[]
    for line in p.stdout:
        a=list(map(int,line.split())); d=a[1]; vs=[a[0]]+a[2::2][:d]
        sel=n+1+len(lines); lines.append(line)
        l=[idx[v] for v in vs]; sol.add_clause(l+[-sel]); sol.add_clause([-x for x in l]+[-sel])
    p.wait()
    m=len(lines); r=sol.solve(assumptions=list(range(n+1,n+1+m))+[idx[1]])
    if r: return None
    core=sorted(set(sol.get_core())); cs=[c-n-1 for c in core if c>n]
    out=[]
    for i in cs:
        a=list(map(int,lines[i].split())); d=a[1]; y=a[0]; xs=a[2::2][:d]; ns=a[3::2][:d]
        assert sum(ns)==k and sum(F(q,x) for q,x in zip(ns,xs))==F(1,y)
        out.append([y,xs,ns])
    return out,m
def main():
  for k in map(int,sys.argv[1:]):
      fn=f'{OUT}/k{k}.json'
      if os.path.exists(fn): continue
      for B in (3,5,7,11):
          t=time.time(); res=run(k,B)
          if res:
              json.dump({'k':k,'B':B,'core':res[0]},open(fn,'w'))
              print(k,'B',B,'UNSAT core',len(res[0]),'of',res[1],round(time.time()-t,1),flush=True); break
          print(k,'B',B,'sat',round(time.time()-t,1),flush=True)
      else: print(k,'NOT FORCED',flush=True)
  
if __name__=='__main__': main()
