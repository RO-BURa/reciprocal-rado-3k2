# Exact upper bound f2(k) <= N via CEGAR over a restricted universe S ⊆ [1,N]: SAT colourings of S, complete
# search for monochromatic solutions inside S (valsearch), until UNSAT.  An UNSAT set of identities is a
# certificate for Forces k N (all identities live in [1,N]).  If a colouring of S survives, S is enlarged.
import sys, os, json, time
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sys.path.append('/mnt/project-files/reciprocal-rado/code')
from fractions import Fraction as F
from pysat.solvers import Cadical195
from valsearch import Val, get_spf
from rho_fast import rho, blue_block
from sweep_odd import S_sm
DATA='/mnt/project-files/reciprocal-rado-primepower/data'
def mono_S(k,S,col,spf,cap=60,b0=300):
    V={c:Val([v for v in S if col[v]==c],spf) for c in (0,1)}
    pend=[(c,y) for c in (0,1) for y in V[c].C]; out=[]; B=b0
    while pend:
        nxt=[]
        for c,y in pend:
            try: r=V[c].find(y,k,B)
            except TimeoutError: nxt.append((c,y)); continue
            if r: out.append((y,r))
            if len(out)>=cap: return out
        if out: return out
        pend=nxt; B*=4
    return out
def run(k,N,S,H=True,verbose=True):
    S=sorted(v for v in set(S) if 1<=v<=N); spf=get_spf(N+10)
    s=Cadical195(); sols=[]; seen=set(); it=0; t=time.time()
    assum=[1,2,-3,-4] if H else [1]
    while True:
        if not s.solve(assumptions=assum):
            run.S=S; return sols
        it+=1
        M=s.get_model(); col={v:(1 if (v<=len(M) and M[v-1]>0) else 0) for v in S}
        rs=mono_S(k,S,col,spf)
        if not rs:
            # extend the colouring of S to [1,N] by the frame and search the whole range
            from valsearch import mono_hybrid
            full={v:(col[v] if v in col else (0 if (3<=v<=3*k-1 or v==3*k*k) else 1)) for v in range(1,N+1)}
            # SAT variable true = colour 1 = red (1 is red); frame: blue = 0
            rs=mono_hybrid(k,full,N,verbose=False)
            if not rs: return None, full
            new=set(v for y,xs in rs for v in [y]+xs)-set(S)
            S=sorted(set(S)|new)
            if verbose: print(f'   grow S by {len(new)} -> {len(S)}',flush=True)
        for y,xs in rs:
            c=tuple(sorted(set([y]+xs)))
            if c in seen: continue
            seen.add(c); sols.append((y,sorted(xs))); s.add_clause(list(c)); s.add_clause([-v for v in c])
        if verbose and it%100==0: print(f'   iter {it} sols {len(sols)} {time.time()-t:.0f}s',flush=True)
if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        t0=time.time(); r,red=rho(k); N=3*k*k+r; b=blue_block(k,N)
        S=set(S_sm(k,7))|set(red)|{b[0]}|set(b[1])|{3*k,N}
        sm=[v for v in S if v<3*k]
        res=run(k,N,S)
        if isinstance(res,list):
            json.dump({'k':k,'N':N,'rho':r,'S_size':len(run.S),'solutions':res,'assumption':'case H (1,2 red; 3,4 blue)'},open(f'{DATA}/scegar_k{k}.json','w'))
            print(f'k={k}: Forces {k} {N} (case H) with {len(res)} identities, |S|={len(run.S)}, {time.time()-t0:.0f}s',flush=True)
        else: print(f'k={k}: FAILED',flush=True)
