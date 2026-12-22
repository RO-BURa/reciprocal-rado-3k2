# f2(k) by counterexample-guided SAT: SAT colouring of [1,n] avoiding known solutions, complete
# search (check.py) for a monochromatic solution, add it, repeat. n goes up from 3k^2.
import sys, json, time, os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from pysat.solvers import Cadical195
import os as _os
if _os.environ.get("PYCHK"): from check import mono_multi
elif _os.environ.get("CCHK"): from checkc import mono_multi
else: from valsearch import mono_hybrid as mono_multi
OUT='/mnt/project-files/reciprocal-rado-primepower/data'
def run(k, n0=None, verbose=True, H=True):
    n=n0 or 3*k*k
    # w.l.o.g. 1 red; for odd k>=9 the reduction theorem (reciprocal-rado/odd_structure.md, valid on [1,3k^2])
    # gives 1,2 red and 3,4 blue. Pass H=False to drop it.
    assum=[1,2,-3,-4] if (H and k>=9) else [1]
    s=Cadical195(); sols=[]; seen=set(); wit=None; t=time.time()
    def add(y,xs):
        assert sum(F(1,x) for x in xs)==F(1,y) and len(xs)==k, (y,xs)
        c=tuple(sorted(set([y]+list(xs))))
        if c in seen: return
        seen.add(c); sols.append((y,sorted(xs))); s.add_clause(list(c)); s.add_clause([-v for v in c])
    while True:
        it=0
        while True:
            it+=1
            if verbose and it%50==0: print(f'  n={n} iter {it} sols {len(sols)} {time.time()-t:.0f}s',flush=True)
            if not s.solve(assumptions=assum):
                if verbose: print(f'k={k} n={n}: UNSAT with {len(sols)} solutions ({time.time()-t:.0f}s)',flush=True)
                return n, wit, sols
            M=s.get_model(); col={v:(1 if (v<=len(M) and M[v-1]>0) else 0) for v in range(1,n+1)}
            try: rs=mono_multi(k,col,n)
            except RuntimeError as e:
                json.dump({'k':k,'n':n,'red':[v for v in range(1,n+1) if col[v]==1],'pending':str(e)},open(f'{OUT}/hard_k{k}_n{n}.json','w'))
                print('HARD colouring dumped',n,e.args[0],flush=True); return None,None,sols
            if not rs:
                wit=(n,[v for v in range(1,n+1) if col[v]==1])
                if verbose: print(f'k={k} n={n}: colourable ({it} iters, {len(sols)} sols, {time.time()-t:.0f}s)',flush=True)
                break
            before=len(sols)
            for r in rs: add(*r)
            if len(sols)==before:
                print('NO NEW CLAUSE', n, rs[:3], [(y,[col[y]]+[col[x] for x in xs]) for y,xs in rs[:3]], flush=True); raise SystemExit
        n+=1
if __name__=='__main__':
    k=int(sys.argv[1])
    f,wit,sols=run(k)
    os.makedirs(OUT,exist_ok=True)
    json.dump({'k':k,'f2':f,'witness_n':wit[0],'witness_red':wit[1],'n_solutions':len(sols),'solutions':sols},open(f'{OUT}/cegar_k{k}.json','w'))
    print('RESULT k',k,'f2',f,'=3k^2+',f-3*k*k)
