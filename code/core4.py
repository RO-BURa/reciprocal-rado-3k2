from rs import *
import sys
for m in [4,5,6]:
    k=2**m; I=Inst(S_of(k),k)
    r=I.solve({1:1,2:0,3:0},core=True,minimize=True)
    print('k=',k,'fix',r['corefix'])
    for c in r['core']: print('  ',c)
