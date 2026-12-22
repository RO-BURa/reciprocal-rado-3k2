import sys
# Generate RecipRado/General/Small57.lean: case H for k = q m, q in {5, 7} (s = q - 1).
q2forcing = {
5: """  have cq2 : c 25 ≠ c 1 :=
    red_engine hk h e2 e3 e4 (t := 25) (g := 5) (d := 5) (a := 12 * m) (j := 1) (by norm_num)
      (by ring) (by norm_num) (by norm_num) (hbig _ (by omega)) (by omega) (by omega)
""",
7: """  obtain ⟨_, _, h3k, h4k, _⟩ := caseH_star hk h e2 e3 e4
  have hm0 : (m : ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have c7 : c 7 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 1) (n₁ := 5) (x₁ := 7) (n₂ := 3 * m + 15) (x₂ := 3 * (7 * m))
      (n₃ := 4 * m - 20) (x₃ := 4 * (7 * m)) le_rfl (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · have e : (4 * m - 20) + 20 = 4 * m := by omega
      zify [show 20 ≤ 4 * m by omega]; ring
    · exact hc
    · exact h3k
    · exact h4k
  have c12 : c 12 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 2) (n₁ := 3) (x₁ := 12) (n₂ := 9) (x₂ := 3 * (7 * m))
      (n₃ := 7 * m - 12) (x₃ := 4 * (7 * m)) (by norm_num) (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · zify [show 12 ≤ 7 * m by omega]; ring
    · rw [hc, e2]
    · rw [h3k, e2]
    · rw [h4k, e2]
  have c12k : c (12 * (7 * m)) = c 1 := by
    have := star h (a := 12) (by norm_num) (hbig _ (by omega)) (by omega)
    rw [show 7 * m * 12 = 12 * (7 * m) by ring] at this
    revert this c12; cases c (12 * (7 * m)) <;> cases c 12 <;> cases c 1 <;> simp
  have c24 : c 24 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 2) (n₁ := 10) (x₁ := 24) (n₂ := 5) (x₂ := 4 * (7 * m))
      (n₃ := 7 * m - 15) (x₃ := 12 * (7 * m)) (by norm_num) (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · zify [show 15 ≤ 7 * m by omega]; ring
    · rw [hc, e2]
    · rw [h4k, e2]
    · rw [c12k, e2]
  have c24k : c (24 * (7 * m)) = c 1 := by
    have := star h (a := 24) (by norm_num) (hbig _ (by omega)) (by omega)
    rw [show 7 * m * 24 = 24 * (7 * m) by ring] at this
    revert this c24; cases c (24 * (7 * m)) <;> cases c 24 <;> cases c 1 <;> simp
  have c42 : c 42 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 2) (n₁ := 14) (x₁ := 42) (n₂ := 3 * m + 2) (x₂ := 3 * (7 * m))
      (n₃ := 4 * m - 16) (x₃ := 24 * (7 * m)) (by norm_num) (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · zify [show 16 ≤ 4 * m by omega]; ring
    · rw [hc, e2]
    · rw [h3k, e2]
    · rw [c24k, e2]
  have c7k : c (7 * (7 * m)) = c 1 := by
    have := star h (a := 7) (by norm_num) (hbig _ (by omega)) (by omega)
    rw [show 7 * m * 7 = 7 * (7 * m) by ring] at this
    revert this c7; cases c (7 * (7 * m)) <;> cases c 7 <;> cases c 1 <;> simp
  have c42k : c (42 * (7 * m)) = c 1 := by
    have := star h (a := 42) (by norm_num) (hbig _ (by omega)) (by omega)
    rw [show 7 * m * 42 = 42 * (7 * m) by ring] at this
    revert this c42; cases c (42 * (7 * m)) <;> cases c 42 <;> cases c 1 <;> simp
  have cq2 : c 49 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 2) (n₁ := 20) (x₁ := 49) (n₂ := 4 * m + 4) (x₂ := 7 * (7 * m))
      (n₃ := 3 * m - 24) (x₃ := 42 * (7 * m)) (by norm_num) (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · zify [show 24 ≤ 3 * m by omega]; ring
    · rw [hc, e2]
    · rw [c7k, e2]
    · rw [c42k, e2]
"""}
MMIN = {5: 30, 7: 72}  # smallest m for which the size inequalities hold

