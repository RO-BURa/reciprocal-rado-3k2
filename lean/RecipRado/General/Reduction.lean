import RecipRado.General.Ladder
import RecipRado.General.Red1
import RecipRado.General.Red3

/-! Reduction theorem: for odd `k ≥ 49`, a colouring of `[1,3k²]` without monochromatic
solutions has `1, 2` of one colour and `3, 4` of the other (case H).  Author: AI Assistant (threshold lowered from 5001 to 49 by regenerating Red1/Red3) -/

namespace RecipRado.Gen

theorem reduce_true {c : ℕ → Bool} {k : ℕ} (hk : 49 ≤ k) (hodd : k % 2 = 1)
    (h : NoSol c k (3 * k ^ 2)) (e1 : c 1 = true) :
    c 2 = true ∧ c 3 = false ∧ c 4 = false := by
  obtain ⟨K, hK⟩ : ∃ K, k = 2 * K + 5 := ⟨(k - 5) / 2, by omega⟩
  have hlad : ¬ (c 2 = c 1 ∧ c 3 = c 1 ∧ c 4 = c 1) := by
    rintro ⟨a, b, d⟩; subst hK; exact ladder h a b d
  rcases Nat.lt_or_ge (k % 4) 2 with hm | hm
  · -- k ≡ 1 mod 4
    obtain ⟨s, hs⟩ : ∃ s, k = 4 * (s + 12) + 1 := ⟨(k - 49) / 4, by omega⟩
    subst hs
    cases e2 : c 2
    · exact (Red1.case_iii h e1 e2).elim
    cases e3 : c 3 <;> cases e4 : c 4
    · exact ⟨rfl, rfl, rfl⟩
    · exact (Red1.case_ib h e1 e2 e3 e4).elim
    · exact (Red1.case_ii h e1 e2 e3 e4).elim
    · exact (hlad ⟨by rw [e2, e1], by rw [e3, e1], by rw [e4, e1]⟩).elim
  · obtain ⟨s, hs⟩ : ∃ s, k = 4 * (s + 8) + 3 := ⟨(k - 35) / 4, by omega⟩
    subst hs
    cases e2 : c 2
    · exact (Red3.case_iii h e1 e2).elim
    cases e3 : c 3 <;> cases e4 : c 4
    · exact ⟨rfl, rfl, rfl⟩
    · exact (Red3.case_ib h e1 e2 e3 e4).elim
    · exact (Red3.case_ii h e1 e2 e3 e4).elim
    · exact (hlad ⟨by rw [e2, e1], by rw [e3, e1], by rw [e4, e1]⟩).elim

/-- Reduction theorem (colour-free form). -/
theorem reduce {c : ℕ → Bool} {k : ℕ} (hk : 49 ≤ k) (hodd : k % 2 = 1)
    (h : NoSol c k (3 * k ^ 2)) : c 2 = c 1 ∧ c 3 ≠ c 1 ∧ c 4 ≠ c 1 := by
  cases e1 : c 1
  · have h' := h.neg
    have e1' : (fun x => !c x) 1 = true := by simp [e1]
    obtain ⟨a, b, d⟩ := reduce_true hk hodd h' e1'
    simp at a b d
    simp [a, b, d]
  · obtain ⟨a, b, d⟩ := reduce_true hk hodd h e1
    simp [a, b, d]

end RecipRado.Gen
