import RecipRado.General.Frame

/-! Case iv of the reduction: `1, 2, 3, 4` all of one colour is impossible for odd `k ≥ 5`.
Ladder identities with `p = 2u`:
  1/(2u) = 1/(3u) + (k-1)/(6u(k-1)),  1/(3u) = 1/(4u) + (k-1)/(12u(k-1)),
  1/(6u) = (k-2)/(6u(k-1)) + 2/(12u(k-1)),
  1/(8u) = ((k-3)/2)/(6u(k-1)) + ((k+3)/2)/(12u(k-1)),
and the closing identity 1 = (8u-k)/(4u) + (2k-8u)/(8u) for 4u < k < 8u.
Author: AI Assistant -/

namespace RecipRado.Gen

theorem ladder_step {c : ℕ → Bool} {K : ℕ} (h : NoSol c (2 * K + 5) (3 * (2 * K + 5) ^ 2))
    {u : ℕ} (hu : 1 ≤ u) (h4 : 4 * u ≤ 2 * K + 5)
    (h2 : c (2 * u) = c 1) (h3 : c (3 * u) = c 1) (h4' : c (4 * u) = c 1) :
    c (6 * u) = c 1 ∧ c (8 * u) = c 1 := by
  have hA1 : 1 ≤ 6 * u * (2 * K + 4) := by nlinarith
  have hAN : 6 * u * (2 * K + 4) ≤ 3 * (2 * K + 5) ^ 2 := by nlinarith
  have hBN : 12 * u * (2 * K + 4) ≤ 3 * (2 * K + 5) ^ 2 := by nlinarith
  have hB1 : 1 ≤ 12 * u * (2 * K + 4) := by nlinarith
  have huq : (u : ℚ) ≠ 0 := by exact_mod_cast (by omega : u ≠ 0)
  have hKq : (2 * (K : ℚ) + 4) ≠ 0 := by positivity
  have small : ∀ x, x ≤ 8 * u → x ≤ 3 * (2 * K + 5) ^ 2 := by
    intro x hx; nlinarith
  have cA : c (6 * u * (2 * K + 4)) ≠ c 1 := by
    intro hc
    apply sol2 h (y := 2 * u) (n₁ := 1) (x₁ := 3 * u) (n₂ := 2 * K + 4)
      (x₂ := 6 * u * (2 * K + 4))
      (by omega) (small _ (by omega)) (by omega) (small _ (by omega)) hA1 hAN (by omega)
    · push_cast; field_simp; ring
    · rw [h3, h2]
    · rw [hc, h2]
  have cB : c (12 * u * (2 * K + 4)) ≠ c 1 := by
    intro hc
    apply sol2 h (y := 3 * u) (n₁ := 1) (x₁ := 4 * u) (n₂ := 2 * K + 4)
      (x₂ := 12 * u * (2 * K + 4))
      (by omega) (small _ (by omega)) (by omega) (small _ (by omega)) hB1 hBN (by omega)
    · push_cast; field_simp; ring
    · rw [h4', h3]
    · rw [hc, h3]
  have cAB : c (12 * u * (2 * K + 4)) = c (6 * u * (2 * K + 4)) := by
    revert cA cB
    cases c (12 * u * (2 * K + 4)) <;> cases c (6 * u * (2 * K + 4)) <;> cases c 1 <;> simp
  constructor
  · by_contra h6
    have h6' : c (6 * u) = c (6 * u * (2 * K + 4)) := by
      revert h6 cA; cases c (6 * u) <;> cases c (6 * u * (2 * K + 4)) <;> cases c 1 <;> simp
    apply sol2 h (y := 6 * u) (n₁ := 2 * K + 3) (x₁ := 6 * u * (2 * K + 4)) (n₂ := 2)
      (x₂ := 12 * u * (2 * K + 4)) (by omega) (small _ (by omega)) hA1 hAN hB1 hBN (by omega)
    · push_cast; field_simp; ring
    · exact h6'.symm
    · rw [cAB, h6']
  · by_contra h8
    have h8' : c (8 * u) = c (6 * u * (2 * K + 4)) := by
      revert h8 cA; cases c (8 * u) <;> cases c (6 * u * (2 * K + 4)) <;> cases c 1 <;> simp
    apply sol2 h (y := 8 * u) (n₁ := K + 1) (x₁ := 6 * u * (2 * K + 4)) (n₂ := K + 4)
      (x₂ := 12 * u * (2 * K + 4)) (by omega) (small _ le_rfl) hA1 hAN hB1 hBN (by omega)
    · push_cast; field_simp; ring
    · exact h8'.symm
    · rw [cAB, h8']

theorem ladder_inv {c : ℕ → Bool} {K : ℕ} (h : NoSol c (2 * K + 5) (3 * (2 * K + 5) ^ 2))
    (h2 : c 2 = c 1) (h3 : c 3 = c 1) (h4 : c 4 = c 1) :
    ∀ j, 4 * 2 ^ j ≤ 2 * K + 5 →
      c (2 * 2 ^ j) = c 1 ∧ c (3 * 2 ^ j) = c 1 ∧ c (4 * 2 ^ j) = c 1 := by
  intro j
  induction j with
  | zero => intro _; simp [h2, h3, h4]
  | succ j ih =>
    intro hj
    have hj' : 4 * 2 ^ j ≤ 2 * K + 5 := by
      have : 2 ^ j ≤ 2 ^ (j + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
      omega
    obtain ⟨a, b, d⟩ := ih hj'
    obtain ⟨e, f⟩ := ladder_step h (Nat.one_le_two_pow) hj' a b d
    refine ⟨?_, ?_, ?_⟩
    · rw [pow_succ, show 2 * (2 ^ j * 2) = 4 * 2 ^ j by ring]; exact d
    · rw [pow_succ, show 3 * (2 ^ j * 2) = 6 * 2 ^ j by ring]; exact e
    · rw [pow_succ, show 4 * (2 ^ j * 2) = 8 * 2 ^ j by ring]; exact f

/-- Case iv: for odd `k ≥ 5`, `1,2,3,4` cannot all have the same colour. -/
theorem ladder {c : ℕ → Bool} {K : ℕ} (h : NoSol c (2 * K + 5) (3 * (2 * K + 5) ^ 2))
    (h2 : c 2 = c 1) (h3 : c 3 = c 1) (h4 : c 4 = c 1) : False := by
  set k := 2 * K + 5 with hk
  set L := Nat.log 2 k with hL
  have hL2 : 2 ≤ L := by
    rw [hL]; apply Nat.le_log_of_pow_le (by norm_num); simp; omega
  have hlo : 2 ^ L ≤ k := Nat.pow_log_le_self 2 (by omega)
  have hhi : k < 2 ^ (L + 1) := Nat.lt_pow_succ_log_self (by norm_num) k
  obtain ⟨j, hj⟩ : ∃ j, L = j + 2 := ⟨L - 2, by omega⟩
  set u := 2 ^ j with hu
  have h4u : 4 * u = 2 ^ L := by rw [hj, pow_add]; ring
  have h8u : 8 * u = 2 ^ (L + 1) := by rw [hj, pow_add, pow_add]; ring
  have hu1 : 1 ≤ u := Nat.one_le_two_pow
  obtain ⟨_, _, c4u⟩ := ladder_inv h h2 h3 h4 j (by omega)
  obtain ⟨_, c8u⟩ := ladder_step h hu1 (by omega) (ladder_inv h h2 h3 h4 j (by omega)).1
    (ladder_inv h h2 h3 h4 j (by omega)).2.1 c4u
  -- k odd, so 4u < k < 8u
  have hodd : 4 * u ≠ k := by omega
  have hlt : 4 * u < k := lt_of_le_of_ne (by omega) hodd
  have hN : 8 * u ≤ 3 * k ^ 2 := by nlinarith
  apply sol2 h (y := 1) (n₁ := 8 * u - k) (x₁ := 4 * u) (n₂ := 2 * k - 8 * u) (x₂ := 8 * u)
    le_rfl (by nlinarith) (by omega) (by omega) (by omega) hN (by omega)
  · have e1 : ((8 * u - k : ℕ) : ℚ) = 8 * u - k := by rw [Nat.cast_sub (by omega)]; push_cast; ring
    have e2 : ((2 * k - 8 * u : ℕ) : ℚ) = 2 * k - 8 * u := by
      rw [Nat.cast_sub (by omega)]; push_cast; ring
    have huq : (u : ℚ) ≠ 0 := by exact_mod_cast (by omega : u ≠ 0)
    rw [e1, e2]; push_cast; field_simp; ring
  · exact c4u
  · exact c8u

end RecipRado.Gen
