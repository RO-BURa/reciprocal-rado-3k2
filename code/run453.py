import sys, json, time
from cegar import run
from sweep_odd import S_sm
from sdiv import S_div
from batch_cegar import minimize
k=int(sys.argv[1]); S=S_sm(k,7)|S_div(k)
print('S',len(S),flush=True); t=time.time()
res=run(k,S,verbose=False)
if res:
    core=minimize(res[0]); json.dump({'k':k,'B':'7+div','core':core,'method':'lazy+min'},open(f'../data/cores/k{k}.json','w'))
    print(k,'UNSAT',len(res[0]),'->',len(core),round(time.time()-t,1))
else: print(k,'SAT',round(time.time()-t,1))
