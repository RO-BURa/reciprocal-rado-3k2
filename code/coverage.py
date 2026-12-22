# Which odd non-prime-power k (v3(k) != 1) in (713, 765765] are NOT covered by
# Lemma G (unitary q>=19, q^2<k) or the small-q class results (q in 5,7,9,11,13,17)?
import json, math, sys
from sympy import factorint
T=json.load(open('../data/smallq_classes.json'))
def small_ok(q,m):
    if q==9: return m>=13
    tab=T[str(q)]; r=m%(2*q*q); e=tab.get(str(r))
    if e is None: return False
    m0=e[-1]
    if q==7: m0=max(m0,8)
    return m>=m0
def covered(k):
    f=factorint(k); parts=[p**e for p,e in f.items()]
    n=len(parts)
    for mask in range(1,2**n-1):
        q=math.prod(parts[i] for i in range(n) if mask>>i&1); m=k//q
        if q>=19 and q*q<k: return ('G',q)
        if q in (5,7,9,11,13,17) and small_ok(q,m): return ('S',q)
    return None
lo,hi=int(sys.argv[1]),int(sys.argv[2])
bad=[]
for k in range(lo|1,hi+1,2):
    f=factorint(k)
    if len(f)<2 or f.get(3,0)==1: continue
    if covered(k) is None: bad.append(k)
print('uncovered',len(bad),bad[:200])
