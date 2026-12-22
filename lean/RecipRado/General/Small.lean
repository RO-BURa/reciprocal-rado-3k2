import RecipRado.General.LemmaG

/-! Case H for `k = 11 m` and `k = 9 m` (with `gcd(q, m) = 1`, `m` large).  Author: AI Assistant -/

namespace RecipRado.Gen

theorem split3_exists (R E : ℕ) (hE : E ≤ 3 * R) :
    ∃ r0 r1 r2, r0 + r1 + r2 = R + E ∧ 4 * r0 + 2 * r1 + r2 = 4 * R := by
  have hb := Nat.mod_lt E (show 0 < 3 by norm_num)
  have hd := Nat.div_add_mod E 3
  set a := E / 3
  set b := E % 3
  interval_cases hbv : b
  · exact ⟨R - a, 0, 4 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 2, 4 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 1, 4 * a + 2, by omega, by omega⟩

theorem sum6_11 (A B r0 r1 r2 R m : ℚ) (hm : m ≠ 0)
    (h1 : 4 * r0 + 2 * r1 + r2 = 4 * R) (h2 : 121 * R + 3 * A * m + 33 * B + 8 = 121 * m) :
    A * (1 / 121) + (B * (1 / (11 * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2 * (1 / (12 * m)) + (8 * m) * (1 / (3 * (11 * m) ^ 2)))))) = 1 / 3 := by
  have : A * (1 / 121) + (B * (1 / (11 * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2 * (1 / (12 * m)) + (8 * m) * (1 / (3 * (11 * m) ^ 2)))))) =
      (12 * A * m + 132 * B + 121 * (4 * r0 + 2 * r1 + r2) + 32) / (1452 * m) := by
    field_simp; ring
  rw [this, h1]
  have : 12 * A * m + 132 * B + 121 * (4 * R) + 32 = 4 * (121 * m) := by linear_combination 4 * h2
  rw [this]; field_simp; ring

set_option maxHeartbeats 2000000 in
theorem lemma11 {c : ℕ → Bool} {m : ℕ} (hm : 455 ≤ m) (hcop : Nat.Coprime 11 m)
    (h : NoSol c (11 * m) (3 * (11 * m) ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1) : False := by
  have hk : 2 ≤ 11 * m := by omega
  have hbig : ∀ x, x ≤ 24 * (11 * m) → x ≤ 3 * (11 * m) ^ 2 := by
    intro x hx
    have : 24 * (11 * m) ≤ 3 * (11 * m) ^ 2 := by nlinarith
    omega
  obtain ⟨ck, _, _, _, ck2⟩ := caseH_star hk h e2 e3 e4
  have cq2 : c 121 ≠ c 1 :=
    red_engine hk h e2 e3 e4 (t := 121) (g := 11) (d := 11) (a := 12 * m) (j := 2) (by norm_num)
      (by ring) (by norm_num) (by norm_num) (hbig _ (by omega)) (by omega) (by omega)
  have c3m : c (3 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 3 * m) (d := 1) (D1 := 40) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  have c6m : c (6 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 6 * m) (d := 1) (D1 := 18) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  have c12m : c (12 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 12 * m) (d := 1) (D1 := 7) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  obtain ⟨A, B, hA, hB, ⟨R0, hR0⟩⟩ := exists_AB 11 m 8 (by norm_num) hcop (by norm_num)
  have hAm : A * m ≤ 10 * m := Nat.mul_le_mul_right _ (by omega)
  have hR0m : 4 * R0 ≤ m + A + B := by
    have : 121 * (4 * R0) ≤ 121 * (m + A + B) := by
      have e : 121 * (4 * R0) = 4 * (3 * A * m + 3 * 11 * B + 8) := by
        rw [show (11 : ℕ) ^ 2 = 121 by norm_num] at hR0; rw [hR0]; ring
      rw [e]
      have : 3 * A * m = 3 * (A * m) := by ring
      omega
    omega
  have hRid : 121 * (m - R0) + (3 * A * m + 33 * B + 8) = 121 * m := by
    have e : 3 * A * m + 33 * B + 8 = 121 * R0 := by
      rw [show (11 : ℕ) ^ 2 = 121 by norm_num] at hR0; linarith
    rw [e, ← Nat.mul_add, Nat.sub_add_cancel (by omega)]
  set R := m - R0 with hRdef
  have hcnt1 : A + B + R ≤ 3 * m := by omega
  obtain ⟨r0, r1, r2, hs1, hs2⟩ := split3_exists R (3 * m - (A + B + R)) (by omega)
  apply sol h 3 [(A, 121), (B, 11 * m), (r0, 3 * m), (r1, 6 * m), (r2, 12 * m),
      (8 * m, 3 * (11 * m) ^ 2)] (by norm_num) (hbig _ (by omega))
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    omega
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨by norm_num, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨Nat.one_le_iff_ne_zero.mpr (by positivity), le_rfl⟩
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have hmq : (m : ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
    have e1 : ((121 * R + (3 * A * m + 33 * B + 8) : ℕ) : ℚ) = ((121 * m : ℕ) : ℚ) := by
      exact_mod_cast hRid
    have e2' : ((4 * r0 + 2 * r1 + r2 : ℕ) : ℚ) = ((4 * R : ℕ) : ℚ) := by exact_mod_cast hs2
    push_cast at e1 e2' ⊢
    have key := sum6_11 A B r0 r1 r2 R m hmq e2' (by linear_combination e1)
    linarith [key]
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> dsimp only <;>
      exact bool_eq_of_ne (by assumption) e3

/-! q = 9: `1/3 = A/81 + B/(9m) + R/(3m) + (6m)/(3k²)`; a copy of `1/(3m)` may become
`2/(6m)`, `3/k`, `2/k + 2/(2k)`, `1/k + 4/(2k)` or `6/(2k)` (k = 9m). -/

theorem split9_exists (R E : ℕ) (hE : E ≤ 5 * R) :
    ∃ r0 r1 rk r2k, r0 + r1 + rk + r2k = R + E ∧ 6 * r0 + 3 * r1 + 2 * rk + r2k = 6 * R := by
  have hb := Nat.mod_lt E (show 0 < 5 by norm_num)
  have hd := Nat.div_add_mod E 5
  set a := E / 5
  set b := E % 5
  interval_cases hbv : b
  · exact ⟨R - a, 0, 0, 6 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 2, 0, 6 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 3, 6 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 2, 6 * a + 2, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 1, 6 * a + 4, by omega, by omega⟩

theorem sum9 (A B r0 r1 rk r2k R m : ℚ) (hm : m ≠ 0)
    (h1 : 6 * r0 + 3 * r1 + 2 * rk + r2k = 6 * R) (h2 : 81 * R + 3 * A * m + 27 * B + 6 = 81 * m) :
    A * (1 / 81) + ((B + rk) * (1 / (9 * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2k * (1 / (2 * (9 * m))) + (6 * m) * (1 / (3 * (9 * m) ^ 2)))))) = 1 / 3 := by
  have : A * (1 / 81) + ((B + rk) * (1 / (9 * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2k * (1 / (2 * (9 * m))) + (6 * m) * (1 / (3 * (9 * m) ^ 2)))))) =
      (2 * A * m + 18 * B + 9 * (6 * r0 + 3 * r1 + 2 * rk + r2k) + 4) / (162 * m) := by
    field_simp; ring
  rw [this, h1]
  have : 2 * A * m + 18 * B + 9 * (6 * R) + 4 = 54 * m := by linear_combination (2 / 3) * h2
  rw [this]; field_simp; ring

