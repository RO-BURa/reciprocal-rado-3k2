import RecipRado.Lower
import RecipRado.PrimePower.PInt

/-! Lower bounds for odd prime powers `k = p^m`:
`f₂(k) ≥ 3k² + 3` for `p ≥ 5` and `f₂(3^m) ≥ 3^(2m+1) + 4`.
Colouring of `[1, 3k² + T]`: blue `[3, 3k-1] ∪ {3k²}`, red the rest (`T = 2`, resp. `3`).
Blue is the `p`-adic argument of Gaiser–Ramezanpour (Thm 3.1); red reduces to `y = 3k`, where
a size estimate and a `p`-adic congruence rule out every solution.  Author: AI Assistant -/

namespace RecipRado.PP
open RecipRado

lemma map_split (L : List ℕ) (f : ℕ → ℚ) (P : ℕ → Bool) :
    (L.map f).sum = ((L.filter P).map f).sum + ((L.filter (fun x => !P x)).map f).sum := by
  induction L with
  | nil => simp
  | cons a L ih => cases hp : P a <;> simp [List.filter_cons, hp, ih] <;> ring

lemma natmap_split (L : List ℕ) (f : ℕ → ℕ) (P : ℕ → Bool) :
    (L.map f).sum = ((L.filter P).map f).sum + ((L.filter (fun x => !P x)).map f).sum := by
  induction L with
  | nil => simp
  | cons a L ih => cases hp : P a <;> simp [List.filter_cons, hp, ih] <;> omega

lemma map_mul_left (L : List ℕ) (f : ℕ → ℚ) (c : ℚ) :
    (L.map (fun x => c * f x)).sum = c * (L.map f).sum := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih]; ring

/-- Sum lower bound term by term. -/
lemma sum_le_sum_of_le (L : List ℕ) (f g : ℕ → ℚ) (h : ∀ x ∈ L, f x ≤ g x) :
    (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons]
    exact add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

lemma natsum_le_of_le (L : List ℕ) (f g : ℕ → ℕ) (h : ∀ x ∈ L, f x ≤ g x) :
    (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

lemma natsum_const (L : List ℕ) (c : ℕ) : (L.map (fun _ => c)).sum = c * L.length := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih]; ring

