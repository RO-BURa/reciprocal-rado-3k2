# Python driver for the C checker chk.c (complete search, see chk.c).
import subprocess, sys
CHK='/tmp/pp/chk'
def run_chk(k,C,ys,budget):
    inp=f"{k} {len(C)}\n"+" ".join(map(str,C))+f"\n{len(ys)}\n"+" ".join(map(str,ys))+f"\n{budget}\n"
    out=subprocess.run([CHK],input=inp,capture_output=True,text=True).stdout.split('\n')
    res={}
    for l in out:
        if not l: continue
        t=l.split(); y=int(t[1])
        res[y]=(t[0], list(map(int,t[2:])) if t[0]=='F' else None)
    return res
def mono_multi(k,col,n,cap=60,b0=300,bmax=10**10,verbose=True):
    """list of monochromatic solutions (y,xs); [] means none exists (complete). Raises RuntimeError if inconclusive."""
    classes={c:sorted(v for v in range(1,n+1) if col[v]==c) for c in (0,1)}
    pend={c:list(classes[c]) for c in (0,1)}; B=b0; out=[]
    while any(pend.values()):
        for c in (0,1):
            if not pend[c]: continue
            res=run_chk(k,classes[c],pend[c],B); nxt=[]
            for y in pend[c]:
                st,xs=res[y]
                if st=='F': out.append((y,xs))
                elif st=='B': nxt.append(y)
                elif st=='O': raise RuntimeError(f'overflow at y={y}')
            pend[c]=nxt
            if len(out)>=cap: return out
        if out: return out
        B*=4
        if B>bmax: raise RuntimeError(f'budget exceeded, pending {pend}')
        if verbose and B>b0*64: print('  escalate',B,{c:len(v) for c,v in pend.items()},file=sys.stderr,flush=True)
    return out
