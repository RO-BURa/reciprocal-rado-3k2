import RecipRado.PrimePower.LowerPP

/-! The quantity `ρ(k)` and the general lower bound `f₂(k) ≥ 3k² + ρ(k)` for odd prime powers.

`RedSol k M`: `1/(3k) = 1/x₁ + ⋯ + 1/x_k` with `0 < xᵢ ≤ M`, `xᵢ ≠ 3k²`.
`ρ(k)` is the least `T` with `RedSol k (3k² + T)`; it exists (`redSol_d`, `T = 3k`).
For `k = p^m` every `T < min(ρ(k), k)` gives `¬ Forces k (3k² + T)` (`lower_rho`), so
`f₂(k) ≥ 3k² + ρ(k)` whenever `ρ(k) ≤ k`.  For `p ≥ 5`, `ρ(k) ≤ (k-1)/2` (`k ≡ 1 mod 6`) or
`ρ(k) ≤ k - 2` (`k ≡ 5 mod 6`) by explicit identities.  Author: AI Assistant -/

namespace RecipRado.PP
open RecipRado

def RedSol (k M : ℕ) : Prop :=
  ∃ xs : List ℕ, xs.length = k ∧ (∀ x ∈ xs, 0 < x ∧ x ≤ M ∧ x ≠ 3 * k ^ 2) ∧
    (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / (3 * (k : ℚ))

lemma RedSol.mono {k M M' : ℕ} (h : RedSol k M) (hM : M ≤ M') : RedSol k M' := by
  obtain ⟨xs, h1, h2, h3⟩ := h
  exact ⟨xs, h1, fun x hx => ⟨(h2 x hx).1, le_trans (h2 x hx).2.1 hM, (h2 x hx).2.2⟩, h3⟩

lemma sum_rep2 (a b : ℕ) (x y : ℕ) :
    ((List.replicate a x ++ List.replicate b y).map (fun z : ℕ => (1 : ℚ) / z)).sum
      = a * (1 / (x : ℚ)) + b * (1 / (y : ℚ)) := by
  simp [List.map_replicate, List.sum_replicate, nsmul_eq_mul]

lemma redSol_two (k a b x y M : ℕ) (hab : a + b = k) (hx : 0 < x ∧ x ≤ M ∧ x ≠ 3 * k ^ 2)
    (hy : 0 < y ∧ y ≤ M ∧ y ≠ 3 * k ^ 2)
    (hs : (a : ℚ) * (1 / (x : ℚ)) + b * (1 / (y : ℚ)) = 1 / (3 * (k : ℚ))) : RedSol k M := by
  refine ⟨List.replicate a x ++ List.replicate b y, by simp [hab], ?_, by rw [sum_rep2]; exact hs⟩
  intro z hz
  rcases List.mem_append.mp hz with h | h
  · rw [(List.eq_of_mem_replicate h)]; exact hx
  · rw [(List.eq_of_mem_replicate h)]; exact hy

/-- Family d: `1/(3k) = ((k+1)/2)/(3k(k+1)) + ((k-1)/2)/(3k(k-1))`, so `ρ(k) ≤ 3k` (odd `k ≥ 3`). -/
lemma redSol_d (k : ℕ) (hk : 3 ≤ k) (hodd : k % 2 = 1) : RedSol k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = 2 * j + 1 := ⟨k / 2, by omega⟩
  have hj : 1 ≤ j := by omega
  apply redSol_two _ (j + 1) j (3 * (2 * j + 1) * (2 * j + 2)) (3 * (2 * j + 1) * (2 * j)) _ (by ring)
  · refine ⟨by positivity, by nlinarith, by intro h; nlinarith⟩
  · refine ⟨by positivity, by nlinarith, by intro h; nlinarith⟩
  · have : (1 : ℚ) ≤ j := by exact_mod_cast hj
    push_cast; field_simp; ring

/-- `k ≡ 1 (mod 6)`: `ρ(k) ≤ (k-1)/2`. -/
lemma redSol_a (j : ℕ) (hj : 1 ≤ j) :
    RedSol (6 * j + 1) (3 * (6 * j + 1) ^ 2 + 3 * j) := by
  apply redSol_two _ (2 * j) (4 * j + 1) ((6 * j + 1) * (18 * j + 2)) ((9 * j + 1) * (12 * j + 3)) _
    (by ring)
  · refine ⟨by positivity, by nlinarith, by intro h; nlinarith⟩
  · refine ⟨by positivity, by nlinarith, by intro h; nlinarith⟩
  · have : (1 : ℚ) ≤ j := by exact_mod_cast hj
    push_cast; field_simp; ring

/-- `k ≡ 5 (mod 6)`: `ρ(k) ≤ k - 2`. -/
lemma redSol_b (j : ℕ) :
    RedSol (6 * j + 5) (3 * (6 * j + 5) ^ 2 + (6 * j + 3)) := by
  apply redSol_two _ (2 * j + 1) (4 * j + 4) ((6 * j + 5) * (18 * j + 13)) ((18 * j + 13) * (6 * j + 6)) _
    (by ring)
  · refine ⟨by positivity, by nlinarith, by intro h; nlinarith⟩
  · refine ⟨by positivity, by nlinarith, by intro h; nlinarith⟩
  · push_cast; field_simp; ring

lemma rho_exists (k : ℕ) (hk : 3 ≤ k) (hodd : k % 2 = 1) : ∃ T, RedSol k (3 * k ^ 2 + T) :=
  ⟨3 * k, redSol_d k hk hodd⟩

open Classical in
/-- `ρ(k)`: the least `T` with a solution `1/(3k) = Σ 1/xᵢ`, `xᵢ ≤ 3k² + T`, `xᵢ ≠ 3k²`. -/
noncomputable def rho (k : ℕ) : ℕ :=
  if h : ∃ T, RedSol k (3 * k ^ 2 + T) then Nat.find h else 0

lemma rho_spec (k : ℕ) (hk : 3 ≤ k) (hodd : k % 2 = 1) :
    RedSol k (3 * k ^ 2 + rho k) ∧ ∀ T < rho k, ¬ RedSol k (3 * k ^ 2 + T) := by
  classical
  have h := rho_exists k hk hodd
  unfold rho
  rw [dif_pos h]
  exact ⟨Nat.find_spec h, fun T hT => Nat.find_min h hT⟩

lemma rho_le_of {k T : ℕ} (hk : 3 ≤ k) (hodd : k % 2 = 1) (h : RedSol k (3 * k ^ 2 + T)) :
    rho k ≤ T := by
  classical
  have he := rho_exists k hk hodd
  unfold rho
  rw [dif_pos he]
  exact Nat.find_min' he h

/-- **General lower bound.** For `k = p^m` (`p ≥ 3` prime) and every `T < min(ρ(k), k)`,
`¬ Forces k (3k² + T)`.  Hence `f₂(k) ≥ 3k² + ρ(k)` when `ρ(k) ≤ k`. -/
theorem lower_rho (p m T : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) (hm : 1 ≤ m)
    (hT : T < rho (p ^ m)) (hTk : T < p ^ m) :
    ¬ Forces (p ^ m) (3 * (p ^ m) ^ 2 + T) := by
  have hk3 : 3 ≤ p ^ m := le_trans hp3 (Nat.le_self_pow (by omega) p)
  have hodd : p ^ m % 2 = 1 :=
    Nat.odd_iff.mp ((hp.odd_of_ne_two (by omega)).pow)
  have hno := (rho_spec (p ^ m) hk3 hodd).2 T hT
  apply lower_frame p m T hp hp3 hm hTk
  intro xs hlen hx hsum
  exact hno ⟨xs, hlen, hx, by rw [hsum]⟩

lemma pp_mod6 (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m) :
    p ^ m % 6 = 1 ∨ p ^ m % 6 = 5 := by
  have h2 : p ^ m % 2 = 1 := Nat.odd_iff.mp ((hp.odd_of_ne_two (by omega)).pow)
  have h3 : ¬ 3 ∣ p ^ m := by
    intro h
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp (Nat.prime_three.dvd_of_dvd_pow h)
    omega
  omega

/-- For `p ≥ 5`: `ρ(p^m) ≤ p^m - 2`. -/
theorem rho_le (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m) : rho (p ^ m) ≤ p ^ m - 2 := by
  have hk5 : 5 ≤ p ^ m := le_trans hp5 (Nat.le_self_pow (by omega) p)
  have hodd : p ^ m % 2 = 1 := by have := pp_mod6 p m hp hp5 hm; omega
  rcases pp_mod6 p m hp hp5 hm with h | h
  · obtain ⟨j, hj⟩ : ∃ j, p ^ m = 6 * j + 1 := ⟨p ^ m / 6, by omega⟩
    have hr := redSol_a j (by omega)
    rw [← hj] at hr
    have := rho_le_of (by omega) hodd hr
    omega
  · obtain ⟨j, hj⟩ : ∃ j, p ^ m = 6 * j + 5 := ⟨p ^ m / 6, by omega⟩
    have hr := redSol_b j
    rw [← hj] at hr
    have := rho_le_of (by omega) hodd hr
    omega

/-- **`f₂(p^m) ≥ 3p^{2m} + ρ(p^m)`** for primes `p ≥ 5`: no `T < ρ` is forcing. -/
theorem f2_ge_rho (p m : ℕ) (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 1 ≤ m) :
    ∀ T < rho (p ^ m), ¬ Forces (p ^ m) (3 * (p ^ m) ^ 2 + T) := by
  intro T hT
  have := rho_le p m hp hp5 hm
  exact lower_rho p m T hp (by omega) hm hT (by omega)

/-- Two-value family for `k = n(1 + (n-1)s)` (`n = m + 1`):
`1/(3k) = (ms)/(3k(k-1)) + (k - ms)/(3k² + 3ns)`.  So `ρ(k) ≤ 3ns`. -/
lemma redSol_ns (m s : ℕ) (hm : 1 ≤ m) (hs : 1 ≤ s) :
    RedSol ((m + 1) * (1 + m * s)) (3 * ((m + 1) * (1 + m * s)) ^ 2 + 3 * (m + 1) * s) := by
  set k := (m + 1) * (1 + m * s) with hk
  have hk1 : k = (m + m * s * (m + 1)) + 1 := by rw [hk]; ring
  apply redSol_two k (m * s) (m + 1 + m ^ 2 * s) (3 * k * (m + m * s * (m + 1)))
    (3 * k ^ 2 + 3 * (m + 1) * s) _ (by rw [hk]; ring)
  · refine ⟨by positivity, ?_, ?_⟩
    · have : 3 * k * (m + m * s * (m + 1)) ≤ 3 * k ^ 2 := by
        rw [hk1]; nlinarith
      omega
    · intro h
      have hlt : 3 * k * (m + m * s * (m + 1)) < 3 * k * k :=
        Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
      have hkk : 3 * k * k = 3 * k ^ 2 := by ring
      omega
  · refine ⟨by positivity, le_rfl, ?_⟩
    have : 0 < 3 * (m + 1) * s := by positivity
    omega
  · rw [hk1]; push_cast
    have hm' : (1 : ℚ) ≤ m := by exact_mod_cast hm
    have hs' : (1 : ℚ) ≤ s := by exact_mod_cast hs
    field_simp
    ring

theorem rho_le_ns (m s : ℕ) (hm : 1 ≤ m) (hs : 1 ≤ s) (hodd : ((m + 1) * (1 + m * s)) % 2 = 1) :
    rho ((m + 1) * (1 + m * s)) ≤ 3 * (m + 1) * s := by
  apply rho_le_of _ hodd (redSol_ns m s hm hs)
  have : 2 * 2 ≤ (m + 1) * (1 + m * s) := Nat.mul_le_mul (by omega) (by nlinarith)
  omega

/-- **Prime powers with `m ≥ 2`.** If `1 ≤ j < m` and `j ∣ m` then, for an odd prime `p`,
`ρ(p^m) · (p^j - 1) ≤ 3 p^j (p^(m-j) - 1)`; so `ρ(p^m) < 3 p^m / (p^j - 1)`.
With `j = m/2` (`m` even) this is `ρ(k) ≤ 3√k`. -/
theorem rho_pp_le (p m j : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) (hj : 1 ≤ j) (hjm : j ∣ m)
    (hjlt : j < m) : rho (p ^ m) * (p ^ j - 1) ≤ 3 * p ^ j * (p ^ (m - j) - 1) := by
  have hpj : 3 ≤ p ^ j := le_trans hp3 (Nat.le_self_pow (by omega) p)
  have hdiv : p ^ j - 1 ∣ p ^ (m - j) - 1 := by
    obtain ⟨t, ht⟩ := hjm
    have hmj : m - j = j * (t - 1) := by
      rcases t with _ | t
      · simp at ht; omega
      · rw [ht]; simp [Nat.mul_succ]
    rw [hmj, pow_mul]
    simpa using Nat.sub_dvd_pow_sub_pow (p ^ j) 1 (t - 1)
  obtain ⟨s, hs⟩ := hdiv
  have hpos : 1 ≤ p ^ (m - j) := Nat.one_le_pow _ _ hp.pos
  have hpos2 : p ≤ p ^ (m - j) := Nat.le_self_pow (by omega) p
  have hs1 : 1 ≤ s := by
    rcases Nat.eq_zero_or_pos s with h0 | h0
    · rw [h0, mul_zero] at hs; omega
    · exact h0
  have hk : p ^ m = (p ^ j - 1 + 1) * (1 + (p ^ j - 1) * s) := by
    rw [Nat.sub_add_cancel (by omega), ← hs, Nat.add_sub_cancel' hpos, ← pow_add,
      Nat.add_sub_cancel' hjlt.le]
  have hodd : p ^ m % 2 = 1 := Nat.odd_iff.mp ((hp.odd_of_ne_two (by omega)).pow)
  have := rho_le_ns (p ^ j - 1) s (by omega) hs1 (by rw [← hk]; exact hodd)
  rw [← hk, Nat.sub_add_cancel (by omega)] at this
  calc rho (p ^ m) * (p ^ j - 1) ≤ 3 * p ^ j * s * (p ^ j - 1) := Nat.mul_le_mul_right _ this
    _ = 3 * p ^ j * (p ^ (m - j) - 1) := by rw [hs]; ring

/-- **Even powers:** `ρ(p^(2j)) ≤ 3 p^j = 3√k`, so `ρ(k)/k → 0` along even prime powers. -/
theorem rho_even_pow (p j : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) (hj : 1 ≤ j) :
    rho (p ^ (2 * j)) ≤ 3 * p ^ j := by
  have h := rho_pp_le p (2 * j) j hp hp3 hj ⟨2, by ring⟩ (by omega)
  have hpj : 3 ≤ p ^ j := le_trans hp3 (Nat.le_self_pow (by omega) p)
  rw [show 2 * j - j = j by omega] at h
  have h' : rho (p ^ (2 * j)) * (p ^ j - 1) ≤ (3 * p ^ j) * (p ^ j - 1) := by
    calc _ ≤ _ := h
      _ = (3 * p ^ j) * (p ^ j - 1) := by ring
  exact Nat.le_of_mul_le_mul_right h' (by omega)

/-- **Scaling:** a solution for `k` with all `xᵢ ≤ M` gives one for `c·k` with all `xᵢ ≤ c²·M`
(replace each `1/x` by `c` copies of `1/(c²x)`).  Hence `ρ(ck) ≤ c²·ρ(k)`. -/
lemma RedSol.scale {k M : ℕ} (c : ℕ) (hc : 0 < c) (h : RedSol k M) : RedSol (c * k) (c ^ 2 * M) := by
  obtain ⟨xs, hlen, hx, hsum⟩ := h
  refine ⟨xs.flatMap (fun x => List.replicate c (c ^ 2 * x)), ?_, ?_, ?_⟩
  · rw [List.length_flatMap]
    simp only [List.length_replicate]
    rw [← hlen]
    clear hx hsum hlen
    induction xs with
    | nil => simp
    | cons a L ih => simp [ih]; ring
  · intro y hy
    obtain ⟨x, hxm, hy'⟩ := List.mem_flatMap.mp hy
    rw [List.eq_of_mem_replicate hy']
    obtain ⟨h0, hle, hne⟩ := hx x hxm
    refine ⟨by positivity, Nat.mul_le_mul_left _ hle, ?_⟩
    intro heq
    apply hne
    have : c ^ 2 * x = c ^ 2 * (3 * k ^ 2) := by rw [heq]; ring
    exact Nat.eq_of_mul_eq_mul_left (by positivity) this
  · have hc' : (c : ℚ) ≠ 0 := by exact_mod_cast hc.ne'
    have key : ∀ L : List ℕ, ((L.flatMap (fun x => List.replicate c (c ^ 2 * x))).map
        (fun x : ℕ => (1 : ℚ) / x)).sum = (1 / (c : ℚ)) * (L.map (fun x : ℕ => (1 : ℚ) / x)).sum := by
      intro L
      induction L with
      | nil => simp
      | cons a L ih =>
        rw [List.flatMap_cons, List.map_append, List.sum_append, ih]
        simp only [List.map_replicate, List.sum_replicate, nsmul_eq_mul, List.map_cons,
          List.sum_cons]
        push_cast
        rcases Nat.eq_zero_or_pos a with ha | ha
        · subst ha; simp
        · have ha' : (a : ℚ) ≠ 0 := by exact_mod_cast ha.ne'
          field_simp
    rw [key, hsum]
    push_cast
    field_simp

lemma rho_scale (c k : ℕ) (hc : 1 ≤ c) (hk : 3 ≤ k) (hodd : k % 2 = 1) (hodd' : (c * k) % 2 = 1) :
    rho (c * k) ≤ c ^ 2 * rho k := by
  have h := (rho_spec k hk hodd).1
  have h2 := RedSol.scale c (by omega) h
  have e : c ^ 2 * (3 * k ^ 2 + rho k) = 3 * (c * k) ^ 2 + c ^ 2 * rho k := by ring
  rw [e] at h2
  have hck : 3 ≤ c * k := le_trans hk (Nat.le_mul_of_pos_left _ (by omega))
  exact rho_le_of hck hodd' h2

/-- **Odd powers:** `ρ(p^(2j+1)) ≤ p² · ρ(p^(2j)) ≤ 3 p^(j+2)`. -/
theorem rho_odd_pow (p j : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) (hj : 1 ≤ j) :
    rho (p ^ (2 * j + 1)) ≤ 3 * p ^ (j + 2) := by
  have hodd : ∀ n, p ^ n % 2 = 1 := fun n =>
    Nat.odd_iff.mp ((hp.odd_of_ne_two (by omega)).pow)
  have hk : 3 ≤ p ^ (2 * j) := le_trans hp3 (Nat.le_self_pow (by omega) p)
  have h1 := rho_scale p (p ^ (2 * j)) (by omega) hk (hodd _) (by rw [← pow_succ']; exact hodd _)
  rw [← pow_succ'] at h1
  have h2 := rho_even_pow p j hp hp3 hj
  calc rho (p ^ (2 * j + 1)) ≤ p ^ 2 * rho (p ^ (2 * j)) := h1
    _ ≤ p ^ 2 * (3 * p ^ j) := Nat.mul_le_mul_left _ h2
    _ = 3 * p ^ (j + 2) := by ring

/-- **All exponents `m ≥ 2`:** `ρ(p^m) ≤ 3 p^((m+3)/2)`, so `ρ(p^m)/p^m ≤ 3 p^((3-m)/2) → 0`
as `m → ∞` for every fixed odd prime `p`. -/
theorem rho_pp_sqrt (p m : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) (hm : 2 ≤ m) :
    rho (p ^ m) ≤ 3 * p ^ ((m + 3) / 2) := by
  rcases Nat.even_or_odd m with ⟨j, hj⟩ | ⟨j, hj⟩
  · have h := rho_even_pow p j hp hp3 (by omega)
    rw [show j + j = 2 * j by ring] at hj
    subst hj
    calc rho (p ^ (2 * j)) ≤ 3 * p ^ j := h
      _ ≤ 3 * p ^ ((2 * j + 3) / 2) :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hp.pos (by omega))
  · subst hj
    have h := rho_odd_pow p j hp hp3 (by omega)
    rwa [show (2 * j + 1 + 3) / 2 = j + 2 by omega]

/-- **`ρ(p^m)/p^m → 0` as `m → ∞`** for every fixed odd prime `p`. -/
theorem rho_pp_tendsto (p : ℕ) (hp : p.Prime) (hp3 : 3 ≤ p) :
    Filter.Tendsto (fun m : ℕ => (rho (p ^ m) : ℝ) / (p ^ m : ℝ)) Filter.atTop (nhds 0) := by
  have hp1 : (1 : ℝ) < p := by exact_mod_cast (show 1 < p by omega)
  have hp0 : (0 : ℝ) < p := by linarith
  -- upper bound g m = 3 p² / p^(m/2)
  have hg : Filter.Tendsto (fun m : ℕ => (3 * (p : ℝ) ^ 2) / (p : ℝ) ^ (m / 2)) Filter.atTop (nhds 0) := by
    apply Filter.Tendsto.div_atTop tendsto_const_nhds
    have h2 : Filter.Tendsto (fun m : ℕ => m / 2) Filter.atTop Filter.atTop :=
      Filter.tendsto_atTop_atTop.mpr (fun b => ⟨2 * b, fun a ha => by omega⟩)
    exact (tendsto_pow_atTop_atTop_of_one_lt hp1).comp h2
  apply squeeze_zero' (Filter.Eventually.of_forall (fun m => by positivity)) _ hg
  rw [Filter.eventually_atTop]
  refine ⟨2, fun m hm => ?_⟩
  have hb := rho_pp_sqrt p m hp hp3 hm
  have hb' : (rho (p ^ m) : ℝ) ≤ 3 * (p : ℝ) ^ (m / 2 + 2) := by
    have : (rho (p ^ m) : ℝ) ≤ ((3 * p ^ ((m + 3) / 2) : ℕ) : ℝ) := by exact_mod_cast hb
    push_cast at this
    calc (rho (p ^ m) : ℝ) ≤ 3 * (p : ℝ) ^ ((m + 3) / 2) := this
      _ ≤ 3 * (p : ℝ) ^ (m / 2 + 2) := by
        gcongr
        · exact hp1.le
        · omega
  have hpm : (p : ℝ) ^ m = (p : ℝ) ^ (m / 2) * (p : ℝ) ^ (m - m / 2) := by
    rw [← pow_add]; congr 1; omega
  have hge : (p : ℝ) ^ (m / 2) ≤ (p : ℝ) ^ (m - m / 2) := pow_le_pow_right₀ hp1.le (by omega)
  have hpos : (0 : ℝ) < (p : ℝ) ^ (m / 2) := by positivity
  rw [div_le_div_iff₀ (by positivity) hpos]
  calc (rho (p ^ m) : ℝ) * (p : ℝ) ^ (m / 2) ≤ 3 * (p : ℝ) ^ (m / 2 + 2) * (p : ℝ) ^ (m / 2) := by
        gcongr
    _ = 3 * (p : ℝ) ^ 2 * ((p : ℝ) ^ (m / 2) * (p : ℝ) ^ (m / 2)) := by ring
    _ ≤ 3 * (p : ℝ) ^ 2 * ((p : ℝ) ^ (m / 2) * (p : ℝ) ^ (m - m / 2)) := by gcongr
    _ = 3 * (p : ℝ) ^ 2 * (p : ℝ) ^ m := by rw [hpm]

end RecipRado.PP
