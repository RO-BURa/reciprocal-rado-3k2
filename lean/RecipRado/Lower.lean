import RecipRado.Basic

/-! The general lower bound `f₂(k) ≥ 3k²` (k ≥ 3), after Gaiser–Ramezanpour, Theorem 1.1:
the colouring `{3,…,3k-1}` versus `{1,2} ∪ {3k,…,3k²-1}` has no monochromatic solution.
Author: AI Assistant -/

namespace RecipRado

lemma sum_lb (L : List ℕ) (B : ℕ) (hB : 0 < B) (h : ∀ x ∈ L, 0 < x ∧ x ≤ B) :
    (L.length : ℚ) / B ≤ (L.map (fun x : ℕ => (1 : ℚ) / x)).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have ih' := ih (fun x hx => h x (by simp [hx]))
    have : (1 : ℚ) / B ≤ 1 / a := by
      apply one_div_le_one_div_of_le
      · exact_mod_cast ha.1
      · exact_mod_cast ha.2
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.cast_add, Nat.cast_one]
    rw [add_div]
    linarith

lemma sum_ub (L : List ℕ) (A : ℕ) (hA : 0 < A) (h : ∀ x ∈ L, A ≤ x) :
    (L.map (fun x : ℕ => (1 : ℚ) / x)).sum ≤ (L.length : ℚ) / A := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have ih' := ih (fun x hx => h x (by simp [hx]))
    have : (1 : ℚ) / a ≤ 1 / A := by
      apply one_div_le_one_div_of_le
      · exact_mod_cast hA
      · exact_mod_cast ha
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.cast_add, Nat.cast_one]
    rw [add_div]
    linarith

lemma sum_pos (L : List ℕ) (hne : L ≠ []) (h : ∀ x ∈ L, 0 < x) :
    0 < (L.map (fun x : ℕ => (1 : ℚ) / x)).sum := by
  induction L with
  | nil => exact absurd rfl hne
  | cons a L ih =>
    have ha : (0 : ℚ) < 1 / a := by
      have : (0 : ℚ) < a := by exact_mod_cast h a (by simp)
      positivity
    have hnn : 0 ≤ (L.map (fun x : ℕ => (1 : ℚ) / x)).sum := by
      apply List.sum_nonneg
      intro z hz
      obtain ⟨x, _, rfl⟩ := List.mem_map.mp hz
      positivity
    simp only [List.map_cons, List.sum_cons]
    linarith

lemma sum_split (L : List ℕ) (p : ℕ → Bool) :
    (L.map (fun x : ℕ => (1 : ℚ) / x)).sum =
      ((L.filter p).map (fun x : ℕ => (1 : ℚ) / x)).sum +
      ((L.filter (fun x => !p x)).map (fun x : ℕ => (1 : ℚ) / x)).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [one_div] at ih ⊢
    cases hp : p a <;> simp [List.filter_cons, hp, ih] <;> ring

lemma length_split (L : List ℕ) (p : ℕ → Bool) :
    L.length = (L.filter p).length + (L.filter (fun x => !p x)).length := by
  induction L with
  | nil => simp
  | cons a L ih => cases hp : p a <;> simp [List.filter_cons, hp, ih] <;> omega

