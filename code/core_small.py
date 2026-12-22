from rs import *
k=4; I=Inst(range(1,49),k)
r=I.solve({1:1,2:1,3:1,4:0},core=True,minimize=True); print('k=4 case2',r['sat'],r.get('corefix')); [print('  ',c) for c in r.get('core',[])]
k=8; I=Inst(range(1,193),k)
r=I.solve({1:1,2:0},core=True,minimize=True); print('k=8 D1!=D2',r['sat'],r.get('corefix')); [print('  ',c) for c in r.get('core',[])]
