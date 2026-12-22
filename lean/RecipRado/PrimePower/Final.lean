import RecipRado.General.Main
import RecipRado.Lower
import RecipRado.PrimePower.Upper
import RecipRado.PrimePower.Small.S5
import RecipRado.PrimePower.Small.S7
import RecipRado.PrimePower.Exact.E9
import RecipRado.PrimePower.Exact.E11
import RecipRado.PrimePower.Exact.E13
import RecipRado.PrimePower.Exact.E17
import RecipRado.PrimePower.Exact.E19
import RecipRado.PrimePower.Exact.E23
import RecipRado.PrimePower.Exact.E25
import RecipRado.PrimePower.Exact.E27
import RecipRado.PrimePower.Exact.E29
import RecipRado.PrimePower.Exact.E31
import RecipRado.PrimePower.Exact.E37
import RecipRado.PrimePower.Exact.E41
import RecipRado.PrimePower.Exact.E43
import RecipRado.PrimePower.Exact.E47
import RecipRado.K15
import RecipRado.K21
import RecipRado.K33
import RecipRado.K35
import RecipRado.K39
import RecipRado.K45

/-! Main theorem for odd `k`, prime powers included:
for every odd `k ≥ 5`, every 2-colouring of `[1, 3k² + 3k]` has a monochromatic solution of
`1/x₁ + ⋯ + 1/x_k = 1/y`, while some 2-colouring of `[1, 3k² - 1]` has none (`lower`).
So `3k² ≤ f₂(k) ≤ 3k² + 3k`.  Author: AI Assistant -/

namespace RecipRado

theorem not_pp_of_mod {k : ℕ} (hk : 49 ≤ k) (h3 : k % 3 = 0) (h9 : k % 9 ≠ 0) : ¬ IsPrimePow k := by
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
  · have : k = 5 ∨ k = 7 ∨ k = 9 ∨ k = 11 ∨ k = 13 ∨ k = 15 ∨ k = 17 ∨ k = 19 ∨ k = 21 ∨ k = 23 ∨ k = 25 ∨ k = 27 ∨ k = 29 ∨ k = 31 ∨ k = 33 ∨ k = 35 ∨ k = 37 ∨ k = 39 ∨ k = 41 ∨ k = 43 ∨ k = 45 ∨ k = 47 := by omega
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact (S5.forces).mono (by norm_num)
    · exact (S7.forces).mono (by norm_num)
    · exact (E9.forces).mono (by norm_num)
    · exact (E11.forces).mono (by norm_num)
    · exact (E13.forces).mono (by norm_num)
    · exact (K15.upper).mono (by norm_num)
    · exact (E17.forces).mono (by norm_num)
    · exact (E19.forces).mono (by norm_num)
    · exact (K21.upper).mono (by norm_num)
    · exact (E23.forces).mono (by norm_num)
    · exact (E25.forces).mono (by norm_num)
    · exact (E27.forces).mono (by norm_num)
    · exact (E29.forces).mono (by norm_num)
    · exact (E31.forces).mono (by norm_num)
    · exact (K33.upper).mono (by norm_num)
    · exact (K35.upper).mono (by norm_num)
    · exact (E37.forces).mono (by norm_num)
    · exact (K39.upper).mono (by norm_num)
    · exact (E41.forces).mono (by norm_num)
    · exact (E43.forces).mono (by norm_num)
    · exact (K45.upper).mono (by norm_num)
    · exact (E47.forces).mono (by norm_num)
  · have : k % 36 = 1 ∨ k % 36 = 3 ∨ k % 36 = 5 ∨ k % 36 = 7 ∨ k % 36 = 9 ∨ k % 36 = 11 ∨ k % 36 = 13 ∨ k % 36 = 15 ∨ k % 36 = 17 ∨ k % 36 = 19 ∨ k % 36 = 21 ∨ k % 36 = 23 ∨ k % 36 = 25 ∨ k % 36 = 27 ∨ k % 36 = 29 ∨ k % 36 = 31 ∨ k % 36 = 33 ∨ k % 36 = 35 := by omega
    rcases this with hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr | hr
    · exact (PrimePower.upper_FamA1 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : (k - 1) / 2 ≤ 3 * k) _)
    · -- k = 3m with 3 ∤ m: not a prime power, f₂(k) = 3k²
      have hpp := not_pp_of_mod hk (by omega) (by omega)
      exact (f2_odd k (by omega) hodd hpp _).mpr (by nlinarith)
    · exact (PrimePower.upper_FamD5 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamA7 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : (k - 1) / 2 ≤ 3 * k) _)
    · exact (PrimePower.upper_FamC9 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamD11 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamA13 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : (k - 1) / 2 ≤ 3 * k) _)
    · -- k = 3m with 3 ∤ m: not a prime power, f₂(k) = 3k²
      have hpp := not_pp_of_mod hk (by omega) (by omega)
      exact (f2_odd k (by omega) hodd hpp _).mpr (by nlinarith)
    · exact (PrimePower.upper_FamD17 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamA19 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : (k - 1) / 2 ≤ 3 * k) _)
    · -- k = 3m with 3 ∤ m: not a prime power, f₂(k) = 3k²
      have hpp := not_pp_of_mod hk (by omega) (by omega)
      exact (f2_odd k (by omega) hodd hpp _).mpr (by nlinarith)
    · exact (PrimePower.upper_FamD23 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamA25 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : (k - 1) / 2 ≤ 3 * k) _)
    · exact (PrimePower.upper_FamD27 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamD29 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)
    · exact (PrimePower.upper_FamA31 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : (k - 1) / 2 ≤ 3 * k) _)
    · -- k = 3m with 3 ∤ m: not a prime power, f₂(k) = 3k²
      have hpp := not_pp_of_mod hk (by omega) (by omega)
      exact (f2_odd k (by omega) hodd hpp _).mpr (by nlinarith)
    · exact (PrimePower.upper_FamD35 k hk (by omega) (by omega)).mono
        (Nat.add_le_add_left (by omega : 3 * k ≤ 3 * k) _)

/-- `3k² ≤ f₂(k) ≤ 3k² + 3k` for every odd `k ≥ 5`. -/
theorem f2_odd_bounds (k : ℕ) (h5 : 5 ≤ k) (hodd : k % 2 = 1) :
    ¬ Forces k (3 * k * k - 1) ∧ Forces k (3 * k ^ 2 + 3 * k) :=
  ⟨lower k (by omega), f2_odd_upper_linear k h5 hodd⟩

end RecipRado

#print axioms RecipRado.f2_odd_bounds