def gen(q):
    s=q-1; q2=q*q; D3=4*q-4; D6=2*q-4; D12=q-4
    lev3 = (q==7)
    sumargs = "A B r0 r1 r2 R m hmq" if lev3 else "A B r0 r1 R m hmq"
    c12 = (f"""  have c12m : c (12 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 12 * m) (d := 1) (D1 := {D12}) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
""" if lev3 else "")
    if lev3:
        up = f"""  have hup : m - A - B ≤ 4 * (m - R0) := by
    have : {q2} * (4 * R0) + {q2} * m ≤ {q2} * (4 * m) + {q2} * (A + B) := by
      rw [show {q2} * (4 * R0) = 4 * ({q2} * R0) by ring, ← hR0]
      have : 3 * A * m = 3 * (A * m) := by ring
      omega
    omega
"""
        split = "  obtain ⟨r0, r1, r2, hs1, hs2⟩ := split3_exists R (m - A - (B + R)) (by omega)\n"
        parts = f"[(A, {q2}), (B, {q} * m), (r0, 3 * m), (r1, 6 * m), (r2, 12 * m), ({s} * m, 3 * ({q} * m) ^ 2)]"
        pat = "rfl | rfl | rfl | rfl | rfl | rfl"
        rng = "    · exact ⟨by omega, hbig _ (by omega)⟩\n"*3
        e2l = "have e2' : ((4 * r0 + 2 * r1 + r2 : ℕ) : ℚ) = ((4 * R : ℕ) : ℚ) := by exact_mod_cast hs2"
        lem = f"""
theorem sum3_q{q} (A B r0 r1 r2 R m : ℚ) (hm : m ≠ 0)
    (h1 : 4 * r0 + 2 * r1 + r2 = 4 * R) (h2 : {q2} * R + 3 * A * m + {3*q} * B + {s} = {q2} * m) :
    A * (1 / {q2}) + (B * (1 / ({q} * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2 * (1 / (12 * m)) + ({s} * m) * (1 / (3 * ({q} * m) ^ 2)))))) = 1 / 3 := by
  have : A * (1 / {q2}) + (B * (1 / ({q} * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2 * (1 / (12 * m)) + ({s} * m) * (1 / (3 * ({q} * m) ^ 2)))))) =
      (12 * A * m + {12*q} * B + {q2} * (4 * r0 + 2 * r1 + r2) + {4*s}) / ({12*q2} * m) := by
    field_simp; ring
  rw [this, h1]
  have : 12 * A * m + {12*q} * B + {q2} * (4 * R) + {4*s} = 4 * ({q2} * m) := by
    linear_combination 4 * h2
  rw [this]; field_simp; ring
"""
    else:
        up = f"""  have hup : m - A - B ≤ 2 * (m - R0) := by
    have : {q2} * (2 * R0) ≤ {q2} * m + {q2} * (A + B) := by
      rw [show {q2} * (2 * R0) = 2 * ({q2} * R0) by ring, ← hR0]
      have : 3 * A * m = 3 * (A * m) := by ring
      omega
    omega
"""
        split = "  obtain ⟨r0, r1, hs1, hs2⟩ : ∃ r0 r1, r0 + r1 = R + (m - A - (B + R)) ∧ 2 * r0 + r1 = 2 * R :=\n    ⟨R - (m - A - (B + R)), 2 * (m - A - (B + R)), by omega, by omega⟩\n"
        parts = f"[(A, {q2}), (B, {q} * m), (r0, 3 * m), (r1, 6 * m), ({s} * m, 3 * ({q} * m) ^ 2)]"
        pat = "rfl | rfl | rfl | rfl | rfl"
        rng = "    · exact ⟨by omega, hbig _ (by omega)⟩\n"*2
        e2l = "have e2' : ((2 * r0 + r1 : ℕ) : ℚ) = ((2 * R : ℕ) : ℚ) := by exact_mod_cast hs2"
        lem = f"""
theorem sum3_q{q} (A B r0 r1 R m : ℚ) (hm : m ≠ 0)
    (h1 : 2 * r0 + r1 = 2 * R) (h2 : {q2} * R + 3 * A * m + {3*q} * B + {s} = {q2} * m) :
    A * (1 / {q2}) + (B * (1 / ({q} * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      ({s} * m) * (1 / (3 * ({q} * m) ^ 2))))) = 1 / 3 := by
  have : A * (1 / {q2}) + (B * (1 / ({q} * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      ({s} * m) * (1 / (3 * ({q} * m) ^ 2))))) =
      (6 * A * m + {6*q} * B + {q2} * (2 * r0 + r1) + {2*s}) / ({6*q2} * m) := by
    field_simp; ring
  rw [this, h1]
  have : 6 * A * m + {6*q} * B + {q2} * (2 * R) + {2*s} = 2 * ({q2} * m) := by
    linear_combination 2 * h2
  rw [this]; field_simp; ring
"""
    return lem + f"""
set_option maxHeartbeats 4000000 in
theorem lemma{q} {{c : ℕ → Bool}} {{m : ℕ}} (hm : {MMIN[q]} ≤ m) (hcop : Nat.Coprime {q} m)
    (h : NoSol c ({q} * m) (3 * ({q} * m) ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1) : False := by
  have hk : 2 ≤ {q} * m := by omega
  have hbig : ∀ x, x ≤ 50 * ({q} * m) → x ≤ 3 * ({q} * m) ^ 2 := by
    intro x hx
    have : 50 * ({q} * m) ≤ 3 * ({q} * m) ^ 2 := by nlinarith
    omega
{q2forcing[q]}  obtain ⟨ck, _, _, _, ck2⟩ := caseH_star hk h e2 e3 e4
  have c3m : c (3 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 3 * m) (d := 1) (D1 := {D3}) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  have c6m : c (6 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 6 * m) (d := 1) (D1 := {D6}) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
{c12}  obtain ⟨A, B, hA, hB, ⟨R0, hR0⟩⟩ := exists_AB {q} m {s} (by norm_num) hcop (by norm_num)
  rw [show ({q} : ℕ) ^ 2 = {q2} by norm_num] at hR0
  have hA1 : 1 ≤ A := by
    by_contra hA0
    have : A = 0 := by omega
    subst this
    omega
  have hAm : A * m ≤ {q-1} * m := Nat.mul_le_mul_right _ (by omega)
  have hAm1 : m ≤ A * m := Nat.le_mul_of_pos_left _ (by omega)
  have hAm2 : A * {MMIN[q]} ≤ A * m := Nat.mul_le_mul_left _ (by omega)
  have hlow : A + B + (m - R0) ≤ m := by
    have : {q2} * (A + B) ≤ {q2} * R0 := by
      rw [← hR0]; have : 3 * A * m = 3 * (A * m) := by ring
      omega
    omega
{up}  have hRid : {q2} * (m - R0) + (3 * A * m + 3 * {q} * B + {s}) = {q2} * m := by
    rw [hR0, ← Nat.mul_add, Nat.sub_add_cancel (by omega)]
  set R := m - R0 with hRdef
{split}  apply sol h 3 {parts} (by norm_num) (hbig _ (by omega))
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    omega
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with {pat}
    · exact ⟨by norm_num, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
{rng}    · exact ⟨Nat.one_le_iff_ne_zero.mpr (by positivity), le_rfl⟩
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have hmq : (m : ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
    have e1 : (({q2} * R + (3 * A * m + 3 * {q} * B + {s}) : ℕ) : ℚ) = (({q2} * m : ℕ) : ℚ) := by
      exact_mod_cast hRid
    {e2l}
    push_cast at e1 e2' ⊢
    have key := sum3_q{q} {sumargs} e2' (by linear_combination e1)
    linarith [key]
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with {pat} <;> dsimp only <;>
      exact bool_eq_of_ne (by assumption) e3
"""
HEADER = """import RecipRado.General.Small

/-! Case H for `k = 5 m` and `k = 7 m` (s = q - 1; levels 3m, 6m, and 12m for q = 7; for q = 7
the square 49 is forced by the chain 7, 12, 24, 42, 49).  Generated by code/gen_lean_q57.py.
Author: AI Assistant -/

namespace RecipRado.Gen
"""
open(sys.argv[1] if len(sys.argv) > 1 else '../lean/RecipRado/General/Small57.lean','w').write(HEADER+gen(5)+gen(7)+'\nend RecipRado.Gen\n')
