import sys
from rs import *
from sweep_odd import S_sm
k=int(sys.argv[1]); v=int(sys.argv[2])
S=set(range(1,61))|{c*k for c in range(1,61)}|{3*k*k,2*k*k,k*k}
I=Inst(S,k)
r=I.solve({1:1,2:1,3:0,4:0,v:1},core=True,minimize=True)
def f(x): return f'{x//(k*k)}k²' if x%(k*k)==0 else (f'{x//k}k' if x%k==0 else str(x))
print('k',k,'H +',v,'red:', 'SAT' if r['sat'] else f"UNSAT core {len(r['core'])} fix {r['corefix']}")
for y,xs,ns in r.get('core',[]): print('   1/%s = '%f(y)+' + '.join('%d/%s'%(n,f(x)) for x,n in zip(xs,ns)))
