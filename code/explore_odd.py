import sys, time
from rs import *
def S_odd(k): return set(range(1,3*k+1))|{c*k for c in range(1,3*k+1)}
if __name__=="__main__":
  for k in map(int,sys.argv[1:]):
      t=time.time(); I=Inst(S_odd(k),k)
      r=I.solve({1:1},core=True)
      print(k,len(I.S),len(I.cls),'unsat' if not r['sat'] else 'SAT', len(r.get('core',[])), round(time.time()-t,1),flush=True)