theorem lower (k : ℕ) (hk : 3 ≤ k) : ¬ Forces k (3 * k * k - 1) := by
  intro hF
  obtain ⟨y, xs, hy1, hyN, hlen, hxs, hsum⟩ := hF (fun x => decide (3 ≤ x ∧ x < 3 * k))
  have hkq : (3 : ℚ) ≤ k := by exact_mod_cast hk
  have hN : 3 * k * k - 1 + 1 = 3 * k * k := by
    have : 1 ≤ 3 * k * k := by nlinarith
    omega
  by_cases hyc : 3 ≤ y ∧ y < 3 * k
  · -- red: all terms in [3, 3k-1]
    have hx : ∀ x ∈ xs, 0 < x ∧ x ≤ 3 * k - 1 := by
      intro x hx
      have := (hxs x hx).2.2
      simp [hyc] at this
      omega
    have h1 := sum_lb xs (3 * k - 1) (by omega) hx
    rw [hsum, hlen] at h1
    have hy3 : (3 : ℚ) ≤ y := by exact_mod_cast hyc.1
    have h3k : ((3 * k - 1 : ℕ) : ℚ) = 3 * k - 1 := by
      rw [Nat.cast_sub (by omega)]; push_cast; ring
    rw [h3k] at h1
    have : (1 : ℚ) / y ≤ 1 / 3 := one_div_le_one_div_of_le (by norm_num) hy3
    have h2 : (1 : ℚ) / 3 < k / (3 * k - 1) := by
      rw [div_lt_div_iff₀ (by norm_num) (by linarith)]; linarith
    linarith
  · -- blue
    have hxb : ∀ x ∈ xs, 1 ≤ x ∧ x ≤ 3 * k * k - 1 ∧ (x ≤ 2 ∨ 3 * k ≤ x) := by
      intro x hx
      obtain ⟨a, b, c⟩ := hxs x hx
      simp [hyc] at c
      refine ⟨a, b, ?_⟩
      by_cases h3 : 3 ≤ x
      · right; exact c h3
      · left; omega
    by_cases hyb : 3 * k ≤ y
    · have hx : ∀ x ∈ xs, 0 < x ∧ x ≤ 3 * k * k - 1 := fun x hx => ⟨(hxb x hx).1, (hxb x hx).2.1⟩
      have h1 := sum_lb xs (3 * k * k - 1) (by omega) hx
      rw [hsum, hlen] at h1
      have hc : ((3 * k * k - 1 : ℕ) : ℚ) = 3 * k * k - 1 := by
        rw [Nat.cast_sub (by omega)]; push_cast; ring
      rw [hc] at h1
      have hyq : (3 * k : ℚ) ≤ y := by exact_mod_cast hyb
      have : (1 : ℚ) / y ≤ 1 / (3 * k) := one_div_le_one_div_of_le (by positivity) hyq
      have h2 : (1 : ℚ) / (3 * k) < k / (3 * k * k - 1) := by
        rw [div_lt_div_iff₀ (by positivity) (by nlinarith)]; nlinarith
      linarith
    · have hy12 : y = 1 ∨ y = 2 := by omega
      set p : ℕ → Bool := fun x => decide (x ≤ 2)
      have hsplit := sum_split xs p
      have hl := length_split xs p
      set S := xs.filter p
      set Bg := xs.filter (fun x => !p x)
      have hS : ∀ x ∈ S, 0 < x ∧ x ≤ 2 := by
        intro x hx
        have := List.mem_filter.mp hx
        simp [p] at this
        exact ⟨(hxb x this.1).1, this.2⟩
      have hB : ∀ x ∈ Bg, 3 * k ≤ x := by
        intro x hx
        have := List.mem_filter.mp hx
        simp [p] at this
        rcases (hxb x this.1).2.2 with h | h
        · omega
        · exact h
      have hBpos : ∀ x ∈ Bg, 0 < x := fun x hx => by have := hB x hx; omega
      have sS := sum_lb S 2 (by norm_num) hS
      have sS' := sum_ub S 1 (by norm_num) (fun x hx => (hS x hx).1)
      have sB := sum_ub Bg (3 * k) (by omega) hB
      have sB0 : 0 ≤ (Bg.map (fun x : ℕ => (1 : ℚ) / x)).sum := by
        apply List.sum_nonneg; intro z hz
        obtain ⟨x, _, rfl⟩ := List.mem_map.mp hz; positivity
      set sv := (S.map (fun x : ℕ => (1 : ℚ) / x)).sum
      set bv := (Bg.map (fun x : ℕ => (1 : ℚ) / x)).sum
      have hlq : (S.length : ℚ) + Bg.length = k := by exact_mod_cast (by omega : S.length + Bg.length = k)
      have hkpos : (0 : ℚ) < 3 * k := by positivity
      have hBb : bv ≤ (Bg.length : ℚ) / (3 * k) := by exact_mod_cast sB
      -- bv ≤ 1/3
      have hb3 : bv ≤ 1 / 3 := by
        have : (Bg.length : ℚ) ≤ k := by linarith [(by positivity : (0:ℚ) ≤ S.length)]
        calc bv ≤ (Bg.length : ℚ) / (3 * k) := hBb
          _ ≤ k / (3 * k) := by gcongr
          _ = 1 / 3 := by field_simp
      rw [hsplit] at hsum
      have hyv : (1 : ℚ) / y = 1 ∨ (1 : ℚ) / y = 1 / 2 := by
        rcases hy12 with rfl | rfl <;> simp
      -- case on number of small terms
      rcases Nat.lt_or_ge S.length 1 with h0 | h1
      · have : S = [] := List.eq_nil_of_length_eq_zero (by omega)
        have : sv = 0 := by simp [sv, this]
        rcases hyv with h | h <;> linarith
      · rcases Nat.lt_or_ge S.length 2 with h1' | h2
        · -- exactly one small term
          have hSl : S.length = 1 := by omega
          have hBl : Bg.length = k - 1 := by omega
          have hBne : Bg ≠ [] := by intro h; rw [h] at hBl; simp at hBl; omega
          have hbpos := sum_pos Bg hBne hBpos
          obtain ⟨x0, hx0⟩ := List.length_eq_one_iff.mp hSl
          have hx0b := hS x0 (by rw [hx0]; simp)
          have hsv : sv = 1 / x0 := by simp [sv, hx0]
          have hb' : bv < 1 / 2 := by linarith
          rcases (by omega : x0 = 1 ∨ x0 = 2) with rfl | rfl
          · rcases hyv with h | h <;> simp at hsv <;> linarith
          · rcases hyv with h | h <;> simp at hsv <;> norm_num at hsv <;> linarith
        · -- at least two small terms: sv ≥ 1
          have hsv1 : (1 : ℚ) ≤ sv := by
            have : (2 : ℚ) ≤ S.length := by exact_mod_cast h2
            have := sS
            calc (1 : ℚ) ≤ (S.length : ℚ) / 2 := by linarith
              _ ≤ sv := by exact_mod_cast this
          rcases Nat.lt_or_ge Bg.length 1 with hb0 | hb1
          · -- no big terms: S.length = k ≥ 3, sv ≥ 3/2
            have : (3 : ℚ) ≤ S.length := by
              have : S.length = k := by omega
              rw [this]; exact hkq
            have : (3 : ℚ) / 2 ≤ sv := by
              have := sS; calc (3 : ℚ) / 2 ≤ (S.length : ℚ) / 2 := by linarith
                _ ≤ sv := by exact_mod_cast this
            rcases hyv with h | h <;> linarith
          · have hBne : Bg ≠ [] := by intro h; rw [h] at hb1; simp at hb1
            have hbpos := sum_pos Bg hBne hBpos
            rcases hyv with h | h <;> linarith

end RecipRado

namespace RecipRado

theorem Forces.mono {k m n : ℕ} (h : Forces k m) (hmn : m ≤ n) : Forces k n := by
  intro c
  obtain ⟨y, xs, h1, h2, h3, h4, h5⟩ := h c
  exact ⟨y, xs, h1, le_trans h2 hmn, h3,
    fun x hx => ⟨(h4 x hx).1, le_trans (h4 x hx).2.1 hmn, (h4 x hx).2.2⟩, h5⟩

/-- `f₂(k) = 3k²`, stated as: every colouring of `[1,N]` is forced iff `N ≥ 3k²`. -/
theorem iff_of_upper (k : ℕ) (hk : 3 ≤ k) (hu : Forces k (3 * k * k)) (N : ℕ) :
    Forces k N ↔ 3 * k * k ≤ N := by
  constructor
  · intro h
    by_contra hlt
    exact lower k hk (h.mono (by omega))
  · intro h; exact hu.mono h

end RecipRado
