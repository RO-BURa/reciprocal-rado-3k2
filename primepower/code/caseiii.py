# Smallest n such that every good colouring of [1,n] has c(1) = c(2)  (case iii impossible).
import sys, os, time; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from pysat.solvers import Cadical195
from valsearch import mono_hybrid
def unsat_at(k,n,A,maxit=100000):
    s=Cadical195(); seen=set(); it=0
    while it<maxit:
        it+=1
        if not s.solve(assumptions=A): return True
        M=s.get_model(); col={v:(1 if (v<=len(M) and M[v-1]>0) else 0) for v in range(1,n+1)}
        rs=mono_hybrid(k,col,n,verbose=False)
        if not rs: return False
        for y,xs in rs:
            c=tuple(sorted(set([y]+xs)))
            if c not in seen: seen.add(c); s.add_clause(list(c)); s.add_clause([-v for v in c])
    return None
if __name__=='__main__':
    k=int(sys.argv[1]); A=[int(a) for a in sys.argv[2].split(',')]
    for n in map(int,sys.argv[3:]):
        t=time.time(); print(k,A,n,unsat_at(k,n,A),round(time.time()-t),'s',flush=True)
