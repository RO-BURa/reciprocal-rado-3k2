# Final.lean: for every odd k >= 5, f2(k) <= 3k^2 + 3k (with the lower bound 3k^2 from Lower.lean).
import json, sys
entries=json.load(open('/mnt/project-files/reciprocal-rado-primepower/data/pfam_entries.json'))
byr={e['r']:e for e in entries}
PART={'a':"(k - 1) / 2",'b':"(k - 2)",'c':"k",'d':"3 * k"}
small_pp={5:'S5',7:'S7',9:'E9',11:'E11',13:'E13',17:'E17',19:'E19',23:'E23',25:'E25',27:'E27',29:'E29',31:'E31',37:'E37',41:'E41',43:'E43',47:'E47'}
small_npp=[15,21,33,35,39,45]
nonpp_r=[3,15,21,33]
need=[r for r in range(1,36,2) if r not in nonpp_r]
missing=[r for r in need if r not in byr]
assert not missing, missing
imps=["import RecipRado.General.Main","import RecipRado.Lower","import RecipRado.PrimePower.Upper"]
imps+=[f"import RecipRado.PrimePower.Small.{v}" if v[0]=='S' else f"import RecipRado.PrimePower.Exact.{v}" for v in small_pp.values()]
imps+=[f"import RecipRado.K{k}" for k in small_npp]
ks=sorted(list(small_pp)+small_npp)
lines=[]
for k in ks:
    if k in small_pp: lines.append(f"    · exact ({small_pp[k]}.forces).mono (by norm_num)")
    else: lines.append(f"    · exact (K{k}.upper).mono (by norm_num)")
cases=[]
for r in range(1,36,2):
    if r in nonpp_r:
        cases.append(f"""    · -- k = 3m with 3 ∤ m: not a prime power, f₂(k) = 3k²
      have hpp := not_pp_of_mod hk (by omega) (by omega)
      exact (f2_odd k (by omega) hodd hpp _).mpr (by nlinarith)""")
    else:
        e=byr[r]; nm=e['name']; part=PART[e['fam']]
        cases.append(f"""    · exact (PrimePower.upper_{nm} k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : {part} ≤ 3 * k) _)""")
alts=" ∨ ".join(f"k % 36 = {r}" for r in range(1,36,2))
txt="\n".join(imps)+f"""

/-! Main theorem for odd `k`, prime powers included:
for every odd `k ≥ 5`, every 2-colouring of `[1, 3k² + 3k]` has a monochromatic solution of
`1/x₁ + ⋯ + 1/x_k = 1/y`, while some 2-colouring of `[1, 3k² - 1]` has none (`lower`).
So `3k² ≤ f₂(k) ≤ 3k² + 3k`.  Author: AI Assistant -/

namespace RecipRado

theorem not_pp_of_mod {{k : ℕ}} (hk : 49 ≤ k) (h3 : k % 3 = 0) (h9 : k % 9 ≠ 0) : ¬ IsPrimePow k := by
  rw [isPrimePow_nat_iff]
  rintro ⟨p, e, hp, he, rfl⟩
  have h3d : 3 ∣ p ^ e := Nat.dvd_of_mod_eq_zero h3
  have h3p : 3 ∣ p := Nat.prime_three.dvd_of_dvd_pow h3d
  have hp3 : p = 3 := ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp h3p).symm
  subst hp3
  obtain ⟨t, rfl⟩ : ∃ t, e = t + 2 := by
    rcases Nat.lt_or_ge e 2 with h | h
    · interval_cases e <;> norm_num at hk
    · exact ⟨e - 2, by omega⟩
  apply h9
  rw [pow_add]; simp [Nat.mul_mod_left]

theorem f2_odd_upper_linear (k : ℕ) (h5 : 5 ≤ k) (hodd : k % 2 = 1) : Forces k (3 * k ^ 2 + 3 * k) := by
  rcases Nat.lt_or_ge k 49 with hk | hk
  · have : {" ∨ ".join(f"k = {k}" for k in ks)} := by omega
    rcases this with {" | ".join(["rfl"]*len(ks))}
{chr(10).join(lines)}
  · have : {alts} := by omega
    rcases this with {" | ".join(["hr"]*18)}
{chr(10).join(cases)}

/-- `3k² ≤ f₂(k) ≤ 3k² + 3k` for every odd `k ≥ 5`. -/
theorem f2_odd_bounds (k : ℕ) (h5 : 5 ≤ k) (hodd : k % 2 = 1) :
    ¬ Forces k (3 * k * k - 1) ∧ Forces k (3 * k ^ 2 + 3 * k) :=
  ⟨lower k (by omega), f2_odd_upper_linear k h5 hodd⟩

end RecipRado

#print axioms RecipRado.f2_odd_bounds
"""
open(sys.argv[1],'w').write(txt)
print('written')
