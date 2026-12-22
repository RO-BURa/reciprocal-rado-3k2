# minimized cores for the generic cases, for several odd k incl. prime powers
import sys
from rs import *
from sweep_odd import S_sm
cases={'ii':{1:1,2:1,3:1,4:0},'iii':{1:1,2:0,3:0},'i_b':{1:1,2:1,3:0,4:1},'i_c':{1:1,2:0,3:1},'iv':{1:1,2:1,3:1,4:1}}
def show(k,c):
    def f(x): return str(x) if x<=3*k else (f'{x//k}k' if x%k==0 else str(x))
    return '1/%s = '%f(c[0])+' + '.join('%d/%s'%(n,f(x)) for x,n in zip(c[1],c[2]))
for nm in sys.argv[2:]:
    k=int(sys.argv[1]); I=Inst(S_sm(k,5),k); r=I.solve(cases[nm],core=True,minimize=True)
    print('k',k,nm,'fix',r['corefix'])
    for c in r['core']: print('   ',show(k,c))