set_option maxHeartbeats 2000000 in
theorem lemma9 {c : ℕ → Bool} {m : ℕ} (hm : 14 ≤ m) (hcop : Nat.Coprime 9 m)
    (h : NoSol c (9 * m) (3 * (9 * m) ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1) : False := by
  have hk : 2 ≤ 9 * m := by omega
  have hbig : ∀ x, x ≤ 24 * (9 * m) → x ≤ 3 * (9 * m) ^ 2 := by
    intro x hx
    have : 24 * (9 * m) ≤ 3 * (9 * m) ^ 2 := by nlinarith
    omega
  obtain ⟨ck, c2k, _, _, ck2⟩ := caseH_star hk h e2 e3 e4
  have cq2 : c 81 ≠ c 1 :=
    red_engine hk h e2 e3 e4 (t := 81) (g := 27) (d := 3) (a := 4 * m) (j := 6) (by norm_num)
      (by ring) (by norm_num) (by norm_num) (hbig _ (by omega)) (by omega) (by omega)
  have c3m : c (3 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 3 * m) (d := 1) (D1 := 32) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  have c6m : c (6 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 6 * m) (d := 1) (D1 := 14) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  obtain ⟨A, B, hA, hB, ⟨R0, hR0⟩⟩ := exists_AB 9 m 6 (by norm_num) hcop (by norm_num)
  have hAm : A * m ≤ 8 * m := Nat.mul_le_mul_right _ (by omega)
  have hR0m : 2 * R0 ≤ m := by
    have : 81 * (2 * R0) ≤ 81 * m := by
      have e : 81 * (2 * R0) = 2 * (3 * A * m + 3 * 9 * B + 6) := by
        rw [show (9 : ℕ) ^ 2 = 81 by norm_num] at hR0; rw [hR0]; ring
      rw [e]
      have : 3 * A * m = 3 * (A * m) := by ring
      omega
    omega
  have hRid : 81 * (m - R0) + (3 * A * m + 27 * B + 6) = 81 * m := by
    have e : 3 * A * m + 27 * B + 6 = 81 * R0 := by
      rw [show (9 : ℕ) ^ 2 = 81 by norm_num] at hR0; linarith
    rw [e, ← Nat.mul_add, Nat.sub_add_cancel (by omega)]
  set R := m - R0 with hRdef
  have hcnt1 : A + B + R ≤ 3 * m := by omega
  obtain ⟨r0, r1, rk, r2k, hs1, hs2⟩ := split9_exists R (3 * m - (A + B + R)) (by omega)
  apply sol h 3 [(A, 81), (B + rk, 9 * m), (r0, 3 * m), (r1, 6 * m), (r2k, 2 * (9 * m)),
      (6 * m, 3 * (9 * m) ^ 2)] (by norm_num) (hbig _ (by omega))
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    omega
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨by norm_num, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨Nat.one_le_iff_ne_zero.mpr (by positivity), le_rfl⟩
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have hmq : (m : ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
    have e1 : ((81 * R + (3 * A * m + 27 * B + 6) : ℕ) : ℚ) = ((81 * m : ℕ) : ℚ) := by
      exact_mod_cast hRid
    have e2' : ((6 * r0 + 3 * r1 + 2 * rk + r2k : ℕ) : ℚ) = ((6 * R : ℕ) : ℚ) := by
      exact_mod_cast hs2
    push_cast at e1 e2' ⊢
    have key := sum9 A B r0 r1 rk r2k R m hmq e2' (by linear_combination e1)
    linarith [key]
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> dsimp only <;>
      exact bool_eq_of_ne (by assumption) e3

end RecipRado.Gen
