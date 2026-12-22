# Export a core (JSON) as a Lean certificate file: identity list + refutation tree.
import json, sys, math
from mktree import build
def tree_lean(t):
    out=[]
    def rec(t):
        if t[0]=='L': out.append(f"(.leaf {t[1]})")
        else:
            out.append(f"(.node {t[1]} "); rec(t[2]); out.append(" "); rec(t[3]); out.append(")")
    rec(t); return ''.join(out)
def export(fn, outdir):
    d=json.load(open(fn)); k=d['k']; N=3*k*k
    cls=[(y,tuple(xs),tuple(ns)) for y,xs,ns in d['core']]
    T=build(cls)
    lines=[]
    for y,xs,ns in cls:
        M=1
        for x in xs: M=M*x//math.gcd(M,x)
        parts=', '.join(f'({n}, {x})' for n,x in zip(ns,xs))
        lines.append(f"  ⟨{y}, {M}, [{parts}]⟩")
    name=f"K{k}"
    src=f"""import RecipRado.Lower

/-! Certificate for k = {k}: every 2-colouring of [1, {N}] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.{name}

def cls : List Iden := [
{(','+chr(10)).join(lines)}
]

def tree : Tree := {tree_lean(T)}

theorem upper : Forces {k} {N} :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂({k}) = {N} -/
theorem f2 (N : ℕ) : Forces {k} N ↔ {N} ≤ N := by
  have := iff_of_upper {k} (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.{name}
"""
    open(f"{outdir}/{name}.lean",'w').write(src)
    return name
if __name__=='__main__':
    outdir=sys.argv[1]
    for fn in sys.argv[2:]: print(export(fn,outdir))
