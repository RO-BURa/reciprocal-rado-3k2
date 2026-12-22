# Lower bounds for f2(k): CEGAR restricted to the frame
#   red: 1, 2 and [3k, 3k^2-D-1];  blue: [3, 3k-1];  free: [3k^2-D, n].
# Every colouring it reports is checked by the complete search, so "colourable at n" proves f2(k) > n.
# When the frame SAT problem becomes UNSAT, this only says the frame cannot go further (not an upper bound).
import sys, json, time, os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from pysat.solvers import Cadical195
from valsearch import mono_hybrid
OUT='/mnt/project-files/reciprocal-rado-primepower/data'
def run(k, D=None, verbose=True):
    D=D if D is not None else 3*k
    n=3*k*k; s=Cadical195(); sols=[]; seen=set(); wit=None; t=time.time()
    def fixed(n):
        a=[]
        for v in range(1,n+1):
            if v in (1,2) or 3*k<=v<3*k*k-D: a.append(v)
            elif 3<=v<=3*k-1: a.append(-v)
        return a
    def add(y,xs):
        assert sum(F(1,x) for x in xs)==F(1,y) and len(xs)==k
        c=tuple(sorted(set([y]+list(xs))))
        if c in seen: return
        seen.add(c); sols.append((y,sorted(xs))); s.add_clause(list(c)); s.add_clause([-v for v in c])
    while True:
        A=fixed(n); it=0
        while True:
            it+=1
            if not s.solve(assumptions=A):
                if verbose: print(f'k={k} frame UNSAT at n={n} ({len(sols)} sols, {time.time()-t:.0f}s)',flush=True)
                return n, wit, sols
            M=s.get_model(); col={v:(1 if (v<=len(M) and M[v-1]>0) else 0) for v in range(1,n+1)}
            rs=mono_hybrid(k,col,n,verbose=False)
            if not rs:
                wit=(n,[v for v in range(1,n+1) if col[v]==1]); break
            before=len(sols)
            for r in rs: add(*r)
            assert len(sols)>before
        if verbose: print(f'k={k} n={n}: colourable (frame) {time.time()-t:.0f}s',flush=True)
        n+=1
if __name__=='__main__':
    k=int(sys.argv[1]); f,wit,sols=run(k)
    B=[v for v in range(3*k,wit[0]+1) if v not in set(wit[1])]
    json.dump({'k':k,'frame_limit':f,'witness_n':wit[0],'witness_red':wit[1],'blue_ge_3k':B,'solutions':sols},open(f'{OUT}/frame_k{k}.json','w'))
    print('FRAME k',k,'lower bound f2 >=',wit[0]+1,'= 3k^2 +',wit[0]+1-3*k*k,'blue>=3k:',B)
