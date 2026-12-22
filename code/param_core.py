# Build a k-parametric clause set closing all cases except H (1,2 same colour, 3,4 the other).
import sys, json
import sympy as sp
from rs import *
from param import S_param
K=sp.Symbol('k')
def lab2expr(l):
    return sp.sympify(l.replace('k','*k').replace('(*k','(k').replace('^','**').lstrip('*').replace('(','*(',1) if False else l, locals={'k':K}) if False else sp.sympify(fix(l),locals={'k':K})
import re
def fix(l):
    # '12' '3k' '2(k-1)' '3(k-1)/2' '2k(k-3)' '3k^2'
    s=l.replace('^','**')
    s=re.sub(r'(\d)k',r'\1*k',s)
    s=re.sub(r'(\d)\(',r'\1*(',s)
    s=re.sub(r'k\(',r'k*(',s)
    return s
FIX={'iii':{1:1,2:0},'iv':{1:1,2:1,3:1},'i_b':{1:1,2:1,3:0,4:1}}
def parametrize(k, lab, cls):
    out=[]
    for y,xs,ns in cls:
        ye=sp.sympify(fix(lab[y]),locals={'k':K}); xe=[sp.sympify(fix(lab[x]),locals={'k':K}) for x in xs]
        d=len(xs)
        al=sp.symbols(f'a0:{d}'); be=sp.symbols(f'b0:{d}')
        nexp=[al[i]*K+be[i] for i in range(d)]
        eq1=sp.together(sum(nexp[i]/xe[i] for i in range(d))-1/ye)
        num=sp.Poly(sp.numer(eq1),K)
        eqs=list(num.coeffs())+list(sp.Poly(sum(nexp)-K,K).coeffs())
        eqs+= [nexp[i].subs(K,k)-ns[i] for i in range(d)]
        sol=sp.solve(eqs,list(al)+list(be),dict=True)
        if not sol: out.append(None); continue
        s=sol[0]
        if any(v.free_symbols for v in s.values()) or len(s)<2*d: out.append(None); continue
        out.append((lab[y],[lab[x] for x in xs],[str(sp.simplify(nexp[i].subs(s))) for i in range(d)]))
    return out
if __name__=='__main__':
    k=int(sys.argv[1]); lab=S_param(k); I=Inst(lab.keys(),k)
    allc=[]
    for nm,fx in FIX.items():
        r=I.solve(fx,core=True,minimize=True); assert not r['sat'],nm
        allc+= [c for c in r['core'] if c not in allc]
    P=parametrize(k,lab,allc)
    bad=[c for c,p in zip(allc,P) if p is None]
    print('k',k,'clauses',len(allc),'non-linear',len(bad))
    json.dump({'k':k,'clauses':[p for p in P if p]},open(f'../data/param_k{k}.json','w'),indent=0)
    for p in P:
        if p: print('  1/[%s] = '%p[0]+' + '.join('(%s)/[%s]'%(n,x) for x,n in zip(p[1],p[2])))
