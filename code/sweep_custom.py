# custom candidate set: 3-smooth numbers times at most one power of a single prime factor of k
import sys, json, os
from sympy import primefactors
import sweep_lite
def S_custom(k, emax=2):
    N3=3*k
    sm=[n for n in range(1,N3+1) if all(p in (2,3) for p in primefactors(n))]
    S=set(sm)
    for p in primefactors(k):
        for e in range(1,emax+1):
            for s in sm:
                if s*p**e<=N3: S.add(s*p**e)
    return S|{k*c for c in S}
k=int(sys.argv[1])
sweep_lite.S_sm=lambda kk,B: S_custom(kk)
res=sweep_lite.run(k,0)
if res:
    json.dump({'k':k,'B':'custom','core':res[0]},open(f'../data/cores/k{k}.json','w'))
    print(k,'UNSAT core',len(res[0]),'of',res[1])
else: print(k,'sat')
