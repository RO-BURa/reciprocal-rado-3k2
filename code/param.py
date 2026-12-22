# parametric candidate set: value -> label (string formula in k)
import sys
from rs import *
def S_param(k, C=12, D=4):
    N=3*k*k; lab={}
    def add(v,l):
        if 1<=v<=N and v not in lab: lab[v]=l
    for c in range(1,C+1): add(c,f'{c}')
    for c in range(1,C+1):
        add(c*k, f'{c}k')
        for d in range(-D,D+1):
            if d: add(c*(k+d), f'{c}(k{d:+d})')
            if d and (k+d)%2==0: add(c*(k+d)//2, f'{c}(k{d:+d})/2')
            if d: add(c*k*(k+d), f'{c}k(k{d:+d})')
        for e in (1,2):
            if c*k*k//e*e==c*k*k: add(c*k*k, f'{c}k^2')
    return lab
cases={'ii':{1:1,2:1,3:1,4:0},'iii':{1:1,2:0,3:0},'i_b':{1:1,2:1,3:0,4:1},'i_c':{1:1,2:0,3:1},'iv':{1:1,2:1,3:1,4:1},'H':{1:1,2:1,3:0,4:0}}
if __name__=='__main__':
    k=int(sys.argv[1]); lab=S_param(k); I=Inst(lab.keys(),k)
    for nm in sys.argv[2:]:
        r=I.solve(cases[nm],core=True,minimize=True)
        if r['sat']: print('k',k,nm,'SAT'); continue
        print('k',k,nm,'fix',r['corefix'],'size',len(r['core']))
        for y,xs,ns in r['core']: print('    1/[%s] = '%lab[y]+' + '.join('%d/[%s]'%(n,lab[x]) for x,n in zip(xs,ns)))
