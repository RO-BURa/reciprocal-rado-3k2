import sys, json, os, time
from cegar2 import run
from sweep_odd import S_sm
from batch_cegar import minimize
OUT='../data/cores'
for k in map(int,sys.argv[1:]):
    fn=f'{OUT}/k{k}.json'
    if os.path.exists(fn): continue
    t=time.time()
    for B in (3,5,7):
        res=run(k,S_sm(k,B),verbose=False)
        if res:
            core=minimize(res[0]); json.dump({'k':k,'B':B,'core':core,'method':'lazy4+min'},open(fn,'w'))
            print(k,'B',B,'UNSAT core',len(res[0]),'->',len(core),round(time.time()-t,1),flush=True); break
        print(k,'B',B,'sat',flush=True)
    else: print(k,'NOT FORCED',flush=True)
