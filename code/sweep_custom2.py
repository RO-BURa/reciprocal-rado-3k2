import sys, json
from sympy import primefactors
import sweep_lite
def S_c2(k):
    N3=3*k; P=primefactors(k)
    S=set()
    for n in range(1,N3+1):
        f=primefactors(n); rest=[p for p in f if p not in (2,3)]
        if all(p in P for p in rest):
            # exponent of each k-prime at most 1
            if all(n%(p*p)!=0 for p in rest): S.add(n)
    return S|{k*c for c in S}
k=int(sys.argv[1])
sweep_lite.S_sm=lambda kk,B: S_c2(kk)
print(len(S_c2(k)),flush=True)
res=sweep_lite.run(k,0)
if res:
    json.dump({'k':k,'B':'custom2','core':res[0]},open(f'../data/cores/k{k}.json','w'))
    print(k,'UNSAT core',len(res[0]),'of',res[1])
else: print(k,'sat')
