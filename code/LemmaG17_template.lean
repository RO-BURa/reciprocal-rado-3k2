import RecipRado.General.CaseH
import RecipRado.General.ModAux

/-! Lemma G: `k = q m`, `gcd(q,m) = 1`, `q ≥ 17`, `m > q`: case H is impossible.
Final identity (s = q - 3):
  1/3 = A/q² + B/k + R/(3m) + (s m)/(3k²),  with  R/(3m) split over 3m, 6m, 12m, 24m.
Author: AI Assistant -/

namespace RecipRado.Gen

theorem exists_j (L H D1 D2 : ℕ) (hD1 : 0 < D1) (h : (L + D1) * D2 ≤ H * D1) :
    ∃ j, L ≤ D1 * j ∧ D2 * j ≤ H := by
  refine ⟨(L + D1 - 1) / D1, ?_, ?_⟩
  · have := Nat.div_add_mod (L + D1 - 1) D1
    have := Nat.mod_lt (L + D1 - 1) hD1
    omega
  · have h1 : D1 * ((L + D1 - 1) / D1) ≤ L + D1 - 1 := Nat.mul_div_le _ _
    have h2 : D1 * ((L + D1 - 1) / D1) * D2 ≤ (L + D1) * D2 :=
      Nat.mul_le_mul_right _ (by omega)
    have h3 : D1 * (D2 * ((L + D1 - 1) / D1)) ≤ D1 * H := by nlinarith
    exact Nat.le_of_mul_le_mul_left h3 hD1

/-- Forcing a value blue with the red engine, via an explicit `(g, d, D1)`. -/
theorem force_t {c : ℕ → Bool} {k : ℕ} (hk : 2 ≤ k) (h : NoSol c k (3 * k ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1)
    {t g d D1 : ℕ} (ht : t = d * g) (ha : 12 * k = (D1 + 4 * d) * g) (hg : 1 ≤ g) (hd : 1 ≤ d)
    (hD1 : 1 ≤ D1) (htN : t ≤ 3 * k ^ 2) (hint : (2 * k + D1) * (D1 + d) ≤ 3 * k * D1) :
    c t ≠ c 1 := by
  obtain ⟨j, hj1, hj2⟩ := exists_j (2 * k) (3 * k) D1 (D1 + d) hD1 hint
  apply red_engine hk h e2 e3 e4 ht ha hg hd htN (j := j)
  · have : (D1 + 4 * d) * j = D1 * j + 4 * (d * j) := by ring
    omega
  · have : (D1 + 4 * d) * j = (D1 + d) * j + 3 * (d * j) := by ring
    omega

/-- Splitting `R` copies of `1/(3m)` over `3m, 6m, 12m, 24m` to add `E ≤ 7R` terms. -/
theorem split_exists (R E : ℕ) (hE : E ≤ 7 * R) :
    ∃ r0 r1 r2 r3, r0 + r1 + r2 + r3 = R + E ∧ 8 * r0 + 4 * r1 + 2 * r2 + r3 = 8 * R := by
  have hb := Nat.mod_lt E (show 0 < 7 by norm_num)
  have hd := Nat.div_add_mod E 7
  set a := E / 7
  set b := E % 7
  interval_cases hbv : b
  · exact ⟨R - a, 0, 0, 8 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 2, 0, 8 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 1, 2, 8 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 4, 8 * a, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 3, 8 * a + 2, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 2, 8 * a + 4, by omega, by omega⟩
  · exact ⟨R - a - 1, 0, 1, 8 * a + 6, by omega, by omega⟩

theorem bool_eq_of_ne {x y z : Bool} (h1 : x ≠ z) (h2 : y ≠ z) : x = y := by
  revert h1 h2; cases x <;> cases y <;> cases z <;> simp

theorem sum7 (A B r0 r1 r2 r3 R S q m : ℚ) (hq : q ≠ 0) (hm : m ≠ 0)
    (h1 : 8 * r0 + 4 * r1 + 2 * r2 + r3 = 8 * R)
    (h2 : q ^ 2 * R + 3 * A * m + 3 * q * B + S = q ^ 2 * m) :
    A * (1 / q ^ 2) + (B * (1 / (q * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2 * (1 / (12 * m)) + (r3 * (1 / (24 * m)) + (S * m) * (1 / (3 * (q * m) ^ 2))))))) =
      1 / 3 := by
  have : A * (1 / q ^ 2) + (B * (1 / (q * m)) + (r0 * (1 / (3 * m)) + (r1 * (1 / (6 * m)) +
      (r2 * (1 / (12 * m)) + (r3 * (1 / (24 * m)) + (S * m) * (1 / (3 * (q * m) ^ 2))))))) =
      (24 * A * m + 24 * q * B + q ^ 2 * (8 * r0 + 4 * r1 + 2 * r2 + r3) + 8 * S) /
        (24 * q ^ 2 * m) := by
    field_simp; ring
  rw [this, h1]
  have : 24 * A * m + 24 * q * B + q ^ 2 * (8 * R) + 8 * S = 8 * (q ^ 2 * m) := by
    linear_combination 8 * h2
  rw [this]; field_simp; ring

