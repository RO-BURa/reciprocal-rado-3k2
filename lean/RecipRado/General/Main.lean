import RecipRado.Summary
import RecipRado.General.Reduction
import RecipRado.General.Lemma3

/-! Main theorem: for every odd `k ≥ 4` that is not a prime power, `f₂(k) = 3k²`.
`k ≤ 10001`: per-k certificates (`RecipRado.Summary`); `k > 10001`: the general argument
(reduction to case H, then Lemma G / q = 3, 5, 7, 9, 11 by the smaller factor of a coprime split).
Author: AI Assistant -/

namespace RecipRado

open Gen

/-- A number `> 1` that is not a prime power has a coprime split. -/
theorem coprime_split_of_not_pp {k : ℕ} (hk : 1 < k) (h : ¬ IsPrimePow k) :
    ∃ a b, 1 < a ∧ 1 < b ∧ Nat.Coprime a b ∧ a * b = k := by
  set p := k.minFac with hp
  have hpp : p.Prime := Nat.minFac_prime (by omega)
  have hpd : p ∣ k := Nat.minFac_dvd k
  set e := k.factorization p
  have he : 0 < e := hpp.factorization_pos_of_dvd (by omega) hpd
  refine ⟨p ^ e, k / p ^ e, ?_, ?_, ?_, ?_⟩
  · exact Nat.one_lt_pow (by omega) hpp.one_lt
  · by_contra hb
    have hdvd : p ^ e ∣ k := Nat.ordProj_dvd k p
    have hpos : 0 < k / p ^ e := Nat.div_pos (Nat.le_of_dvd (by omega) hdvd) (pow_pos hpp.pos e)
    have h1 : k / p ^ e = 1 := by omega
    have : p ^ e = k := by
      have := Nat.div_mul_cancel hdvd
      rw [h1, one_mul] at this; exact this
    exact h ⟨p, e, hpp.prime, he, this⟩
  · exact Nat.Coprime.pow_left e (Nat.coprime_ordCompl hpp (by omega))
  · exact Nat.mul_div_cancel' (Nat.ordProj_dvd k p)

theorem upper_large {k : ℕ} (hk : 10001 < k) (hodd : k % 2 = 1) {a b : ℕ} (ha : 1 < a)
    (hab : a < b) (hcop : Nat.Coprime a b) (hkab : a * b = k) : Forces k (3 * k ^ 2) := by
  apply forces_of_noSol
  intro c h
  obtain ⟨e2, e3, e4⟩ := reduce (by omega) hodd h
  subst hkab
  have hOdd := Nat.odd_mul.mp (Nat.odd_iff.mpr hodd)
  have haodd : a % 2 = 1 := Nat.odd_iff.mp hOdd.1
  have hbodd : b % 2 = 1 := Nat.odd_iff.mp hOdd.2
  have hab2 : a * a < a * b := Nat.mul_lt_mul_of_pos_left hab (by omega)
  by_cases h13 : 13 ≤ a
  · exact lemmaG h13 hab hcop h e2 e3 e4
  · have hb : 10001 < a * b := hk
    interval_cases a <;> simp at haodd
    · -- a = 3
      have h3 : b % 3 ≠ 0 := by
        intro h0
        have : (3 : ℕ) ∣ Nat.gcd 3 b := Nat.dvd_gcd (dvd_refl 3) (Nat.dvd_of_mod_eq_zero h0)
        rw [hcop] at this; norm_num at this
      exact lemma3 (by omega) hbodd h3 h e2 e3 e4
    · exact lemma5 (by omega) hcop h e2 e3 e4
    · exact lemma7 (by omega) hcop h e2 e3 e4
    · exact lemma9 (by omega) hcop h e2 e3 e4
    · exact lemma11 (by omega) hcop h e2 e3 e4

theorem mem_oddNonPP {k : ℕ} (hk : k ≤ 10001) (h15 : 15 ≤ k) (hodd : k % 2 = 1) {a b : ℕ}
    (ha : 1 < a) (hab : a < b) (hcop : Nat.Coprime a b) (hkab : a * b = k) : k ∈ oddNonPP := by
  rw [oddNonPP_eq, List.mem_filter]
  refine ⟨List.mem_range.mpr (by omega), ?_⟩
  have hb0 : 0 < b := by omega
  have ha100 : a < 101 := by
    by_contra hc
    have : 101 * 101 ≤ a * b := Nat.mul_le_mul (by omega) (by omega)
    omega
  have hdiv : k / a = b := by rw [← hkab]; exact Nat.mul_div_cancel_left b (by omega)
  have hmod : k % a = 0 := by rw [← hkab]; simp
  simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
  refine ⟨⟨hodd, h15⟩, ?_⟩
  unfold ppFreeSmall
  rw [List.any_eq_true]
  refine ⟨a, List.mem_range.mpr ha100, ?_⟩
  simp only [hdiv, hmod]
  simp [ha, hab, show 1 < b by omega, Nat.Coprime.gcd_eq_one hcop]

/-- **Main theorem (odd case).** For odd `k ≥ 4` that is not a prime power, `f₂(k) = 3k²`:
every 2-colouring of `[1,N]` has a monochromatic solution of `1/x₁+⋯+1/x_k = 1/y`
if and only if `N ≥ 3k²`. -/
theorem f2_odd (k : ℕ) (hk : 4 ≤ k) (hodd : k % 2 = 1) (hpp : ¬ IsPrimePow k) (N : ℕ) :
    Forces k N ↔ 3 * k * k ≤ N := by
  obtain ⟨a, b, ha, hb, hcop, hkab⟩ := coprime_split_of_not_pp (by omega) hpp
  -- order the split
  have key : ∀ a b, 1 < a → 1 < b → Nat.Coprime a b → a * b = k → a < b → Forces k (3 * k * k) := by
    intro a b ha hb hcop hkab hab
    have hOdd := Nat.odd_mul.mp (Nat.odd_iff.mpr (show (a * b) % 2 = 1 by rw [hkab]; exact hodd))
    have hodda : a % 2 = 1 := Nat.odd_iff.mp hOdd.1
    have hoddb : b % 2 = 1 := Nat.odd_iff.mp hOdd.2
    have ha3 : 3 ≤ a := by omega
    have hb5 : 5 ≤ b := by
      by_contra hc
      have : b = 3 := by omega
      subst this
      have : a = 3 := by omega
      subst this; norm_num at hcop
    have h15 : 15 ≤ k := by rw [← hkab]; nlinarith
    by_cases hsmall : k ≤ 10001
    · exact (f2_oddNonPP k (mem_oddNonPP hsmall h15 hodd ha hab hcop hkab) (3 * k * k)).mpr le_rfl
    · have := upper_large (by omega) hodd ha hab hcop hkab
      rwa [show 3 * k ^ 2 = 3 * k * k by ring] at this
  have hup : Forces k (3 * k * k) := by
    rcases lt_trichotomy a b with hab | hab | hab
    · exact key a b ha hb hcop hkab hab
    · subst hab
      have : Nat.gcd a a = a := Nat.gcd_self a
      rw [Nat.Coprime] at hcop; omega
    · exact key b a hb ha hcop.symm (by rw [mul_comm]; exact hkab) hab
  exact iff_of_upper k (by omega) hup N

end RecipRado
