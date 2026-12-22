# exact f2(k) for small k by full enumeration of solutions on [1,n] and SAT.
import sys, subprocess
from pysat.solvers import Cadical153
ENUM='/tmp/pp/enum'
def sols(k,n):
    out=subprocess.run([ENUM],input=f"{k} {n} 0\n",capture_output=True,text=True).stdout
    S=set()
    for line in out.split('\n'):
        if not line: continue
        a=list(map(int,line.split())); y=a[0]; m=a[1]; xs=a[2::2][:m]
        S.add(tuple(sorted(set([y]+xs))))
    return S
def sat(k,n,S):
    s=Cadical153()
    for c in S:
        if max(c)<=n: s.add_clause(list(c)); s.add_clause([-v for v in c])
    s.add_clause([1, -1]) 
    r=s.solve(assumptions=[1])
    return (r, s.get_model() if r else None)
if __name__=='__main__':
    k=int(sys.argv[1]); n=int(sys.argv[2])
    S=sols(k,n); print('solutions',len(S))
    for m in range(n,0,-1):
        r,M=sat(k,m,S)
        if r:
            print('f2(%d) = %d'%(k,m+1)); red=[v for v in M if v>0 and v<=m]; blue=[-v for v in M if v<0 and -v<=m]
            print('R',red); print('B',blue); break
