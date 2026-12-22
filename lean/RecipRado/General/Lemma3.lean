import RecipRado.General.Fam3m

/-! Case H for `k = 3m` with `3 ∤ m` (m odd, m ≥ 2000).  Author: AI Assistant -/

namespace RecipRado.Gen

set_option maxHeartbeats 4000000 in
theorem lemma3 {c : ℕ → Bool} {m : ℕ} (hm : 2000 ≤ m) (hodd : m % 2 = 1) (h3 : m % 3 ≠ 0)
    (h : NoSol c (3 * m) (3 * (3 * m) ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1) : False := by
  have hk : 2 ≤ 3 * m := by omega
  have hbig : ∀ x, x ≤ 2000 * (3 * m) → x ≤ 3 * (3 * m) ^ 2 := by
    intro x hx
    have : 2000 * (3 * m) ≤ 3 * (3 * m) ^ 2 := by nlinarith
    omega
  obtain ⟨ck, c2k, h3k, _, ck2⟩ := caseH_star hk h e2 e3 e4
  have c9 : c 9 ≠ c 1 :=
    red_engine hk h e2 e3 e4 (t := 9) (g := 9) (d := 1) (a := 4 * m) (j := 2) (by norm_num)
      (by ring) (by norm_num) le_rfl (hbig _ (by omega)) (by omega) (by omega)
  have c9k : c (9 * (3 * m)) = c 1 := by
    have := star h (a := 9) (by norm_num) (hbig _ (by omega)) (by omega)
    rw [show 3 * m * 9 = 9 * (3 * m) by ring] at this
    revert this c9; cases c (9 * (3 * m)) <;> cases c 9 <;> cases c 1 <;> simp
  have c27 : c 27 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 1) (n₁ := 20) (x₁ := 27) (n₂ := 2 * m + 10) (x₂ := 3 * (3 * m))
      (n₃ := m - 30) (x₃ := 9 * (3 * m)) le_rfl (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · zify [show 30 ≤ m by omega]; ring
    · exact hc
    · exact h3k
    · exact c9k
  have c54 : c 54 ≠ c 1 := by
    intro hc
    apply sol3n h (y := 1) (n₁ := 40) (x₁ := 54) (n₂ := 2 * m + 20) (x₂ := 3 * (3 * m))
      (n₃ := m - 60) (x₃ := 9 * (3 * m)) le_rfl (hbig _ (by omega)) (by norm_num)
      (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega) (hbig _ (by omega)) (by omega)
    · zify [show 60 ≤ m by omega]; ring
    · exact hc
    · exact h3k
    · exact c9k
  have cm : c m ≠ c 1 := by
    have := force_t hk h e2 e3 e4 (t := m) (g := m) (d := 1) (D1 := 32) (by ring) (by ring)
      (by omega) le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
    exact this
  have c2m : c (2 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 2 * m) (d := 1) (D1 := 14) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  have c4m : c (4 * m) ≠ c 1 :=
    force_t hk h e2 e3 e4 (g := 4 * m) (d := 1) (D1 := 5) (by ring) (by ring) (by omega)
      le_rfl (by norm_num) (hbig _ (by omega)) (by nlinarith)
  have c6m : c (6 * m) ≠ c 1 := by rw [show 6 * m = 2 * (3 * m) by ring]; exact c2k
  exact fam3m_final hm hodd h3 h (bool_eq_of_ne c27 e3) (bool_eq_of_ne c54 e3)
    (by rw [one_mul]; exact bool_eq_of_ne cm e3) (bool_eq_of_ne c2m e3) (bool_eq_of_ne ck e3)
    (bool_eq_of_ne c4m e3) (bool_eq_of_ne c6m e3) (bool_eq_of_ne ck2 e3)

end RecipRado.Gen