/-- Size estimate for `Σ 1/x = k/N` with all `x ≤ N + T`, `x ≠ N`:
the total deficit `U = Σ (N - x)` (truncated) is at most `T·(k-1)`. -/
lemma deficit (N T k : ℕ) (hN : 0 < N) (xs : List ℕ) (hlen : xs.length = k)
    (hx : ∀ x ∈ xs, 0 < x ∧ x ≤ N + T ∧ x ≠ N)
    (hsum : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = k / N) :
    (xs.map (fun x => N - x)).sum ≤ T * (k - 1) := by
  have hNq : (0 : ℚ) < N := by exact_mod_cast hN
  -- per-term: 1/x - 1/N ≥ ((N - x) - T·[x > N]) / N²
  set g : ℕ → ℚ := fun x => (((N - x : ℕ) : ℚ) - (if N < x then (T : ℚ) else 0)) / (N : ℚ) ^ 2
  have hterm : ∀ x ∈ xs, g x ≤ (1 : ℚ) / x - 1 / N := by
    intro x hxm
    obtain ⟨h0, h1, h2⟩ := hx x hxm
    have hxq : (0 : ℚ) < x := by exact_mod_cast h0
    simp only [g]
    rcases Nat.lt_or_ge x N with hlt | hge
    · have : ¬ N < x := by omega
      simp only [this, if_false, sub_zero]
      rw [Nat.cast_sub hlt.le]
      have hxN : (x : ℚ) ≤ N := by exact_mod_cast hlt.le
      rw [div_le_iff₀ (by positivity)]
      have : (1 : ℚ) / x - 1 / N = (N - x) / (x * N) := by field_simp
      rw [this, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
      have hNx : (0 : ℚ) ≤ N - x := by linarith
      nlinarith [mul_le_mul_of_nonneg_left hxN hNx]
    · have hgt : N < x := lt_of_le_of_ne hge (Ne.symm h2)
      simp only [hgt, if_true, Nat.sub_eq_zero_of_le hgt.le, Nat.cast_zero, zero_sub]
      have hxT : (x : ℚ) ≤ N + T := by exact_mod_cast h1
      have hNx : (N : ℚ) < x := by exact_mod_cast hgt
      have : (1 : ℚ) / x - 1 / N = -((x - N) / (x * N)) := by field_simp; ring
      rw [this, neg_div, neg_le_neg_iff, div_le_div_iff₀ (by positivity) (by positivity)]
      have e1 : (x : ℚ) - N ≤ T := by linarith
      have e2 : (N : ℚ) ^ 2 ≤ x * N := by nlinarith
      have hT0 : (0 : ℚ) ≤ T := by positivity
      nlinarith [mul_le_mul_of_nonneg_right e1 (sq_nonneg (N : ℚ)), mul_le_mul_of_nonneg_left e2 hT0]
  have hS := sum_le_sum_of_le xs g (fun x => (1 : ℚ) / x - 1 / N) hterm
  have hsub : ∀ L : List ℕ, (L.map (fun x : ℕ => (1 : ℚ) / x - 1 / N)).sum =
      (L.map (fun x : ℕ => (1 : ℚ) / x)).sum - L.length * (1 / N) := by
    intro L
    induction L with
    | nil => simp
    | cons a L ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
      push_cast; ring
  have hzero : (xs.map (fun x : ℕ => (1 : ℚ) / x - 1 / N)).sum = 0 := by
    rw [hsub, hsum, hlen]; field_simp; ring
  rw [hzero] at hS
  -- Σ g ≤ 0 means U ≤ T·r, r = #{x > N}
  have hgs : ∀ L : List ℕ, (L.map g).sum = (((L.map (fun x => N - x)).sum : ℕ) : ℚ) / (N : ℚ) ^ 2
      - (T : ℚ) * ((L.filter (fun x => decide (N < x))).length : ℚ) / (N : ℚ) ^ 2 := by
    intro L
    induction L with
    | nil => simp
    | cons a L ih =>
      simp only [List.map_cons, List.sum_cons, ih, g, List.filter_cons]
      by_cases ha : N < a
      · simp [ha]; ring
      · simp [ha]; ring
  rw [hgs] at hS
  have hN2 : (0 : ℚ) < (N : ℚ) ^ 2 := by positivity
  have hU : (((xs.map (fun x => N - x)).sum : ℕ) : ℚ) ≤
      (T : ℚ) * ((xs.filter (fun x => decide (N < x))).length : ℚ) := by
    have := hS
    rw [sub_nonpos, div_le_div_iff_of_pos_right hN2] at this
    exact this
  -- r ≤ k - 1: some term is below N
  have hr : (xs.filter (fun x => decide (N < x))).length ≤ k - 1 := by
    by_contra hcon
    have hall : (xs.filter (fun x => decide (N < x))).length = xs.length := by
      have := List.length_filter_le (fun x => decide (N < x)) xs
      omega
    have hallgt : ∀ x ∈ xs, N < x := by
      have := List.filter_eq_self.mp (List.Sublist.eq_of_length List.filter_sublist hall)
      intro x hx; simpa using this x hx
    -- then Σ 1/x < k/N
    have hk0 : 0 < k := by
      have := List.length_filter_le (fun x => decide (N < x)) xs
      omega
    have hne : xs ≠ [] := by intro h; rw [h] at hlen; simp at hlen; omega
    have hlt : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum < xs.length * (1 / N) := by
      have : ∀ L : List ℕ, L ≠ [] → (∀ x ∈ L, N < x) →
          (L.map (fun x : ℕ => (1 : ℚ) / x)).sum < L.length * (1 / N) := by
        intro L
        induction L with
        | nil => intro h; exact absurd rfl h
        | cons a L ih =>
          intro _ hL
          have ha : (1 : ℚ) / a < 1 / N := by
            apply one_div_lt_one_div_of_lt hNq; exact_mod_cast hL a (by simp)
          simp only [List.map_cons, List.sum_cons, List.length_cons]
          rcases L with _ | ⟨b, L'⟩
          · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
              List.length_cons, List.length_nil]
            push_cast; linarith
          · have := ih (by simp) (fun x hx => hL x (by simp [hx]))
            push_cast; linarith
      exact this xs hne hallgt
    rw [hsum, hlen] at hlt
    have : (k : ℚ) / N = k * (1 / N) := by ring
    linarith
  have hr' : ((xs.filter (fun x => decide (N < x))).length : ℚ) ≤ ((k - 1 : ℕ) : ℚ) := by
    exact_mod_cast hr
  have : (((xs.map (fun x => N - x)).sum : ℕ) : ℚ) ≤ ((T * (k - 1) : ℕ) : ℚ) := by
    rw [Nat.cast_mul]
    calc _ ≤ (T : ℚ) * ((xs.filter (fun x => decide (N < x))).length : ℚ) := hU
      _ ≤ (T : ℚ) * ((k - 1 : ℕ) : ℚ) := by gcongr
  exact_mod_cast this



/-- All entries equal `a`: the reciprocal sum is `length / a`. -/
lemma sum_all_eq (L : List ℕ) (a : ℕ) (h : ∀ x ∈ L, x = a) :
    (L.map (fun x : ℕ => (1 : ℚ) / x)).sum = L.length * (1 / a) := by
  induction L with
  | nil => simp
  | cons b L ih =>
    have hb := h b (by simp)
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih (fun x hx => h x (by simp [hx])),
      hb]
    push_cast; ring

