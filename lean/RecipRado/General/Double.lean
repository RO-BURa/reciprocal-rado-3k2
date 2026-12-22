import RecipRado.General.Reduction

/-! Quadratic upper bound by doubling.  If `c` has no monochromatic solution on `[1, 2N]`, then
`v ↦ c (2v)` has none on `[1, N]` (scale a solution by 2).  Applying the reduction theorem to both
colourings on `[1, 3k²]` gives `c 4 = c 2` and `c 4 ≠ c 2`, so every odd `k ≥ 49`
(prime powers included) satisfies `f₂(k) ≤ 6k²`.  Author: AI Assistant -/

namespace RecipRado.Gen
open RecipRado

theorem NoSol.mono {c : ℕ → Bool} {k N M : ℕ} (h : NoSol c k N) (hMN : M ≤ N) : NoSol c k M := by
  intro y xs hy1 hyM hlen hxs hsum
  exact h y xs hy1 (le_trans hyM hMN) hlen
    (fun x hx => ⟨(hxs x hx).1, le_trans (hxs x hx).2.1 hMN, (hxs x hx).2.2⟩) hsum

theorem NoSol.double {c : ℕ → Bool} {k N : ℕ} (h : NoSol c k (2 * N)) :
    NoSol (fun v => c (2 * v)) k N := by
  intro y xs hy1 hyN hlen hxs hsum
  apply h (2 * y) (xs.map (fun x => 2 * x)) (by omega) (by omega) (by simp [hlen])
  · intro x hx
    obtain ⟨z, hz, rfl⟩ := List.mem_map.mp hx
    obtain ⟨h1, h2, h3⟩ := hxs z hz
    exact ⟨by omega, by omega, h3⟩
  · rw [List.map_map]
    have hfun : ((fun x : ℕ => (1 : ℚ) / x) ∘ (fun x => 2 * x)) =
        (fun x : ℕ => (1 / 2 : ℚ) * ((1 : ℚ) / x)) := by
      funext x; simp only [Function.comp, Nat.cast_mul, Nat.cast_ofNat]; ring
    rw [hfun, List.sum_map_mul_left, hsum]
    push_cast; ring

/-- Every odd `k ≥ 49` forces a monochromatic solution on `[1, 6k²]`. -/
theorem forces_six {k : ℕ} (hk : 49 ≤ k) (hodd : k % 2 = 1) : Forces k (6 * k ^ 2) := by
  apply forces_of_noSol
  intro c h
  have h1 : NoSol c k (3 * k ^ 2) := h.mono (by nlinarith)
  have h6 : NoSol c k (2 * (3 * k ^ 2)) := by
    have : 2 * (3 * k ^ 2) = 6 * k ^ 2 := by ring
    rw [this]; exact h
  have h2 : NoSol (fun v => c (2 * v)) k (3 * k ^ 2) := h6.double
  obtain ⟨a1, _, b1⟩ := reduce hk hodd h1
  obtain ⟨a2, _, _⟩ := reduce hk hodd h2
  have a2' : c 4 = c 2 := a2
  exact b1 (a2'.trans a1)

end RecipRado.Gen

#print axioms RecipRado.Gen.forces_six
