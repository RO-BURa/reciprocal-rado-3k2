# Generate RecipRado/General/LemmaG.lean for base q0 (q >= q0) from the q0 = 17 template.
import sympy as sp, sys
f,e=sp.symbols('f e',nonnegative=True)
def lean(p):
    P=sp.Poly(sp.expand(p),f,e); t=[]
    for (a,b),c in P.terms():
        assert c>=0, p
        mon=[str(c)]+(['f ^ %d'%a if a>1 else 'f'] if a else [])+(['e ^ %d'%b if b>1 else 'e'] if b else [])
        t.append(' * '.join(mon))
    return ' + '.join(t) if t else '0'
def polys(q0):
    q=f+q0; m=f+e+q0+1; k=q*m; out=[]
    for D1,d in ((12*m-4*q,q),(4*q-4,1),(2*q-4,1),(q-4,1),(q-8,2)):
        out.append((lean(D1),lean(3*k*D1-(2*k+D1)*(D1+d))))
    out.append(lean(q**2*5*m - 8*(3*(f+q0-1)*m+3*q*(f+q0-1)+f+q0-3)))
    return out
tmpl=open(sys.argv[1]).read(); q0=int(sys.argv[2])
old=polys(17); new=polys(q0)
for i,(D,S) in enumerate(old[:5]):
    tmpl=tmpl.replace(f'(D1 := {D})',f'(D1 := @D{i}@)').replace(f'(k := {S})',f'(k := @S{i}@)')
tmpl=tmpl.replace(f'(k := {old[5]})','(k := @G@)')
for a,b in (('f + e + 18',f'f + e + {q0+1}'),('f + 17',f'f + {q0}'),('f + 16',f'f + {q0-1}'),('f + 14',f'f + {q0-3}'),
            ('17 ≤ q',f'{q0} ≤ q'),('q - 17',f'q - {q0}'),('m - f - 18',f'm - f - {q0+1}'),('(f : ℚ) + 14',f'(f : ℚ) + {q0-3}'),('q ≥ 17',f'q ≥ {q0}')):
    tmpl=tmpl.replace(a,b)
for i,(D,S) in enumerate(new[:5]):
    tmpl=tmpl.replace(f'@D{i}@',D).replace(f'@S{i}@',S)
tmpl=tmpl.replace('@G@',new[5])
open(sys.argv[3],'w').write(tmpl)
