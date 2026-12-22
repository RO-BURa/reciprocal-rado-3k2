import Mathlib

/-! Elementary modular existence used by Lemma G.  Author: AI Assistant -/

namespace RecipRado.Gen

/-- If `gcd(3, n) ∣ s` there is `x < n` with `n ∣ 3x + s`. -/
theorem exists_three_mul (n s : ℕ) (hn : 0 < n) (hs : Nat.gcd 3 n ∣ s) :
    ∃ x, x < n ∧ n ∣ 3 * x + s := by
  obtain ⟨s', hs'⟩ := hs
  set g := Nat.gcd 3 n
  have hb : (g : ℤ) = 3 * Nat.gcdA 3 n + n * Nat.gcdB 3 n := Nat.gcd_eq_gcd_ab 3 n
  set x0 : ℤ := -(Nat.gcdA 3 n) * s'
  have hx0 : (n : ℤ) ∣ 3 * x0 + s := by
    refine ⟨s' * Nat.gcdB 3 n, ?_⟩
    rw [hs']; push_cast
    have : (3 : ℤ) * x0 + g * s' = s' * (g - 3 * Nat.gcdA 3 n) := by simp [x0]; ring
    rw [this, hb]; ring
  have hnz : (n : ℤ) ≠ 0 := by exact_mod_cast hn.ne'
  set x : ℤ := x0 % n
  have hx_nonneg : 0 ≤ x := Int.emod_nonneg _ hnz
  have hx_lt : x < n := Int.emod_lt_of_pos _ (by exact_mod_cast hn)
  refine ⟨x.toNat, by omega, ?_⟩
  have : ((3 * x.toNat + s : ℕ) : ℤ) = 3 * x + s := by
    push_cast; rw [Int.toNat_of_nonneg hx_nonneg]
  rw [← Int.natCast_dvd_natCast, this]
  have hdiff : (n : ℤ) ∣ (3 * x + s) - (3 * x0 + s) := by
    have : (3 * x + s) - (3 * x0 + s) = 3 * (x0 % n - x0) := by simp [x]; ring
    rw [this]
    apply Dvd.dvd.mul_left
    have := Int.emod_emod_of_dvd x0 (dvd_refl (n : ℤ))
    rw [Int.dvd_iff_emod_eq_zero, Int.sub_emod, Int.emod_emod_of_dvd _ (dvd_refl _)]
    simp
  have := dvd_add hdiff hx0
  have e : (3 * x + s) - (3 * x0 + s) + (3 * x0 + s) = 3 * x + (s : ℤ) := by ring
  rwa [e] at this

/-- If `gcd(q, m) = 1`, every residue mod `q²` is `m A + q B` with `A, B < q`. -/
theorem exists_AB_rep (q m x : ℕ) (hq : 0 < q) (hcop : Nat.Coprime q m) :
    ∃ A B, A < q ∧ B < q ∧ (q ^ 2 : ℤ) ∣ (m * A + q * B : ℤ) - x := by
  have hb : ((Nat.gcd m q : ℕ) : ℤ) = m * Nat.gcdA m q + q * Nat.gcdB m q :=
    Nat.gcd_eq_gcd_ab m q
  rw [Nat.Coprime, Nat.gcd_comm] at hcop
  rw [hcop] at hb
  have hqz : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne'
  set A : ℤ := (x * Nat.gcdA m q) % q
  have hA0 : 0 ≤ A := Int.emod_nonneg _ hqz
  have hAq : A < q := Int.emod_lt_of_pos _ (by exact_mod_cast hq)
  -- q ∣ x - m A
  have hqd : (q : ℤ) ∣ x - m * A := by
    have h1 : (q : ℤ) ∣ A - x * Nat.gcdA m q := by
      rw [Int.dvd_iff_emod_eq_zero, Int.sub_emod, Int.emod_emod_of_dvd _ (dvd_refl _)]; simp
    have : (x : ℤ) - m * A = x * (q * Nat.gcdB m q) - m * (A - x * Nat.gcdA m q) := by
      have : (x : ℤ) = x * (m * Nat.gcdA m q + q * Nat.gcdB m q) := by rw [← hb]; simp
      linear_combination this
    rw [this]
    exact dvd_sub (Dvd.dvd.mul_left (dvd_mul_right _ _) _) (Dvd.dvd.mul_left h1 _)
  obtain ⟨w, hw⟩ := hqd
  set B : ℤ := w % q
  have hB0 : 0 ≤ B := Int.emod_nonneg _ hqz
  have hBq : B < q := Int.emod_lt_of_pos _ (by exact_mod_cast hq)
  refine ⟨A.toNat, B.toNat, by omega, by omega, ?_⟩
  rw [Int.toNat_of_nonneg hA0, Int.toNat_of_nonneg hB0]
  have hwB : (q : ℤ) ∣ B - w := by
    rw [Int.dvd_iff_emod_eq_zero, Int.sub_emod, Int.emod_emod_of_dvd _ (dvd_refl _)]; simp
  obtain ⟨v, hv⟩ := hwB
  refine ⟨v, ?_⟩
  have : (m : ℤ) * A + q * B - x = q * (B - w) := by linear_combination -hw
  rw [this, hv]; ring

/-- Existence of `A, B < q` with `q² ∣ 3 A m + 3 q B + s`. -/
theorem exists_AB (q m s : ℕ) (hq : 0 < q) (hcop : Nat.Coprime q m)
    (h3 : Nat.gcd 3 (q ^ 2) ∣ s) :
    ∃ A B, A < q ∧ B < q ∧ q ^ 2 ∣ 3 * A * m + 3 * q * B + s := by
  obtain ⟨x, _, hx⟩ := exists_three_mul (q ^ 2) s (by positivity) h3
  obtain ⟨A, B, hA, hB, hd⟩ := exists_AB_rep q m x hq hcop
  refine ⟨A, B, hA, hB, ?_⟩
  rw [← Int.natCast_dvd_natCast]
  have hx' : ((q ^ 2 : ℕ) : ℤ) ∣ ((3 * x + s : ℕ) : ℤ) := Int.natCast_dvd_natCast.mpr hx
  push_cast at hx' hd ⊢
  have : (3 * A * m + 3 * q * B + s : ℤ) = 3 * ((m * A + q * B : ℤ) - x) + (3 * x + s) := by ring
  rw [this]
  exact dvd_add (Dvd.dvd.mul_left hd _) hx'

end RecipRado.Gen
