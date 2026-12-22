# Family k = q*m (q fixed): labels polynomial in m; clauses linear in m across m1, m1+M, m1+2M. Test case H.
import sys, json
from fractions import Fraction as F
from rs import gen
from pysat.solvers import Cadical153
def S_lab(q, m, C=30, Cm=None, D=3):
    k=q*m; N=3*k*k; lab={}
    Cm=Cm or 3*q
    def add(v,l):
        if 1<=v<=N and v not in lab: lab[v]=l
    for c in range(1,C+1): add(c,f'{c}')
    for c in range(1,Cm+1): add(c*m,f'{c}m')
    for c in range(1,13):
        add(c*k,f'{c}k'); add(c*k*k,f'{c}k^2') if c<=3 else None
        for c2 in range(1,C+1):
            if c*k*c2<=N: add(c*k*c2, f'{c*c2}k') 
        for d in range(-D,D+1):
            if d: add(c*(k+d),f'{c}(k{d:+d})'); add(c*k*(k+d),f'{c}k(k{d:+d})')
            if d and (k+d)%2==0: add(c*(k+d)//2,f'{c}(k{d:+d})/2')
    for c in range(1,Cm+1):
        for c2 in range(1,C+1):
            add(c*m*k*c2, f'{c*c2}mk') if c*m*k*c2<=N else None
    return lab
def labeled(q,m):
    lab=S_lab(q,m); cls=gen(sorted(lab),q*m,check=False); D={}
    for y,xs,ns in cls:
        key=(lab[y],)+tuple(lab[x] for x in xs); D.setdefault(key,[]).append(ns)
    return lab,D
def run(q,m1,M,fix):
    ms=[m1,m1+M,m1+2*M]; Ls=[labeled(q,m) for m in ms]
    pc=[]
    for key,sols in Ls[0][1].items():
        if key not in Ls[1][1] or key not in Ls[2][1]: continue
        for n1 in sols:
            for n2 in Ls[1][1][key]:
                al=[F(b-a,M) for a,b in zip(n1,n2)]; be=[a-x*m1 for a,x in zip(n1,al)]
                n3=tuple(int(x*ms[2]+b) for x,b in zip(al,be))
                if n3 in [tuple(s) for s in Ls[2][1][key]] and all(x>0 or (x==0 and b>=1) for x,b in zip(al,be)):
                    pc.append((key,al,be)); break
    vars_=sorted(set(l for key,_,_ in pc for l in key)); idx={l:i+1 for i,l in enumerate(vars_)}
    s=Cadical153(); sel=[]
    for i,(key,al,be) in enumerate(pc):
        a=len(vars_)+1+i; sel.append(a); l=[idx[x] for x in key]; s.add_clause(l+[-a]); s.add_clause([-x for x in l]+[-a])
    assum=sel+[idx[str(v)] if c else -idx[str(v)] for v,c in fix.items()]
    r=s.solve(assumptions=assum)
    print('q',q,'m1',m1,'M',M,'param clauses',len(pc),'labels',len(vars_),'H:', 'SAT' if r else 'UNSAT',flush=True)
    if not r:
        core=set(s.get_core()); cs=[pc[i] for i,a in enumerate(sel) if a in core]
        json.dump({'q':q,'m1':m1,'M':M,'core':[(k,[str(x) for x in a],[str(x) for x in b]) for k,a,b in cs]},open(f'../data/paramH_q{q}_{m1}_{M}.json','w'),indent=0)
        print('core',len(cs))
    else:
        m=s.get_model(); print('red labels (small):',[v for v in vars_ if m[idx[v]-1]>0][:60])
if __name__=='__main__':
    q,m1,M=map(int,sys.argv[1:4])
    run(q,m1,M,{1:1,2:1,3:0,4:0})
