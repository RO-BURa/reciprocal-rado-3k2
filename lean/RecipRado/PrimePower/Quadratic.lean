import RecipRado.PrimePower.Small.S3
import RecipRado.PrimePower.Small.S5
import RecipRado.PrimePower.Small.S7
import RecipRado.PrimePower.Small.S9
import RecipRado.PrimePower.Small.S11
import RecipRado.PrimePower.Small.S13
import RecipRado.PrimePower.Small.S17
import RecipRado.PrimePower.Small.S19
import RecipRado.PrimePower.Small.S23
import RecipRado.PrimePower.Small.S25
import RecipRado.PrimePower.Small.S27
import RecipRado.PrimePower.Small.S29
import RecipRado.PrimePower.Small.S31
import RecipRado.PrimePower.Small.S37
import RecipRado.PrimePower.Small.S41
import RecipRado.PrimePower.Small.S43
import RecipRado.PrimePower.Small.S47
import RecipRado.K15
import RecipRado.K21
import RecipRado.K33
import RecipRado.K35
import RecipRado.K39
import RecipRado.K45
import RecipRado.General.Double

/-! Quadratic upper bound for every odd `k ≥ 3`, prime powers included:
every 2-colouring of `[1, 6k²]` has a monochromatic solution of `1/x₁ + ⋯ + 1/x_k = 1/y`.
* `k ≥ 49`: reduction theorem applied to `c` and to `v ↦ c (2v)` (`Gen.forces_six`).
* `k ≤ 47`: explicit certificates (`Small.S*` for prime powers, `K*` from the earlier project).
Also exact upper bounds `f₂(3) ≤ 40`, `f₂(5) ≤ 80`, `f₂(7) ≤ 150`.  Author: AI Assistant -/

namespace RecipRado

theorem f2_odd_le_six (k : ℕ) (h3 : 3 ≤ k) (hodd : k % 2 = 1) : Forces k (6 * k ^ 2) := by
  rcases Nat.lt_or_ge k 49 with hk | hk
  · have : k = 3 ∨ k = 5 ∨ k = 7 ∨ k = 9 ∨ k = 11 ∨ k = 13 ∨ k = 15 ∨ k = 17 ∨ k = 19 ∨ k = 21 ∨ k = 23 ∨ k = 25 ∨ k = 27 ∨ k = 29 ∨ k = 31 ∨ k = 33 ∨ k = 35 ∨ k = 37 ∨ k = 39 ∨ k = 41 ∨ k = 43 ∨ k = 45 ∨ k = 47 := by omega
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact (S3.forces).mono (by norm_num)
    · exact (S5.forces).mono (by norm_num)
    · exact (S7.forces).mono (by norm_num)
    · exact (S9.forces).mono (by norm_num)
    · exact (S11.forces).mono (by norm_num)
    · exact (S13.forces).mono (by norm_num)
    · exact (K15.upper).mono (by norm_num)
    · exact (S17.forces).mono (by norm_num)
    · exact (S19.forces).mono (by norm_num)
    · exact (K21.upper).mono (by norm_num)
    · exact (S23.forces).mono (by norm_num)
    · exact (S25.forces).mono (by norm_num)
    · exact (S27.forces).mono (by norm_num)
    · exact (S29.forces).mono (by norm_num)
    · exact (S31.forces).mono (by norm_num)
    · exact (K33.upper).mono (by norm_num)
    · exact (K35.upper).mono (by norm_num)
    · exact (S37.forces).mono (by norm_num)
    · exact (K39.upper).mono (by norm_num)
    · exact (S41.forces).mono (by norm_num)
    · exact (S43.forces).mono (by norm_num)
    · exact (K45.upper).mono (by norm_num)
    · exact (S47.forces).mono (by norm_num)
  · exact Gen.forces_six hk hodd

theorem f2_three_le : Forces 3 40 := S3.forces
theorem f2_five_le : Forces 5 80 := S5.forces
theorem f2_seven_le : Forces 7 150 := S7.forces

end RecipRado

#print axioms RecipRado.f2_odd_le_six
