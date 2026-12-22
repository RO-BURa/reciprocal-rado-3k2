# Lean wrappers: from a family file's `caseH` and the reduction theorem, `Forces k w(k)` for k in the class.
import json, sys
PART={'a':("(k - 1) / 2", lambda M,S0,r: f"{M//2} * s + {(M*S0+r-1)//2}"),
      'b':("(k - 2)",     lambda M,S0,r: f"{M} * s + {M*S0+r-2}"),
      'c':("k",           None),
      'd':("3 * k",       None)}
def wrap(entries):
    out=["""import RecipRado.General.Double
""" + "\n".join(f"import RecipRado.PrimePower.Fam.{e['name']}" for e in entries) + """

/-! Upper bounds `f₂(k) ≤ w(k)` for odd k in residue classes mod 36 (from the case-H family certificates
and the reduction theorem).  Author: AI Assistant -/

namespace RecipRado.PrimePower
open RecipRado

theorem forces_of_caseH {k w : ℕ} (hk : 49 ≤ k) (hodd : k % 2 = 1) (hw : 3 * k ^ 2 ≤ w)
    (hH : ∀ c : ℕ → Bool, Gen.NoSol c k w → c 1 = true → c 2 = true → c 3 = false →
      c 4 = false → False) : Forces k w := by
  apply Gen.forces_of_noSol
  intro c h
  obtain ⟨a, b, d⟩ := Gen.reduce hk hodd (h.mono hw)
  by_cases e1 : c 1 = true
  · have e3 : c 3 = false := by cases h3 : c 3 <;> simp_all
    have e4 : c 4 = false := by cases h4 : c 4 <;> simp_all
    exact hH c h e1 (a.trans e1) e3 e4
  · have e1' : c 1 = false := by simpa using e1
    have e3 : c 3 = true := by cases h3 : c 3 <;> simp_all
    have e4 : c 4 = true := by cases h4 : c 4 <;> simp_all
    exact hH (fun x => !c x) h.neg (by simp [e1']) (by simp [a, e1']) (by simp [e3]) (by simp [e4])
"""]
    for e in entries:
        M,S0,r,fam,name=e['M'],e['S0'],e['r'],e['fam'],e['name']
        kexp=f"{M} * (s + {S0}) + {r}"
        pk,pf=PART[fam]
        lo=max(49,M*S0+r)
        if fam=='a': step=f"have hp : ({kexp} - 1) / 2 = {pf(M,S0,r)} := by omega\n    rw [hp]; ring"
        elif fam=='b': step=f"have hp : {kexp} - 2 = {pf(M,S0,r)} := by omega\n    rw [hp]; ring"
        else: step="ring"
        out.append(f"""theorem upper_{name} (k : ℕ) (hk : 49 ≤ k) (hm : k % {M} = {r}) (hk0 : {M*S0+r} ≤ k) :
    Forces k (3 * k ^ 2 + {pk}) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = {kexp} := ⟨(k - {M*S0+r}) / {M}, by omega⟩
  have hw : 3 * ({kexp}) ^ 2 + {pk.replace('k', '('+kexp+')')} = {e['Nexpr']} := by
    {step}
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => {name}.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _
""")
    out.append("end RecipRado.PrimePower\n")
    return "\n".join(out)
if __name__=='__main__':
    entries=json.load(open(sys.argv[1])); open(sys.argv[2],'w').write(wrap(entries))
