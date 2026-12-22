import sys, time
from rs import *
from sweep_odd import S_sm, is_pp
cases={'ii:123R4B':{1:1,2:1,3:1,4:0},'iii:1R23B':{1:1,2:0,3:0},'iii:1R23B4R':{1:1,2:0,3:0,4:1},'iii:1R23B4B':{1:1,2:0,3:0,4:0},
       'i:12R3B4B':{1:1,2:1,3:0,4:0},'i:12R3B4R':{1:1,2:1,3:0,4:1},'i:1R2B3R':{1:1,2:0,3:1},'iv:1234R':{1:1,2:1,3:1,4:1}}
for k in map(int,sys.argv[2:]):
    I=Inst(S_sm(k,int(sys.argv[1])),k); out=[]
    for nm,fx in cases.items():
        r=I.solve(fx); out.append(f"{nm}:{'SAT' if r['sat'] else 'u'}")
    print(k,'pp' if is_pp(k) else '  ',' '.join(out),flush=True)