set_option maxHeartbeats 2000000 in
theorem lemmaG {c : ℕ → Bool} {q m : ℕ} (hq : 17 ≤ q) (hm : q < m) (hcop : Nat.Coprime q m)
    (h : NoSol c (q * m) (3 * (q * m) ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1) : False := by
  obtain ⟨f, hf⟩ : ∃ f, q = f + 17 := ⟨q - 17, by omega⟩
  obtain ⟨e, he⟩ : ∃ e, m = f + e + 18 := ⟨m - f - 18, by omega⟩
  have hk : 2 ≤ q * m := by nlinarith
  have hqm : 24 ≤ q * m := by nlinarith
  have hbig : ∀ x, x ≤ 24 * (q * m) → x ≤ 3 * (q * m) ^ 2 := by
    intro x hx
    have : 24 * (q * m) ≤ 3 * (q * m) ^ 2 := by nlinarith
    omega
  obtain ⟨ck, _, _, _, ck2⟩ := caseH_star hk h e2 e3 e4
  have cq2 : c (q ^ 2) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := q) (d := q) (D1 := 8 * f + 12 * e + 148) (by ring) (by subst hf he; ring)
      (by omega) (by omega) (by omega) (hbig _ (by nlinarith))
      (Nat.le.intro (k := 6 * f ^ 3 + 18 * f ^ 2 * e + 252 * f ^ 2 + 12 * f * e ^ 2 + 432 * f * e + 3174 * f + 60 * e ^ 2 + 1854 * e + 10464) (by subst hf he; ring))
  have c3m : c (3 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 3 * m) (d := 1) (D1 := 4 * f + 64) (by ring) (by subst hf he; ring)
      (by omega) le_rfl (by omega) (hbig _ (by nlinarith))
      (Nat.le.intro (k := 4 * f ^ 3 + 4 * f ^ 2 * e + 186 * f ^ 2 + 130 * f * e + 2878 * f + 1054 * e + 14812) (by subst hf he; ring))
  have c6m : c (6 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 6 * m) (d := 1) (D1 := 2 * f + 30) (by ring) (by subst hf he; ring)
      (by omega) le_rfl (by omega) (hbig _ (by nlinarith))
      (Nat.le.intro (k := 2 * f ^ 3 + 2 * f ^ 2 * e + 94 * f ^ 2 + 62 * f * e + 1470 * f + 476 * e + 7638) (by subst hf he; ring))
  have c12m : c (12 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 12 * m) (d := 1) (D1 := 1 * f + 13) (by ring) (by subst hf he; ring)
      (by omega) le_rfl (by omega) (hbig _ (by nlinarith))
      (Nat.le.intro (k := 1 * f ^ 3 + 1 * f ^ 2 * e + 45 * f ^ 2 + 28 * f * e + 664 * f + 187 * e + 3184) (by subst hf he; ring))
  have c24m : c (24 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 12 * m) (d := 2) (D1 := 1 * f + 9) (by ring) (by subst hf he; ring)
      (by omega) (by norm_num) (by omega) (hbig _ (by nlinarith))
      (Nat.le.intro (k := 1 * f ^ 3 + 1 * f ^ 2 * e + 39 * f ^ 2 + 22 * f * e + 461 * f + 85 * e + 1431) (by subst hf he; ring))
  -- the identity
  have hg3 : Nat.gcd 3 (q ^ 2) ∣ f + 14 := by
    by_cases h3 : 3 ∣ q
    · exact dvd_trans (Nat.gcd_dvd_left 3 (q ^ 2)) (by omega)
    · have hc : Nat.Coprime 3 q := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
      have : Nat.gcd 3 (q ^ 2) = 1 := Nat.Coprime.pow_right 2 hc
      rw [this]; exact one_dvd _
  obtain ⟨A, B, hA, hB, ⟨R0, hR0⟩⟩ := exists_AB q m (f + 14) (by omega) hcop hg3
  have hAm : A * m ≤ (f + 16) * m := Nat.mul_le_mul_right _ (by omega)
  have hBq : q * B ≤ q * (f + 16) := Nat.mul_le_mul_left _ (by omega)
  have hR0m : 8 * R0 + 3 * m ≤ 8 * m := by
    have h1 : q ^ 2 * (8 * R0) ≤ 8 * (3 * ((f + 16) * m) + 3 * (q * (f + 16)) + (f + 14)) := by
      have : q ^ 2 * (8 * R0) = 8 * (3 * (A * m) + 3 * (q * B) + (f + 14)) := by
        rw [show q ^ 2 * (8 * R0) = 8 * (q ^ 2 * R0) by ring, ← hR0]; ring
      omega
    have h2 : 8 * (3 * ((f + 16) * m) + 3 * (q * (f + 16)) + (f + 14)) ≤ q ^ 2 * (5 * m) :=
      Nat.le.intro (k := 5 * f ^ 3 + 5 * f ^ 2 * e + 212 * f ^ 2 + 146 * f * e + 2889 * f + 1061 * e + 12458) (by subst hf he; ring)
    have : 8 * R0 ≤ 5 * m := Nat.le_of_mul_le_mul_left (le_trans h1 h2) (by positivity)
    omega
  have hRid : q ^ 2 * (m - R0) + (3 * A * m + 3 * q * B + (f + 14)) = q ^ 2 * m := by
    rw [hR0, ← Nat.mul_add, Nat.sub_add_cancel (by omega)]
  set R := m - R0 with hRdef
  have hcnt1 : A + B + R ≤ 3 * m := by omega
  obtain ⟨r0, r1, r2, r3, hs1, hs2⟩ := split_exists R (3 * m - (A + B + R)) (by omega)
  apply sol h 3 [(A, q ^ 2), (B, q * m), (r0, 3 * m), (r1, 6 * m), (r2, 12 * m), (r3, 24 * m),
      ((f + 14) * m, 3 * (q * m) ^ 2)] (by norm_num) (hbig _ (by omega))
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have : (f + 14) * m + 3 * m = q * m := by subst hf; ring
    omega
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨Nat.one_le_iff_ne_zero.mpr (by positivity), hbig _ (by nlinarith)⟩
    · exact ⟨by omega, hbig _ (by omega)⟩
    · exact ⟨by omega, hbig _ (by nlinarith)⟩
    · exact ⟨by omega, hbig _ (by nlinarith)⟩
    · exact ⟨by omega, hbig _ (by nlinarith)⟩
    · exact ⟨by omega, hbig _ (by nlinarith)⟩
    · exact ⟨Nat.one_le_iff_ne_zero.mpr (by positivity), le_rfl⟩
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have hmq : (m : ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
    have hqq : (q : ℚ) ≠ 0 := by exact_mod_cast (show q ≠ 0 by omega)
    have e1 : ((q ^ 2 * R + (3 * A * m + 3 * q * B + (f + 14)) : ℕ) : ℚ) = ((q ^ 2 * m : ℕ) : ℚ) := by
      exact_mod_cast hRid
    have e2' : ((8 * r0 + 4 * r1 + 2 * r2 + r3 : ℕ) : ℚ) = ((8 * R : ℕ) : ℚ) := by
      exact_mod_cast hs2
    push_cast at e1 e2' ⊢
    have key := sum7 A B r0 r1 r2 r3 R ((f : ℚ) + 14) q m hqq hmq e2' (by linear_combination e1)
    linarith [key]
  · intro p hp
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> dsimp only <;>
      exact bool_eq_of_ne (by assumption) e3

end RecipRado.Gen
