import sys, time, json
from rs import *
from sympy import factorint, primefactors
def smooth(n,P):
    for p in P:
        while n%p==0: n//=p
    return n==1
def S_sm(k, B=7):
    P=sorted(set([p for p in (2,3,5,7,11,13) if p<=B]+primefactors(k)))
    sm=[n for n in range(1,3*k+1) if smooth(n,P)]
    return set(sm)|{k*c for c in sm}
def is_pp(k): return len(factorint(k))==1
if __name__=="__main__":
    B=int(sys.argv[1]); ks=[int(x) for x in sys.argv[2:]]
    for k in ks:
        t=time.time(); I=Inst(S_sm(k,B),k); r=I.solve({1:1},core=True)
        print(k,'pp' if is_pp(k) else '  ',len(I.S),len(I.cls),'UNSAT' if not r['sat'] else 'sat',len(r.get('core',[])),round(time.time()-t,1),flush=True)
