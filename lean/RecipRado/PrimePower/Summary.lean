import RecipRado.PrimePower.Final
import RecipRado.PrimePower.LowerPP

/-! Summary for odd prime powers `k = p^m`: `3k² + 3 ≤ f₂(k) ≤ 3k² + 3k`
(`p ≥ 5`, `m ≥ 1`), and `3k² + 4 ≤ f₂(k) ≤ 3k² + 3k` for `k = 3^m`, `m ≥ 2`.
Author: AI Assistant -/

namespace RecipRado.PP
open RecipRado

theorem f2_pp_bounds (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m) :
    ¬ Forces (p ^ m) (3 * (p ^ m) ^ 2 + 2) ∧ Forces (p ^ m) (3 * (p ^ m) ^ 2 + 3 * p ^ m) := by
  refine ⟨lower_pp_ge5 p m hp hp5 hm, f2_odd_upper_linear _ ?_ ?_⟩
  · exact le_trans hp5 (Nat.le_self_pow (by omega) p)
  · exact Nat.odd_iff.mp ((hp.odd_of_ne_two (by omega)).pow)

theorem f2_pp3_bounds (m : ℕ) (hm : 2 ≤ m) :
    ¬ Forces (3 ^ m) (3 * (3 ^ m) ^ 2 + 3) ∧ Forces (3 ^ m) (3 * (3 ^ m) ^ 2 + 3 * 3 ^ m) := by
  refine ⟨lower_pp_3 m hm, f2_odd_upper_linear _ ?_ ?_⟩
  · calc 5 ≤ 3 ^ 2 := by norm_num
      _ ≤ 3 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  · exact Nat.odd_iff.mp ((by decide : Odd 3).pow)

end RecipRado.PP
