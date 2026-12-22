import RecipRado.General.Frame

/-! Tools for case H (`1, 2` of colour `r`, `3, 4` of the other colour).  Author: AI Assistant -/

namespace RecipRado.Gen

/-- Colours fixed by (★) in case H. -/
theorem caseH_star {c : ℕ → Bool} {k : ℕ} (hk : 2 ≤ k) (h : NoSol c k (3 * k ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1) :
    c k ≠ c 1 ∧ c (2 * k) ≠ c 1 ∧ c (3 * k) = c 1 ∧ c (4 * k) = c 1 ∧ c (3 * k ^ 2) ≠ c 1 := by
  have s1 := star h (a := 1) le_rfl (by nlinarith) (by omega)
  have s2 := star h (a := 2) (by norm_num) (by nlinarith) (by omega)
  have s3 := star h (a := 3) (by norm_num) (by nlinarith) (by omega)
  have s4 := star h (a := 4) (by norm_num) (by nlinarith) (by omega)
  have s5 := star h (a := 3 * k) (by omega) (by nlinarith) (by omega)
  simp only [mul_one] at s1
  rw [mul_comm] at s2 s3 s4
  have h3k : c (3 * k) = c 1 := by
    revert s3 e3; cases c (3 * k) <;> cases c 3 <;> cases c 1 <;> simp
  refine ⟨s1, ?_, h3k, ?_, ?_⟩
  · rw [e2] at s2; exact s2
  · revert s4 e4; cases c (4 * k) <;> cases c 4 <;> cases c 1 <;> simp
  · have : k * (3 * k) = 3 * k ^ 2 := by ring
    rw [this, h3k] at s5; exact s5

/-- Red engine.  With `t = d g`, `12 k = a g`, `α = d j`, `w = a j` and
`2k + 4α ≤ w ≤ 3k + 3α`, the identity
`1/2 = α/t + (3k+3α-w)/(3k) + (w-2k-4α)/(4k)` shows `t` cannot have colour `c 1`. -/
theorem red_engine {c : ℕ → Bool} {k : ℕ} (hk : 2 ≤ k) (h : NoSol c k (3 * k ^ 2))
    (e2 : c 2 = c 1) (e3 : c 3 ≠ c 1) (e4 : c 4 ≠ c 1)
    {t g d a j : ℕ} (ht : t = d * g) (ha : 12 * k = a * g) (hg : 1 ≤ g) (hd : 1 ≤ d)
    (htN : t ≤ 3 * k ^ 2)
    (hlo : 2 * k + 4 * (d * j) ≤ a * j) (hhi : a * j ≤ 3 * k + 3 * (d * j)) :
    c t ≠ c 1 := by
  intro hct
  obtain ⟨_, _, h3k, h4k, _⟩ := caseH_star hk h e2 e3 e4
  have ht1 : 1 ≤ t := by rw [ht]; exact Nat.mul_le_mul hd hg
  apply sol3n h (y := 2) (n₁ := d * j) (x₁ := t) (n₂ := 3 * k + 3 * (d * j) - a * j)
    (x₂ := 3 * k) (n₃ := a * j - (2 * k + 4 * (d * j))) (x₃ := 4 * k)
    (by norm_num) (by nlinarith) ht1 htN (by omega) (by nlinarith) (by omega) (by nlinarith)
    (by omega)
  · -- cross-multiplied identity
    have e1 : 3 * k + 3 * (d * j) - a * j + a * j = 3 * k + 3 * (d * j) := Nat.sub_add_cancel hhi
    have e2' : a * j - (2 * k + 4 * (d * j)) + (2 * k + 4 * (d * j)) = a * j :=
      Nat.sub_add_cancel hlo
    set P := 3 * k + 3 * (d * j) - a * j
    set Q := a * j - (2 * k + 4 * (d * j))
    subst ht
    -- multiply out: work in ℤ
    have key : ((d * j * (3 * k) * (4 * k) + P * (d * g) * (4 * k) + Q * (d * g) * (3 * k)) * 2 : ℤ)
        = (d * g) * (3 * k) * (4 * k) := by
      have hP : (P : ℤ) = 3 * k + 3 * (d * j) - a * j := by omega
      have hQ : (Q : ℤ) = a * j - (2 * k + 4 * (d * j)) := by omega
      have ha' : (12 * k : ℤ) = a * g := by exact_mod_cast ha
      rw [hP, hQ]
      have : (a : ℤ) * j * (d * g) = 12 * k * (d * j) := by rw [ha']; ring
      nlinarith [this]
    exact_mod_cast key
  · exact e2.symm ▸ hct
  · rw [h3k, e2]
  · rw [h4k, e2]

end RecipRado.Gen
