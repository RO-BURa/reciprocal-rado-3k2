# Generic cases (everything except H: 1,2 one colour and 3,4 the other) for odd 9 <= k <= 49, incl. prime powers.
from rs import *
from sweep_odd import S_sm
cases={'iii':{1:1,2:0},'ii':{1:1,2:1,3:1,4:0},'i_b':{1:1,2:1,3:0,4:1},'iv':{1:1,2:1,3:1,4:1}}
bad=[]
for k in range(9,50,2):
    I=Inst(S_sm(k,7),k)
    res={nm:I.solve(fx)['sat'] for nm,fx in cases.items()}
    if any(res.values()): bad.append((k,res))
    print(k,'generic cases all UNSAT' if not any(res.values()) else res,flush=True)
print('failures',bad)
