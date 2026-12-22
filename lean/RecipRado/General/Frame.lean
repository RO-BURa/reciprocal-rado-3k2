import RecipRado.Basic

/-! General framework: colourings with no monochromatic solution, and how an
explicit identity contradicts them.  Author: AI Assistant -/

namespace RecipRado.Gen

/-- `c` has no monochromatic solution of `1/x₁+⋯+1/x_k = 1/y` in `[1,N]`. -/
def NoSol (c : ℕ → Bool) (k N : ℕ) : Prop :=
  ∀ (y : ℕ) (xs : List ℕ), 1 ≤ y → y ≤ N → xs.length = k →
    (∀ x ∈ xs, 1 ≤ x ∧ x ≤ N ∧ c x = c y) →
    (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / y → False

theorem forces_of_noSol {k N : ℕ} (h : ∀ c, ¬ NoSol c k N) : Forces k N := by
  intro c
  by_contra hc
  apply h c
  intro y xs hy1 hyN hlen hxs hsum
  exact hc ⟨y, xs, hy1, hyN, hlen, hxs, hsum⟩

/-- Swapping the two colours. -/
theorem NoSol.neg {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) : NoSol (fun x => !c x) k N := by
  intro y xs hy1 hyN hlen hxs hsum
  refine h y xs hy1 hyN hlen (fun x hx => ⟨(hxs x hx).1, (hxs x hx).2.1, ?_⟩) hsum
  have := (hxs x hx).2.2
  simpa using this

/-- An identity `1/y = Σ nᵢ/xᵢ` with `Σ nᵢ = k`, all values in `[1,N]` and of the colour of `y`
contradicts `NoSol`. -/
theorem sol {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) (y : ℕ) (parts : List (ℕ × ℕ))
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (hcount : (parts.map Prod.fst).sum = k)
    (hrange : ∀ p ∈ parts, 1 ≤ p.2 ∧ p.2 ≤ N)
    (hsum : (parts.map (fun p => (p.1 : ℚ) * (1 / p.2))).sum = 1 / y)
    (hcol : ∀ p ∈ parts, c p.2 = c y) : False := by
  let I : Iden := ⟨y, 1, parts⟩
  apply h y I.xs hy1 hyN
  · rw [length_xs]; exact hcount
  · intro x hx
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp (mem_xs hx)
    exact ⟨(hrange p hp).1, (hrange p hp).2, hcol p hp⟩
  · rw [sum_xs]; exact hsum

theorem sol1 {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N)
    (hk : n₁ = k) (hs : (n₁ : ℚ) / x₁ = 1 / y) (c1 : c x₁ = c y) : False := by
  apply sol h y [(n₁, x₁)] hy1 hyN
  · simp [hk]
  · intro p hp; simp at hp; subst hp; exact ⟨h1, h1N⟩
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    rw [← hs]; ring
  · intro p hp; simp at hp; subst hp; exact c1

theorem sol2 {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ n₂ x₂ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N) (h2 : 1 ≤ x₂) (h2N : x₂ ≤ N)
    (hk : n₁ + n₂ = k) (hs : (n₁ : ℚ) / x₁ + n₂ / x₂ = 1 / y)
    (c1 : c x₁ = c y) (c2 : c x₂ = c y) : False := by
  apply sol h y [(n₁, x₁), (n₂, x₂)] hy1 hyN
  · simp [hk]
  · intro p hp; simp at hp; rcases hp with rfl | rfl <;> simp_all
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    rw [← hs]; ring
  · intro p hp; simp at hp; rcases hp with rfl | rfl <;> simp_all

theorem sol3 {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ n₂ x₂ n₃ x₃ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N) (h2 : 1 ≤ x₂) (h2N : x₂ ≤ N)
    (h3 : 1 ≤ x₃) (h3N : x₃ ≤ N)
    (hk : n₁ + n₂ + n₃ = k) (hs : (n₁ : ℚ) / x₁ + n₂ / x₂ + n₃ / x₃ = 1 / y)
    (c1 : c x₁ = c y) (c2 : c x₂ = c y) (c3 : c x₃ = c y) : False := by
  apply sol h y [(n₁, x₁), (n₂, x₂), (n₃, x₃)] hy1 hyN
  · simp [← hk, add_assoc]
  · intro p hp; simp at hp; rcases hp with rfl | rfl | rfl <;> simp_all
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    rw [← hs]; ring
  · intro p hp; simp at hp; rcases hp with rfl | rfl | rfl <;> simp_all

theorem sol4 {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ n₂ x₂ n₃ x₃ n₄ x₄ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N) (h2 : 1 ≤ x₂) (h2N : x₂ ≤ N)
    (h3 : 1 ≤ x₃) (h3N : x₃ ≤ N) (h4 : 1 ≤ x₄) (h4N : x₄ ≤ N)
    (hk : n₁ + n₂ + n₃ + n₄ = k)
    (hs : (n₁ : ℚ) / x₁ + n₂ / x₂ + n₃ / x₃ + n₄ / x₄ = 1 / y)
    (c1 : c x₁ = c y) (c2 : c x₂ = c y) (c3 : c x₃ = c y) (c4 : c x₄ = c y) : False := by
  apply sol h y [(n₁, x₁), (n₂, x₂), (n₃, x₃), (n₄, x₄)] hy1 hyN
  · simp [← hk, add_assoc]
  · intro p hp; simp at hp; rcases hp with rfl | rfl | rfl | rfl <;> simp_all
  · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    rw [← hs]; ring
  · intro p hp; simp at hp; rcases hp with rfl | rfl | rfl | rfl <;> simp_all

/-- (★) `1/a = k · 1/(ka)`: `a` and `ka` have different colours when `ka ≤ N`. -/
theorem star {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {a : ℕ} (ha : 1 ≤ a) (haN : k * a ≤ N)
    (hk : 1 ≤ k) : c (k * a) ≠ c a := by
  intro hc
  apply sol h a [(k, k * a)] ha (le_trans (by nlinarith) haN) (by simp)
  · intro p hp; simp at hp; subst hp; exact ⟨by nlinarith, haN⟩
  · simp
    have : (k : ℚ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
    have : (a : ℚ) ≠ 0 := by exact_mod_cast (by omega : a ≠ 0)
    field_simp
  · intro p hp; simp at hp; subst hp; exact hc

/-! Versions with the identity cross-multiplied in `ℕ` (cheap to check by `ring`). -/

theorem sol1n {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N)
    (hk : n₁ = k) (hs : n₁ * y = x₁) (c1 : c x₁ = c y) : False := by
  apply sol1 h hy1 hyN h1 h1N hk _ c1
  have hy : (y : ℚ) ≠ 0 := by exact_mod_cast (by omega : y ≠ 0)
  have hx : (x₁ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₁ ≠ 0)
  have : ((n₁ * y : ℕ) : ℚ) = x₁ := by exact_mod_cast hs
  push_cast at this
  field_simp; linarith

theorem sol2n {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ n₂ x₂ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N) (h2 : 1 ≤ x₂) (h2N : x₂ ≤ N)
    (hk : n₁ + n₂ = k) (hs : (n₁ * x₂ + n₂ * x₁) * y = x₁ * x₂)
    (c1 : c x₁ = c y) (c2 : c x₂ = c y) : False := by
  apply sol2 h hy1 hyN h1 h1N h2 h2N hk _ c1 c2
  have hy : (y : ℚ) ≠ 0 := by exact_mod_cast (by omega : y ≠ 0)
  have hx1 : (x₁ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₁ ≠ 0)
  have hx2 : (x₂ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₂ ≠ 0)
  have : (((n₁ * x₂ + n₂ * x₁) * y : ℕ) : ℚ) = ((x₁ * x₂ : ℕ) : ℚ) := by exact_mod_cast hs
  push_cast at this
  field_simp; linarith

theorem sol3n {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ n₂ x₂ n₃ x₃ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N) (h2 : 1 ≤ x₂) (h2N : x₂ ≤ N)
    (h3 : 1 ≤ x₃) (h3N : x₃ ≤ N) (hk : n₁ + n₂ + n₃ = k)
    (hs : (n₁ * x₂ * x₃ + n₂ * x₁ * x₃ + n₃ * x₁ * x₂) * y = x₁ * x₂ * x₃)
    (c1 : c x₁ = c y) (c2 : c x₂ = c y) (c3 : c x₃ = c y) : False := by
  apply sol3 h hy1 hyN h1 h1N h2 h2N h3 h3N hk _ c1 c2 c3
  have hy : (y : ℚ) ≠ 0 := by exact_mod_cast (by omega : y ≠ 0)
  have hx1 : (x₁ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₁ ≠ 0)
  have hx2 : (x₂ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₂ ≠ 0)
  have hx3 : (x₃ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₃ ≠ 0)
  have : (((n₁ * x₂ * x₃ + n₂ * x₁ * x₃ + n₃ * x₁ * x₂) * y : ℕ) : ℚ) =
      ((x₁ * x₂ * x₃ : ℕ) : ℚ) := by exact_mod_cast hs
  push_cast at this
  field_simp; linarith

theorem sol4n {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k N) {y n₁ x₁ n₂ x₂ n₃ x₃ n₄ x₄ : ℕ}
    (hy1 : 1 ≤ y) (hyN : y ≤ N) (h1 : 1 ≤ x₁) (h1N : x₁ ≤ N) (h2 : 1 ≤ x₂) (h2N : x₂ ≤ N)
    (h3 : 1 ≤ x₃) (h3N : x₃ ≤ N) (h4 : 1 ≤ x₄) (h4N : x₄ ≤ N) (hk : n₁ + n₂ + n₃ + n₄ = k)
    (hs : (n₁ * x₂ * x₃ * x₄ + n₂ * x₁ * x₃ * x₄ + n₃ * x₁ * x₂ * x₄ + n₄ * x₁ * x₂ * x₃) * y =
      x₁ * x₂ * x₃ * x₄)
    (c1 : c x₁ = c y) (c2 : c x₂ = c y) (c3 : c x₃ = c y) (c4 : c x₄ = c y) : False := by
  apply sol4 h hy1 hyN h1 h1N h2 h2N h3 h3N h4 h4N hk _ c1 c2 c3 c4
  have hy : (y : ℚ) ≠ 0 := by exact_mod_cast (by omega : y ≠ 0)
  have hx1 : (x₁ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₁ ≠ 0)
  have hx2 : (x₂ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₂ ≠ 0)
  have hx3 : (x₃ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₃ ≠ 0)
  have hx4 : (x₄ : ℚ) ≠ 0 := by exact_mod_cast (by omega : x₄ ≠ 0)
  have : (((n₁ * x₂ * x₃ * x₄ + n₂ * x₁ * x₃ * x₄ + n₃ * x₁ * x₂ * x₄ + n₄ * x₁ * x₂ * x₃) * y
      : ℕ) : ℚ) = ((x₁ * x₂ * x₃ * x₄ : ℕ) : ℚ) := by exact_mod_cast hs
  push_cast at this
  field_simp; linarith

theorem consistent_of_forall {f : ℕ → Bool} :
    ∀ a : List (ℕ × Bool), (∀ p ∈ a, f p.1 = p.2) → Consistent f a := by
  intro a
  induction a with
  | nil => intro _ v b hv; simp at hv
  | cons q a ih =>
    intro hq v b hv
    obtain ⟨q1, q2⟩ := q
    by_cases hvq : v = q1
    · subst hvq
      simp [List.lookup] at hv
      rw [← hv]; exact hq (v, q2) List.mem_cons_self
    · have : (v == q1) = false := by simpa using hvq
      simp [List.lookup, this] at hv
      exact ih (fun p hp => hq p (by simp [hp])) v b hv

end RecipRado.Gen
