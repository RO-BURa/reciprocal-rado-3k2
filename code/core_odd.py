import sys
from rs import *
from explore_odd import S_odd
for k in map(int,sys.argv[1:]):
    I=Inst(S_odd(k),k); r=I.solve({1:1},core=True,minimize=True)
    small=sorted(set(v for y,xs,ns in r['core'] for v in (y,)+xs if v<=3*k)); big=sorted(set(v//k for y,xs,ns in r['core'] for v in (y,)+xs if v>3*k))
    print('k',k,'core',len(r['core']),'small',small,'big/k',big)
    for c in r['core']:
        if not (len(c[1])==1): print('   1/%d = '%c[0]+' + '.join('%d/%s'%(n,(str(x) if x<=3*k else '%dk'%(x//k) if x%k==0 else str(x))) for x,n in zip(c[1],c[2])))
