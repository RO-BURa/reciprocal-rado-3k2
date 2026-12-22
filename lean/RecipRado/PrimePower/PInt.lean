import Mathlib

/-! Rationals whose denominator is prime to `p` (`p`-integral rationals), as used in
`p`-adic arguments.  Author: AI Assistant -/

namespace RecipRado.PP

def PInt (p : ℕ) (q : ℚ) : Prop := ∃ a b : ℤ, ¬ (p : ℤ) ∣ b ∧ q = a / b

variable {p : ℕ}

lemma PInt.ne_zero_den {b : ℤ} (h : ¬ (p : ℤ) ∣ b) : b ≠ 0 := by
  rintro rfl; exact h (dvd_zero _)

lemma PInt.int (z : ℤ) (hp : 2 ≤ p) : PInt p z :=
  ⟨z, 1, by
    intro h
    have := Int.le_of_dvd one_pos h
    omega, by simp⟩

lemma PInt.nat (n : ℕ) (hp : 2 ≤ p) : PInt p n := by
  simpa using PInt.int (n : ℤ) hp

lemma PInt.add (hp : p.Prime) {q r : ℚ} (hq : PInt p q) (hr : PInt p r) : PInt p (q + r) := by
  obtain ⟨a, b, hb, rfl⟩ := hq
  obtain ⟨c, d, hd, rfl⟩ := hr
  have hb0 := PInt.ne_zero_den hb
  have hd0 := PInt.ne_zero_den hd
  refine ⟨a * d + c * b, b * d, ?_, ?_⟩
  · intro h
    have hpz : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
    rcases hpz.dvd_or_dvd h with h1 | h1
    · exact hb h1
    · exact hd h1
  · have : (b : ℚ) ≠ 0 := by exact_mod_cast hb0
    have : (d : ℚ) ≠ 0 := by exact_mod_cast hd0
    push_cast
    field_simp

lemma PInt.mul (hp : p.Prime) {q r : ℚ} (hq : PInt p q) (hr : PInt p r) : PInt p (q * r) := by
  obtain ⟨a, b, hb, rfl⟩ := hq
  obtain ⟨c, d, hd, rfl⟩ := hr
  refine ⟨a * c, b * d, ?_, ?_⟩
  · intro h
    have hpz : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
    rcases hpz.dvd_or_dvd h with h1 | h1
    · exact hb h1
    · exact hd h1
  · push_cast; ring

lemma PInt.neg {q : ℚ} (hq : PInt p q) : PInt p (-q) := by
  obtain ⟨a, b, hb, rfl⟩ := hq
  exact ⟨-a, b, hb, by push_cast; ring⟩

lemma PInt.sub (hp : p.Prime) {q r : ℚ} (hq : PInt p q) (hr : PInt p r) : PInt p (q - r) := by
  rw [sub_eq_add_neg]; exact hq.add hp hr.neg

lemma PInt.inv_nat (hp : p.Prime) {n : ℕ} (hn : ¬ p ∣ n) : PInt p (1 / n) :=
  ⟨1, n, by exact_mod_cast hn, by push_cast; ring⟩

lemma PInt.list_sum (hp : p.Prime) (L : List ℚ) (h : ∀ q ∈ L, PInt p q) : PInt p L.sum := by
  induction L with
  | nil => simpa using PInt.int 0 hp.two_le
  | cons a L ih =>
    simp only [List.sum_cons]
    exact (h a (by simp)).add hp (ih (fun q hq => h q (by simp [hq])))

/-- `p^m / x` is `p`-integral when `0 < x < p^(m+1)`. -/
lemma PInt.pow_div (hp : p.Prime) {m x : ℕ} (hx : 0 < x) (hxl : x < p ^ (m + 1)) :
    PInt p ((p : ℚ) ^ m / x) := by
  obtain ⟨a, b, hb, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hx.ne' p hp.one_lt.ne'
  have hb0 : b ≠ 0 := by rintro rfl; simp at hx
  have ha : a ≤ m := by
    by_contra h
    have : p ^ (m + 1) ≤ p ^ a := Nat.pow_le_pow_right hp.pos (by omega)
    have : p ^ a ≤ p ^ a * b := Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero hb0)
    omega
  refine ⟨(p : ℤ) ^ (m - a), b, by exact_mod_cast hb, ?_⟩
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hb0' : (b : ℚ) ≠ 0 := by exact_mod_cast hb0
  push_cast
  rw [show m = (m - a) + a by omega, pow_add]
  field_simp
  ring_nf
  simp [Nat.sub_add_cancel ha]

/-- `p^m / x = p · (p-integral)` when `0 < x` and `¬ p^m ∣ x`. -/
lemma PInt.pow_div_of_not_dvd (hp : p.Prime) {m x : ℕ} (hx : 0 < x) (hk : ¬ p ^ m ∣ x) :
    PInt p ((p : ℚ) ^ m / x / p) := by
  obtain ⟨a, b, hb, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hx.ne' p hp.one_lt.ne'
  have hb0 : b ≠ 0 := by rintro rfl; simp at hx
  have ha : a < m := by
    by_contra h
    exact hk (Dvd.dvd.mul_right (Nat.pow_dvd_pow p (by omega)) _)
  refine ⟨(p : ℤ) ^ (m - a - 1), b, by exact_mod_cast hb, ?_⟩
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hb0' : (b : ℚ) ≠ 0 := by exact_mod_cast hb0
  push_cast
  rw [show m = (m - a - 1) + a + 1 by omega, pow_add, pow_add]
  field_simp
  ring_nf
  simp [show m - a - 1 + a + 1 - a - 1 = m - a - 1 by omega]

/-- If `c / p^e` is `p`-integral (with `c` a natural number), then `p^e ∣ c`. -/
lemma PInt.dvd_of_div_pow (hp : p.Prime) {c e : ℕ} (h : PInt p ((c : ℚ) / (p ^ e : ℕ))) :
    p ^ e ∣ c := by
  obtain ⟨a, b, hb, hq⟩ := h
  have hb0 := PInt.ne_zero_den hb
  have hpe : ((p ^ e : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (pow_pos hp.pos e).ne'
  have hb0' : (b : ℚ) ≠ 0 := by exact_mod_cast hb0
  have key : (c : ℤ) * b = (p ^ e : ℕ) * a := by
    have : (c : ℚ) * b = (p ^ e : ℕ) * a := by
      field_simp at hq; linarith
    exact_mod_cast this
  have hdvd : ((p ^ e : ℕ) : ℤ) ∣ (c : ℤ) * b := ⟨a, key⟩
  have hcop : IsCoprime ((p ^ e : ℕ) : ℤ) b := by
    push_cast
    apply IsCoprime.pow_left
    exact (Int.isCoprime_iff_gcd_eq_one.mpr (by
      rcases Int.gcd_dvd_left (a := (p : ℤ)) (b := b) |> fun h => h with ⟨_⟩
      have h1 : (Int.gcd p b : ℕ) ∣ p := by
        have := Int.gcd_dvd_left (a := (p : ℤ)) (b := b)
        exact_mod_cast this
      rcases (Nat.dvd_prime hp).mp h1 with h2 | h2
      · exact h2
      · exfalso; apply hb
        have := Int.gcd_dvd_right (a := (p : ℤ)) (b := b)
        rw [h2] at this; exact this))
  have := hcop.dvd_of_dvd_mul_right hdvd
  exact_mod_cast this

end RecipRado.PP
