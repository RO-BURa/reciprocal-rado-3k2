import RecipRado.PrimePower.Upper
import RecipRado.PrimePower.Rho

/-! `k ≡ 1 (mod 6)`: `3k² + ρ(k) ≤ f₂(k) ≤ 3k² + (k-1)/2`, and so
`f₂(k) = 3k² + (k-1)/2` exactly whenever `ρ(k) = (k-1)/2`.  Author: AI Assistant -/

namespace RecipRado.PP
open RecipRado RecipRado.PrimePower

theorem upper_mod6_1 (k : ℕ) (hk : 49 ≤ k) (h6 : k % 6 = 1) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  have : k % 36 = 1 ∨ k % 36 = 7 ∨ k % 36 = 13 ∨ k % 36 = 19 ∨ k % 36 = 25 ∨ k % 36 = 31 := by
    omega
  rcases this with h | h | h | h | h | h
  · exact upper_FamA1 k hk h (by omega)
  · exact upper_FamA7 k hk h (by omega)
  · exact upper_FamA13 k hk h (by omega)
  · exact upper_FamA19 k hk h (by omega)
  · exact upper_FamA25 k hk h (by omega)
  · exact upper_FamA31 k hk h (by omega)

/-- For `k = p^m ≡ 1 (mod 6)`, `p ≥ 5`, `k ≥ 49`: `f₂(k) - 3k²` lies in `[ρ(k), (k-1)/2]`. -/
theorem f2_mod6_1_bounds (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m)
    (hk : 49 ≤ p ^ m) (h6 : p ^ m % 6 = 1) :
    (∀ T < rho (p ^ m), ¬ Forces (p ^ m) (3 * (p ^ m) ^ 2 + T)) ∧
      Forces (p ^ m) (3 * (p ^ m) ^ 2 + (p ^ m - 1) / 2) :=
  ⟨f2_ge_rho p m hp hp5 hm, upper_mod6_1 _ hk h6⟩

/-- **Exact value under `ρ(k) = (k-1)/2`:** `f₂(k) = 3k² + (k-1)/2`. -/
theorem f2_exact_of_rho (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m)
    (hk : 49 ≤ p ^ m) (h6 : p ^ m % 6 = 1) (hrho : rho (p ^ m) = (p ^ m - 1) / 2) (N : ℕ) :
    Forces (p ^ m) N ↔ 3 * (p ^ m) ^ 2 + (p ^ m - 1) / 2 ≤ N := by
  constructor
  · intro hF
    by_contra hlt
    have hlow := f2_ge_rho p m hp hp5 hm ((p ^ m - 1) / 2 - 1) (by omega)
    exact hlow (hF.mono (by omega))
  · intro hN
    exact (upper_mod6_1 _ hk h6).mono hN

end RecipRado.PP