/-- Red case `y ∈ {1,2}` (Gaiser–Ramezanpour): terms in `{1,2} ∪ [3k, ∞)` cannot sum to `1/y`. -/
lemma small_y (k : ℕ) (hk : 3 ≤ k) (y : ℕ) (hy12 : y = 1 ∨ y = 2) (xs : List ℕ)
    (hlen : xs.length = k) (hxb : ∀ x ∈ xs, 1 ≤ x ∧ (x ≤ 2 ∨ 3 * k ≤ x))
    (hsum : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / y) : False := by
  have hkq : (3 : ℚ) ≤ k := by exact_mod_cast hk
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
    rcases (hxb x this.1).2 with h | h
    · omega
    · exact h
  have hBpos : ∀ x ∈ Bg, 0 < x := fun x hx => by have := hB x hx; omega
  have sS := sum_lb S 2 (by norm_num) hS
  have sB := sum_ub Bg (3 * k) (by omega) hB
  have sB0 : 0 ≤ (Bg.map (fun x : ℕ => (1 : ℚ) / x)).sum := by
    apply List.sum_nonneg; intro z hz
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp hz; positivity
  set sv := (S.map (fun x : ℕ => (1 : ℚ) / x)).sum
  set bv := (Bg.map (fun x : ℕ => (1 : ℚ) / x)).sum
  have hBb : bv ≤ (Bg.length : ℚ) / (3 * k) := by exact_mod_cast sB
  have hb3 : bv ≤ 1 / 3 := by
    have : (Bg.length : ℚ) ≤ k := by
      have : Bg.length ≤ k := by omega
      exact_mod_cast this
    calc bv ≤ (Bg.length : ℚ) / (3 * k) := hBb
      _ ≤ k / (3 * k) := by gcongr
      _ = 1 / 3 := by field_simp
  rw [hsplit] at hsum
  have hyv : (1 : ℚ) / y = 1 ∨ (1 : ℚ) / y = 1 / 2 := by
    rcases hy12 with rfl | rfl <;> simp
  rcases Nat.lt_or_ge S.length 1 with h0 | h1
  · have : S = [] := List.eq_nil_of_length_eq_zero (by omega)
    have : sv = 0 := by simp [sv, this]
    rcases hyv with h | h <;> linarith
  · rcases Nat.lt_or_ge S.length 2 with h1' | h2
    · have hSl : S.length = 1 := by omega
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
    · have hsv1 : (1 : ℚ) ≤ sv := by
        have : (2 : ℚ) ≤ S.length := by exact_mod_cast h2
        calc (1 : ℚ) ≤ (S.length : ℚ) / 2 := by linarith
          _ ≤ sv := by exact_mod_cast sS
      rcases Nat.lt_or_ge Bg.length 1 with hb0 | hb1
      · have : (3 : ℚ) ≤ S.length := by
          have : S.length = k := by omega
          rw [this]; exact hkq
        have : (3 : ℚ) / 2 ≤ sv := by
          calc (3 : ℚ) / 2 ≤ (S.length : ℚ) / 2 := by linarith
            _ ≤ sv := by exact_mod_cast sS
        rcases hyv with h | h <;> linarith
      · have hBne : Bg ≠ [] := by intro h; rw [h] at hb1; simp at hb1
        have hbpos := sum_pos Bg hBne hBpos
        rcases hyv with h | h <;> linarith


/-- If `K ∣ x`, `K ∣ N`, `x ≤ N + T`, `x ≠ N`, `T < K`, then `x < N` and `K ≤ N - x`. -/
lemma dvd_gap (K N T x : ℕ) (hK : 0 < K) (hKN : K ∣ N) (hKx : K ∣ x) (hle : x ≤ N + T)
    (hne : x ≠ N) (hT : T < K) : x < N ∧ K ≤ N - x := by
  obtain ⟨n, rfl⟩ := hKN
  obtain ⟨a, rfl⟩ := hKx
  have ha : a < n := by
    by_contra hc
    rcases Nat.eq_or_lt_of_le (not_lt.mp hc) with h | h
    · exact hne (by rw [h])
    · have : K * (n + 1) ≤ K * a := Nat.mul_le_mul_left _ (by omega)
      nlinarith
  have : K * (a + 1) ≤ K * n := Nat.mul_le_mul_left _ (by omega)
  have h2 : K * (a + 1) = K * a + K := by ring
  constructor
  · nlinarith
  · omega

