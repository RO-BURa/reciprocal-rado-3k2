import sys, time, json, os
from rs import *
from sweep_odd import S_sm, is_pp
OUT='../data/cores'
ks=[int(x) for x in sys.argv[1:]]
for k in ks:
    fn=f'{OUT}/k{k}.json'
    if os.path.exists(fn): continue
    for B in (3,5,7,11):
        t=time.time(); I=Inst(S_sm(k,B),k); r=I.solve({1:1},core=True)
        if not r['sat']:
            json.dump({'k':k,'B':B,'core':[[y,list(xs),list(ns)] for y,xs,ns in r['core']],'fix':'colour of 1 fixed by symmetry (unused)'},open(fn,'w'))
            print(k,'B',B,'UNSAT core',len(r['core']),round(time.time()-t,1),flush=True); break
        print(k,'B',B,'sat',round(time.time()-t,1),flush=True)
    else: print(k,'NOT FORCED in tried S',flush=True)
