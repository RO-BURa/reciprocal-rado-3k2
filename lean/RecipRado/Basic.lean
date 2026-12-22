import Mathlib

/-!
# Reciprocal Rado numbers: definitions and a certificate checker

Author: AI Assistant
-/

namespace RecipRado

/-- Every 2-colouring of `{1,…,N}` has a monochromatic solution of
`1/x₁ + ⋯ + 1/x_k = 1/y` (values may repeat). -/
def Forces (k N : ℕ) : Prop :=
  ∀ c : ℕ → Bool, ∃ (y : ℕ) (xs : List ℕ), 1 ≤ y ∧ y ≤ N ∧ xs.length = k ∧
    (∀ x ∈ xs, 1 ≤ x ∧ x ≤ N ∧ c x = c y) ∧
    (xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / y

/-- An identity `1/y = Σ nᵢ/xᵢ`, stored with a common multiple `M` of the `xᵢ`. -/
structure Iden where
  y : ℕ
  M : ℕ
  parts : List (ℕ × ℕ)
deriving Repr

def Iden.xs (I : Iden) : List ℕ := I.parts.flatMap (fun p => List.replicate p.1 p.2)

def Iden.vars (I : Iden) : List ℕ := I.y :: I.parts.map Prod.snd

/-- Exact integer check of an identity. -/
def Iden.valid (k N : ℕ) (I : Iden) : Bool :=
  decide (1 ≤ I.y) && decide (I.y ≤ N) && decide (0 < I.M) &&
  ((I.parts.map Prod.fst).sum == k) &&
  I.parts.all (fun p => decide (1 ≤ p.2) && decide (p.2 ≤ N) && (I.M % p.2 == 0)) &&
  ((I.parts.map (fun p => p.1 * (I.M / p.2))).sum * I.y == I.M)

/-- A refutation tree: at a leaf the named identity is fully assigned and monochromatic. -/
inductive Tree
  | leaf (i : ℕ)
  | node (v : ℕ) (t f : Tree)

def mono (a : List (ℕ × Bool)) : List ℕ → Bool
  | [] => false
  | v :: rest => match a.lookup v with
    | none => false
    | some b => rest.all (fun u => a.lookup u == some b)

def check (cls : List Iden) : Tree → List (ℕ × Bool) → Bool
  | .leaf i, a => match cls[i]? with
    | some I => mono a I.vars
    | none => false
  | .node v t f, a => check cls t ((v, true) :: a) && check cls f ((v, false) :: a)

def Consistent (c : ℕ → Bool) (a : List (ℕ × Bool)) : Prop :=
  ∀ v b, a.lookup v = some b → c v = b

lemma consistent_cons {c : ℕ → Bool} {a : List (ℕ × Bool)} {v : ℕ} {b : Bool}
    (h : Consistent c a) (hv : c v = b) : Consistent c ((v, b) :: a) := by
  intro u e hu
  by_cases huv : u = v
  · subst huv
    simp [List.lookup] at hu
    rw [hv, hu]
  · have : (u == v) = false := by simpa using huv
    simp [List.lookup, this] at hu
    exact h u e hu

lemma mono_sound {c : ℕ → Bool} {a : List (ℕ × Bool)} (h : Consistent c a) :
    ∀ vs : List ℕ, mono a vs = true → ∀ u ∈ vs, c u = c (vs.head!) := by
  intro vs hm
  cases vs with
  | nil => simp [mono] at hm
  | cons v rest =>
    simp only [mono] at hm
    cases hl : a.lookup v with
    | none => simp [hl] at hm
    | some b =>
      simp only [hl, List.all_eq_true, beq_iff_eq] at hm
      have hv : c v = b := h v b hl
      intro u hu
      simp only [List.head!_cons]
      rcases List.mem_cons.mp hu with rfl | hu'
      · rfl
      · rw [h u b (hm u hu'), hv]

theorem check_sound (cls : List Iden) (c : ℕ → Bool) :
    ∀ (T : Tree) (a : List (ℕ × Bool)), check cls T a = true → Consistent c a →
      ∃ I ∈ cls, ∀ u ∈ I.vars, c u = c I.y := by
  intro T
  induction T with
  | leaf i =>
    intro a hc ha
    simp only [check] at hc
    cases hI : cls[i]? with
    | none => simp [hI] at hc
    | some I =>
      simp only [hI] at hc
      refine ⟨I, List.mem_of_getElem? hI, ?_⟩
      have := mono_sound ha I.vars hc
      simpa [Iden.vars] using this
  | node v t f iht ihf =>
    intro a hc ha
    simp only [check, Bool.and_eq_true] at hc
    cases hcv : c v
    · exact ihf _ hc.2 (consistent_cons ha hcv)
    · exact iht _ hc.1 (consistent_cons ha hcv)

lemma sum_xs (I : Iden) :
    (I.xs.map (fun x : ℕ => (1 : ℚ) / x)).sum =
      (I.parts.map (fun p => (p.1 : ℚ) * (1 / p.2))).sum := by
  unfold Iden.xs
  induction I.parts with
  | nil => simp
  | cons p ps ih =>
    simp only [one_div] at ih ⊢
    simp [List.flatMap_cons, List.map_append, List.sum_append, ih]

lemma length_xs (I : Iden) : I.xs.length = (I.parts.map Prod.fst).sum := by
  unfold Iden.xs
  induction I.parts with
  | nil => simp
  | cons p ps ih => simp [List.flatMap_cons, ih]

lemma mem_xs {I : Iden} {x : ℕ} (hx : x ∈ I.xs) : x ∈ I.parts.map Prod.snd := by
  unfold Iden.xs at hx
  rw [List.mem_flatMap] at hx
  obtain ⟨p, hp, hx⟩ := hx
  rw [List.mem_replicate] at hx
  rw [hx.2]
  exact List.mem_map_of_mem hp

lemma sum_map_cast_div (L : List (ℕ × ℕ)) (f : ℕ × ℕ → ℕ) (M : ℚ) :
    (L.map (fun p => ((f p : ℕ) : ℚ) / M)).sum = ((L.map f).sum : ℚ) / M := by
  induction L with
  | nil => simp
  | cons p ps ih => simp [ih, add_div]

lemma valid_spec {k N : ℕ} {I : Iden} (h : I.valid k N = true) :
    1 ≤ I.y ∧ I.y ≤ N ∧ I.xs.length = k ∧ (∀ x ∈ I.xs, 1 ≤ x ∧ x ≤ N) ∧
      (I.xs.map (fun x : ℕ => (1 : ℚ) / x)).sum = 1 / I.y := by
  simp only [Iden.valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨hy1, hyN⟩, hM⟩, hk⟩, hp⟩, hsum⟩ := h
  refine ⟨hy1, hyN, by rw [length_xs, hk], ?_, ?_⟩
  · intro x hx
    obtain ⟨p, hp', rfl⟩ := List.mem_map.mp (mem_xs hx)
    have := hp p hp'
    exact ⟨this.1.1, this.1.2⟩
  · rw [sum_xs]
    have hMq : (I.M : ℚ) ≠ 0 := by exact_mod_cast hM.ne'
    have hyq : (I.y : ℚ) ≠ 0 := by exact_mod_cast (by omega : I.y ≠ 0)
    have key : ∀ p ∈ I.parts, (p.1 : ℚ) * (1 / p.2) = ((p.1 * (I.M / p.2) : ℕ) : ℚ) / I.M := by
      intro p hp'
      obtain ⟨⟨h1, _⟩, hdiv⟩ := hp p hp'
      have hd : p.2 ∣ I.M := Nat.dvd_of_mod_eq_zero hdiv
      have hp2 : (p.2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : p.2 ≠ 0)
      rw [Nat.cast_mul, Nat.cast_div hd hp2]
      field_simp
    rw [List.map_congr_left key, sum_map_cast_div]
    have hs : ((I.parts.map (fun p => p.1 * (I.M / p.2))).sum : ℚ) * I.y = I.M := by
      exact_mod_cast hsum
    field_simp
    linarith [hs]

end RecipRado

namespace RecipRado

theorem forces_of_cert {k N : ℕ} (cls : List Iden) (T : Tree)
    (hv : cls.all (Iden.valid k N) = true) (hc : check cls T [] = true) : Forces k N := by
  intro c
  obtain ⟨I, hI, hmono⟩ := check_sound cls c T [] hc (by intro v b h; simp at h)
  have hval := List.all_eq_true.mp hv I hI
  obtain ⟨hy1, hyN, hlen, hb, hsum⟩ := valid_spec hval
  refine ⟨I.y, I.xs, hy1, hyN, hlen, fun x hx => ⟨(hb x hx).1, (hb x hx).2, ?_⟩, hsum⟩
  exact hmono x (List.mem_cons_of_mem _ (mem_xs hx))

end RecipRado