/-- Red case `y = 3k` for `k = p^m`, `p ≥ 5`, on `[1, 3k² + 2]`. -/
lemma y3k_ge5 (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m) (xs : List ℕ)
    (hlen : xs.length = p ^ m)
    (hx : ∀ x ∈ xs, 0 < x ∧ x ≤ 3 * (p ^ m) ^ 2 + 2 ∧ x ≠ 3 * (p ^ m) ^ 2)
    (hsum : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / (3 * ((p ^ m : ℕ) : ℚ))) : False := by
  have hk5 : 5 ≤ p ^ m := le_trans hp5 (Nat.le_self_pow (by omega) p)
  have hkcast : ((p ^ m : ℕ) : ℚ) = (p : ℚ) ^ m := by push_cast; ring
  set k := p ^ m with hkdef
  set N := 3 * k ^ 2 with hN
  have hNpos : 0 < N := by positivity
  have hkq : (0 : ℚ) < k := by exact_mod_cast (by omega : 0 < k)
  have hpq : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hsum' : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = k / N := by
    rw [hsum, hN]; push_cast; field_simp
  have hU := deficit N 2 k hNpos xs hlen hx hsum'
  set f : ℕ → ℚ := fun x => (1 : ℚ) / x with hf
  set D := xs.filter (fun x => decide (k ∣ x)) with hD
  set R := xs.filter (fun x => !decide (k ∣ x)) with hR
  have hkN : k ∣ N := ⟨3 * k, by rw [hN]; ring⟩
  have hDlt : ∀ x ∈ D, x < N ∧ k ≤ N - x := by
    intro x hxD
    obtain ⟨hxm, hdk⟩ := List.mem_filter.mp hxD
    simp at hdk
    obtain ⟨_, hle, hne⟩ := hx x hxm
    exact dvd_gap k N 2 x (by omega) hkN hdk hle hne (by omega)
  have h1 : (xs.map (fun x => N - x)).sum = (D.map (fun x => N - x)).sum
      + (R.map (fun x => N - x)).sum := natmap_split xs (fun x => N - x) (fun x => decide (k ∣ x))
  have hDU : (D.map (fun x => N - x)).sum ≤ 2 * (k - 1) := by
    calc (D.map (fun x => N - x)).sum ≤ (xs.map (fun x => N - x)).sum := by
          rw [h1]; exact Nat.le_add_right _ _
      _ ≤ 2 * (k - 1) := hU
  have hDk : k * D.length ≤ 2 * (k - 1) := by
    have h2 := natsum_le_of_le D (fun _ => k) (fun x => N - x) (fun x hx => (hDlt x hx).2)
    rw [natsum_const] at h2
    exact le_trans h2 hDU
  have hD1 : D.length ≤ 1 := by
    by_contra hc
    have : k * 2 ≤ k * D.length := Nat.mul_le_mul_left _ (by omega)
    omega
  -- p-adic part
  have hsp : (xs.map f).sum = (D.map f).sum + (R.map f).sum := sum_split xs _
  have hmul : (k : ℚ) * ((D.map f).sum + (R.map f).sum) = 1 / 3 := by
    rw [← hsp]; simp only [hf]; rw [hsum]; field_simp
  have hRp : PInt p ((k : ℚ) * (R.map f).sum / p) := by
    have heq : (k : ℚ) * (R.map f).sum / p = (R.map (fun x : ℕ => (p : ℚ) ^ m / x / p)).sum := by
      have hf' : (fun x : ℕ => (p : ℚ) ^ m / x / p) = (fun x : ℕ => (p : ℚ) ^ m / p * f x) := by
        funext x; simp only [hf]; ring
      rw [hf', map_mul_left R f, hkcast]; ring
    rw [heq]
    apply PInt.list_sum hp
    intro q hq
    obtain ⟨x, hxR, rfl⟩ := List.mem_map.mp hq
    obtain ⟨hxm, hnd⟩ := List.mem_filter.mp hxR
    simp at hnd
    exact PInt.pow_div_of_not_dvd hp (hx x hxm).1 hnd
  have hp1 : 1 < p := hp.one_lt
  rcases Nat.lt_or_ge D.length 1 with h0 | hD1'
  · have hDnil : D = [] := List.eq_nil_of_length_eq_zero (by omega)
    rw [hDnil] at hmul
    simp only [List.map_nil, List.sum_nil, zero_add] at hmul
    have h3 : PInt p (((1 : ℕ) : ℚ) / ((p ^ 1 : ℕ) : ℚ)) := by
      have := hRp.mul hp (PInt.nat 3 hp.two_le)
      convert this using 1
      rw [hmul]; push_cast; field_simp
    have := Nat.le_of_dvd (by norm_num) (PInt.dvd_of_div_pow hp h3)
    simp at this; omega
  · obtain ⟨x0, hx0⟩ := List.length_eq_one_iff.mp (by omega : D.length = 1)
    have hx0D : x0 ∈ D := by rw [hx0]; simp
    obtain ⟨hx0N, hkx0⟩ := hDlt x0 hx0D
    have hgap : N - x0 ≤ 2 * (k - 1) := by
      have := hDU; rw [hx0] at this; simpa using this
    have hdvd : k ∣ N - x0 := by
      have := (List.mem_filter.mp hx0D).2; simp at this
      exact Nat.dvd_sub hkN this
    obtain ⟨b, hb⟩ := hdvd
    have hb1 : b = 1 := by
      rcases b with _ | _ | b
      · simp at hb; omega
      · rfl
      · exfalso
        have : k * 2 ≤ k * (b + 1 + 1) := Nat.mul_le_mul_left _ (by omega)
        omega
    rw [hb1, mul_one] at hb
    have hx0q : (x0 : ℚ) = 3 * (k : ℚ) ^ 2 - k := by
      have : x0 = N - k := by omega
      rw [this, Nat.cast_sub (by omega), hN]; push_cast; ring
    rw [hx0] at hmul
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, hf] at hmul
    have h3k1 : (3 : ℚ) * k - 1 ≠ 0 := by
      have : (5 : ℚ) ≤ k := by exact_mod_cast hk5
      linarith
    have hx0ne : (x0 : ℚ) ≠ 0 := by
      have : (0 : ℚ) < x0 := by exact_mod_cast (hx x0 (List.mem_filter.mp hx0D).1).1
      exact this.ne'
    have h3 : PInt p (((3 * k - 4 : ℕ) : ℚ) / ((p ^ 1 : ℕ) : ℚ)) := by
      have := hRp.mul hp (PInt.nat (3 * (3 * k - 1)) hp.two_le)
      convert this using 1
      have hR' : (k : ℚ) * (R.map f).sum = 1 / 3 - k / x0 := by
        have := hmul; rw [mul_add, mul_one_div] at this; linarith [this]
      rw [hR', hx0q]
      push_cast [Nat.cast_sub (show 4 ≤ 3 * k by omega), Nat.cast_sub (show 1 ≤ 3 * k by omega)]
      have hk0 : (k : ℚ) ≠ 0 := hkq.ne'
      have : (3 : ℚ) * k ^ 2 - k = k * (3 * k - 1) := by ring
      rw [this]
      field_simp
      ring
    have hp34 : p ∣ 3 * k - 4 := by simpa using PInt.dvd_of_div_pow hp h3
    have hp3k : p ∣ 3 * k := Dvd.dvd.mul_left (dvd_pow_self p (by omega)) 3
    have h4 : p ∣ 4 := by
      have := Nat.dvd_sub hp3k hp34
      rwa [show 3 * k - (3 * k - 4) = 4 by omega] at this
    have := Nat.le_of_dvd (by norm_num) h4
    omega


/-- Red case `y = 3k` for `k = 3^m`, `m ≥ 2`, on `[1, 3k² + 3]`. -/
lemma y3k_3 (m : ℕ) (hm : 2 ≤ m) (xs : List ℕ)
    (hlen : xs.length = 3 ^ m)
    (hx : ∀ x ∈ xs, 0 < x ∧ x ≤ 3 * (3 ^ m) ^ 2 + 3 ∧ x ≠ 3 * (3 ^ m) ^ 2)
    (hsum : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / (3 * ((3 ^ m : ℕ) : ℚ))) : False := by
  have hp : Nat.Prime 3 := Nat.prime_three
  have hk9 : 9 ≤ 3 ^ m := by
    calc 9 = 3 ^ 2 := by norm_num
      _ ≤ 3 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have hKcast : ((3 * 3 ^ m : ℕ) : ℚ) = (3 : ℚ) ^ (m + 1) := by push_cast; ring
  set k := 3 ^ m with hkdef
  set N := 3 * k ^ 2 with hN
  set K := 3 * k with hK
  have hNpos : 0 < N := by positivity
  have hkq : (0 : ℚ) < k := by exact_mod_cast (by omega : 0 < k)
  have hsum' : (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = k / N := by
    rw [hsum, hN]; push_cast; field_simp
  have hU := deficit N 3 k hNpos xs hlen hx hsum'
  set f : ℕ → ℚ := fun x => (1 : ℚ) / x with hf
  set D := xs.filter (fun x => decide (K ∣ x)) with hD
  set R := xs.filter (fun x => !decide (K ∣ x)) with hR
  have hKN : K ∣ N := ⟨k, by rw [hN, hK]; ring⟩
  have hDlt : ∀ x ∈ D, x < N ∧ K ≤ N - x := by
    intro x hxD
    obtain ⟨hxm, hdk⟩ := List.mem_filter.mp hxD
    simp at hdk
    obtain ⟨_, hle, hne⟩ := hx x hxm
    exact dvd_gap K N 3 x (by omega) hKN hdk hle hne (by omega)
  have h1 : (xs.map (fun x => N - x)).sum = (D.map (fun x => N - x)).sum
      + (R.map (fun x => N - x)).sum := natmap_split xs (fun x => N - x) (fun x => decide (K ∣ x))
  have hDU : (D.map (fun x => N - x)).sum ≤ 3 * (k - 1) := by
    calc (D.map (fun x => N - x)).sum ≤ (xs.map (fun x => N - x)).sum := by
          rw [h1]; exact Nat.le_add_right _ _
      _ ≤ 3 * (k - 1) := hU
  have hDk : K * D.length ≤ 3 * (k - 1) := by
    have h2 := natsum_le_of_le D (fun _ => K) (fun x => N - x) (fun x hx => (hDlt x hx).2)
    rw [natsum_const] at h2
    exact le_trans h2 hDU
  have hD0 : D = [] := by
    apply List.eq_nil_of_length_eq_zero
    by_contra hc
    have : K * 1 ≤ K * D.length := Nat.mul_le_mul_left _ (by omega)
    omega
  have hsp : (xs.map f).sum = (D.map f).sum + (R.map f).sum := sum_split xs _
  rw [hD0] at hsp
  simp only [List.map_nil, List.sum_nil, zero_add] at hsp
  have hmul : (K : ℚ) * (R.map f).sum = 1 := by
    rw [← hsp]; simp only [hf]; rw [hsum, hK]; push_cast; field_simp
  have hRp : PInt 3 ((K : ℚ) * (R.map f).sum / 3) := by
    have heq : (K : ℚ) * (R.map f).sum / 3
        = (R.map (fun x : ℕ => ((3 : ℕ) : ℚ) ^ (m + 1) / x / ((3 : ℕ) : ℚ))).sum := by
      have hf' : (fun x : ℕ => ((3 : ℕ) : ℚ) ^ (m + 1) / x / ((3 : ℕ) : ℚ))
          = (fun x : ℕ => (3 : ℚ) ^ (m + 1) / 3 * f x) := by
        funext x; simp only [hf]; push_cast; ring
      rw [hf', map_mul_left R f, hK, hKcast]; ring
    rw [heq]
    apply PInt.list_sum hp
    intro q hq
    obtain ⟨x, hxR, rfl⟩ := List.mem_map.mp hq
    obtain ⟨hxm, hnd⟩ := List.mem_filter.mp hxR
    simp at hnd
    apply PInt.pow_div_of_not_dvd hp (hx x hxm).1
    rw [pow_succ, mul_comm]; exact hnd
  rw [hmul] at hRp
  have h3 : PInt 3 (((1 : ℕ) : ℚ) / ((3 ^ 1 : ℕ) : ℚ)) := by
    convert hRp using 1
  have := Nat.le_of_dvd (by norm_num) (PInt.dvd_of_div_pow hp h3)
  norm_num at this


set_option maxHeartbeats 1000000 in
/-- The colouring blue `[3, 3k-1] ∪ {3k²}`, red the rest of `[1, 3k² + T]`, for `k = p^m`,
has no monochromatic solution, provided the red case `y = 3k` is excluded (`h3k`). -/
theorem lower_frame (p m T : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) (hm : 1 ≤ m) (hTk : T < p ^ m)
    (h3k : ∀ xs : List ℕ, xs.length = p ^ m →
      (∀ x ∈ xs, 0 < x ∧ x ≤ 3 * (p ^ m) ^ 2 + T ∧ x ≠ 3 * (p ^ m) ^ 2) →
      (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / (3 * ((p ^ m : ℕ) : ℚ)) → False) :
    ¬ Forces (p ^ m) (3 * (p ^ m) ^ 2 + T) := by
  intro hF
  have hk3 : 3 ≤ p ^ m := le_trans hp3 (Nat.le_self_pow (by omega) p)
  have hkcast : ((p ^ m : ℕ) : ℚ) = (p : ℚ) ^ m := by push_cast; ring
  have h3kp : 3 * p ^ m ≤ p ^ (m + 1) := by rw [pow_succ, mul_comm 3]; exact Nat.mul_le_mul_left _ hp3
  obtain ⟨y, xs, hy1, hyM, hlen, hxs, hsum⟩ :=
    hF (fun x => decide ((3 ≤ x ∧ x < 3 * p ^ m) ∨ x = 3 * (p ^ m) ^ 2))
  set k := p ^ m with hkdef
  set N := 3 * k ^ 2 with hN
  set f : ℕ → ℚ := fun x => (1 : ℚ) / x with hf
  have hkq : (3 : ℚ) ≤ k := by exact_mod_cast hk3
  have hkN : 3 * k ≤ N := by rw [hN]; nlinarith
  by_cases hyc : (3 ≤ y ∧ y < 3 * k) ∨ y = N
  · -- blue
    have hxb : ∀ x ∈ xs, 0 < x ∧ ((3 ≤ x ∧ x < 3 * k) ∨ x = N) := by
      intro x hx
      obtain ⟨a, _, c⟩ := hxs x hx
      have hcy : decide ((3 ≤ y ∧ y < 3 * k) ∨ y = N) = true := decide_eq_true hyc
      rw [hcy] at c
      exact ⟨a, of_decide_eq_true c⟩
    rcases hyc with ⟨hy3, hy3k⟩ | hyN
    · -- y small: the `p`-adic argument
      set L1 := xs.filter (fun x => decide (x = N)) with hL1
      set L2 := xs.filter (fun x => !decide (x = N)) with hL2
      have hsp : (xs.map f).sum = (L1.map f).sum + (L2.map f).sum := sum_split xs _
      have hL1N : ∀ x ∈ L1, x = N := fun x hx => by simpa using (List.mem_filter.mp hx).2
      have hL1s : (L1.map f).sum = L1.length * (1 / N) := sum_all_eq L1 N hL1N
      have hL2p : PInt p ((k : ℚ) * (L2.map f).sum) := by
        have heq : (k : ℚ) * (L2.map f).sum = (L2.map (fun x : ℕ => (p : ℚ) ^ m / x)).sum := by
          have hf' : (fun x : ℕ => (p : ℚ) ^ m / x) = (fun x : ℕ => (p : ℚ) ^ m * f x) := by
            funext x; simp only [hf]; ring
          rw [hf', map_mul_left L2 f, hkcast]
        rw [heq]
        apply PInt.list_sum hp
        intro q hq
        obtain ⟨x, hxL, rfl⟩ := List.mem_map.mp hq
        obtain ⟨hxm, hne⟩ := List.mem_filter.mp hxL
        simp at hne
        obtain ⟨hx0, hxc⟩ := hxb x hxm
        have : x < 3 * k := by rcases hxc with h | h; exact h.2; exact absurd h hne
        exact PInt.pow_div hp hx0 (by omega)
      have hyp : PInt p ((p : ℚ) ^ m / y) := PInt.pow_div hp (by omega) (by omega)
      have hNq : (N : ℚ) = 3 * (k : ℚ) ^ 2 := by rw [hN]; push_cast; ring
      have hk0 : (k : ℚ) ≠ 0 := by positivity
      have hlp : PInt p ((L1.length : ℚ) / ((p ^ m : ℕ) : ℚ)) := by
        have := (hyp.sub hp hL2p).mul hp (PInt.nat 3 hp.two_le)
        convert this using 1
        have e1 : (k : ℚ) * ((L1.length : ℚ) * (1 / N)) = (p : ℚ) ^ m / y - k * (L2.map f).sum := by
          rw [← hkcast, ← hL1s]
          have := hsum; rw [hsp] at this
          have hy0 : (y : ℚ) ≠ 0 := by positivity
          rw [div_eq_mul_one_div, ← this]; ring
        rw [← e1, hNq, hkcast]; field_simp; ring
      have hdvd := PInt.dvd_of_div_pow hp hlp
      have hl_le : L1.length ≤ k := by rw [← hlen]; exact List.length_filter_le _ _
      obtain ⟨t, ht⟩ := hdvd
      rcases t with _ | _ | t
      · -- no copies of `N`: all terms below `3k`
        have hall : ∀ x ∈ xs, 0 < x ∧ x ≤ 3 * k - 1 := by
          intro x hx
          obtain ⟨hx0, hxc⟩ := hxb x hx
          refine ⟨hx0, ?_⟩
          rcases hxc with h | h
          · omega
          · exfalso
            have hmem : x ∈ L1 := List.mem_filter.mpr ⟨hx, by simp [h]⟩
            have hl0 : L1.length = 0 := by rw [ht]; ring
            rw [List.length_eq_zero_iff] at hl0
            rw [hl0] at hmem
            exact List.not_mem_nil hmem
        have h1 := sum_lb xs (3 * k - 1) (by omega) hall
        rw [hsum, hlen] at h1
        have h3k : ((3 * k - 1 : ℕ) : ℚ) = 3 * k - 1 := by
          rw [Nat.cast_sub (by omega)]; push_cast; ring
        rw [h3k] at h1
        have hy3q : (3 : ℚ) ≤ y := by exact_mod_cast hy3
        have : (1 : ℚ) / y ≤ 1 / 3 := one_div_le_one_div_of_le (by norm_num) hy3q
        have h2 : (1 : ℚ) / 3 < k / (3 * k - 1) := by
          rw [div_lt_div_iff₀ (by norm_num) (by linarith)]; linarith
        linarith
      · -- all terms equal `N`: then `y = 3k`
        have hl : L1.length = xs.length := by rw [ht, hlen]; ring
        have hall : ∀ x ∈ xs, x = N := by
          have := List.filter_eq_self.mp (List.Sublist.eq_of_length List.filter_sublist hl)
          intro x hx; simpa using this x hx
        have := sum_all_eq xs N hall
        rw [hsum, hlen, hNq] at this
        have hy0 : (y : ℚ) ≠ 0 := by positivity
        have hyk : (y : ℚ) = 3 * k := by field_simp at this; nlinarith
        have : y = 3 * k := by exact_mod_cast hyk
        omega
      · exfalso
        have : p ^ m * 2 ≤ p ^ m * (t + 1 + 1) := Nat.mul_le_mul_left _ (by omega)
        omega
    · -- y = N: every term is at most `N`
      have hall : ∀ x ∈ xs, 0 < x ∧ x ≤ N := by
        intro x hx
        obtain ⟨hx0, hxc⟩ := hxb x hx
        exact ⟨hx0, by rcases hxc with h | h <;> omega⟩
      have h1 := sum_lb xs N (by omega) hall
      rw [hsum, hlen, hyN] at h1
      have hNq : (0 : ℚ) < N := by exact_mod_cast (by omega : 0 < N)
      rw [div_le_div_iff_of_pos_right hNq] at h1
      linarith
  · -- red
    have hxr : ∀ x ∈ xs, 0 < x ∧ x ≤ N + T ∧ ¬ ((3 ≤ x ∧ x < 3 * k) ∨ x = N) := by
      intro x hx
      obtain ⟨a, b, c⟩ := hxs x hx
      have hcy : decide ((3 ≤ y ∧ y < 3 * k) ∨ y = N) = false := decide_eq_false hyc
      rw [hcy] at c
      exact ⟨a, b, of_decide_eq_false c⟩
    rcases Nat.lt_or_ge y 3 with hy2 | hy3
    · exact small_y k hk3 y (by omega) xs hlen
        (fun x hx => ⟨(hxr x hx).1, by have := (hxr x hx).2.2; omega⟩) hsum
    · have hy3k : 3 * k ≤ y := by
        by_contra hc; exact hyc (Or.inl ⟨hy3, by omega⟩)
      rcases Nat.eq_or_lt_of_le hy3k with hyk | hyk
      · apply h3k xs hlen (fun x hx => ⟨(hxr x hx).1, (hxr x hx).2.1, fun h => (hxr x hx).2.2 (Or.inr h)⟩)
        rw [hsum, ← hyk]; push_cast; ring
      · have hall : ∀ x ∈ xs, 0 < x ∧ x ≤ N + T := fun x hx => ⟨(hxr x hx).1, (hxr x hx).2.1⟩
        have h1 := sum_lb xs (N + T) (by omega) hall
        rw [hsum, hlen] at h1
        have hyq : (3 * k + 1 : ℚ) ≤ y := by exact_mod_cast hyk
        have h2 : (1 : ℚ) / y ≤ 1 / (3 * k + 1) := one_div_le_one_div_of_le (by positivity) hyq
        have h3 : (k : ℚ) / ((N + T : ℕ) : ℚ) ≤ 1 / (3 * k + 1) := le_trans h1 h2
        rw [div_le_div_iff₀ (by positivity) (by positivity)] at h3
        have hNq : ((N + T : ℕ) : ℚ) = 3 * (k : ℚ) ^ 2 + T := by rw [hN]; push_cast; ring
        rw [hNq] at h3
        have hTq : (T : ℚ) + 1 ≤ k := by exact_mod_cast hTk
        nlinarith

/-- **`f₂(p^m) ≥ 3p^{2m} + 3`** for primes `p ≥ 5`. -/
theorem lower_pp_ge5 (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m) :
    ¬ Forces (p ^ m) (3 * (p ^ m) ^ 2 + 2) :=
  lower_frame p m 2 hp (by omega) hm
    (by have := le_trans hp5 (Nat.le_self_pow (by omega : m ≠ 0) p); omega)
    (fun xs hlen hx hsum => y3k_ge5 p m hp hp5 hm xs hlen hx hsum)

/-- **`f₂(3^m) ≥ 3^{2m+1} + 4`** for `m ≥ 2`. -/
theorem lower_pp_3 (m : ℕ) (hm : 2 ≤ m) : ¬ Forces (3 ^ m) (3 * (3 ^ m) ^ 2 + 3) :=
  lower_frame 3 m 3 Nat.prime_three le_rfl (by omega)
    (by
      calc 3 < 3 ^ 2 := by norm_num
        _ ≤ 3 ^ m := Nat.pow_le_pow_right (by norm_num) hm)
    (fun xs hlen hx hsum => y3k_3 m hm xs hlen hx hsum)

end RecipRado.PP
