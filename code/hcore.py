import sys
from rs import *
from sweep_odd import S_sm
k=int(sys.argv[1]); q=int(sys.argv[2]); m=k//q
I=Inst(S_sm(k,int(sys.argv[3]) if len(sys.argv)>3 else 3),k)
r=I.solve({1:1,2:1,3:0,4:0},core=True,minimize=True)
def f(x):
    s=''
    if x%(k*k)==0: return f'{x//(k*k)}k²'
    if x%k==0: return f'{x//k}k'
    if x%m==0: return f'{x//m}m'
    return str(x)
print('k',k,'q',q,'m',m,'size',len(r['core']),'fix',r['corefix'])
for y,xs,ns in r['core']: print('   1/%s = '%f(y)+' + '.join('%d/%s'%(n,f(x)) for x,n in zip(xs,ns)))
