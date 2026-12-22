import RecipRado.Lower

/-! Certificate for k = 45: every 2-colouring of [1, 6075] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K45

def cls : List Iden := [
  ⟨1, 4050, [(2, 3), (16, 50), (27, 2025)]⟩,
  ⟨1, 2025, [(4, 5), (26, 135), (15, 2025)]⟩,
  ⟨1, 4050, [(16, 18), (14, 135), (15, 2025)]⟩,
  ⟨1, 2025, [(23, 25), (10, 135), (12, 2025)]⟩,
  ⟨1, 2025, [(26, 27), (4, 135), (15, 2025)]⟩,
  ⟨1, 45, [(45, 45)]⟩,
  ⟨2, 4500, [(1, 3), (14, 100), (30, 1125)]⟩,
  ⟨2, 4050, [(1, 3), (35, 225), (9, 810)]⟩,
  ⟨2, 6750, [(7, 15), (35, 1125), (3, 1350)]⟩,
  ⟨2, 750, [(1, 50), (24, 75), (20, 125)]⟩,
  ⟨3, 2700, [(1, 4), (5, 450), (39, 540)]⟩,
  ⟨3, 6750, [(3, 10), (15, 1125), (27, 1350)]⟩,
  ⟨3, 1080, [(2, 18), (3, 27), (40, 360)]⟩,
  ⟨3, 10125, [(8, 25), (12, 2025), (25, 3375)]⟩,
  ⟨3, 6075, [(10, 45), (8, 75), (27, 6075)]⟩,
  ⟨3, 135, [(45, 135)]⟩,
  ⟨4, 18000, [(4, 80), (5, 125), (36, 225)]⟩,
  ⟨5, 13500, [(2, 25), (3, 27), (40, 4500)]⟩,
  ⟨10, 540, [(1, 54), (44, 540)]⟩,
  ⟨10, 450, [(45, 450)]⟩,
  ⟨15, 810, [(1, 81), (44, 810)]⟩,
  ⟨18, 48600, [(2, 45), (28, 3240), (15, 6075)]⟩,
  ⟨25, 1350, [(1, 135), (44, 1350)]⟩,
  ⟨25, 1125, [(45, 1125)]⟩,
  ⟨45, 3600, [(1, 100), (44, 3600)]⟩,
  ⟨45, 2025, [(45, 2025)]⟩,
  ⟨50, 2250, [(45, 2250)]⟩,
  ⟨54, 6750, [(35, 2250), (10, 3375)]⟩,
  ⟨75, 81000, [(1, 360), (9, 3240), (35, 4500)]⟩,
  ⟨75, 6075, [(18, 2025), (27, 6075)]⟩,
  ⟨75, 3375, [(45, 3375)]⟩,
  ⟨80, 3600, [(45, 3600)]⟩,
  ⟨81, 6075, [(15, 2025), (30, 6075)]⟩,
  ⟨81, 3645, [(45, 3645)]⟩,
  ⟨125, 91125, [(2, 3375), (3, 3645), (40, 6075)]⟩,
  ⟨135, 6075, [(45, 6075)]⟩
]

def tree : Tree := (.node 45 (.node 1 (.leaf 5) (.node 2025 (.leaf 25) (.node 135 (.node 3 (.leaf 15) (.node 50 (.node 2250 (.leaf 26) (.node 6075 (.leaf 35) (.node 75 (.node 3375 (.leaf 30) (.node 25 (.node 1350 (.leaf 22) (.node 1125 (.leaf 23) (.node 10 (.node 450 (.leaf 19) (.node 54 (.node 540 (.leaf 18) (.node 4 (.node 81 (.node 3645 (.leaf 33) (.node 125 (.node 2 (.leaf 9) (.node 100 (.node 15 (.node 810 (.leaf 20) (.node 225 (.node 80 (.leaf 16) (.node 3600 (.leaf 24) (.leaf 31))) (.leaf 7))) (.leaf 8)) (.leaf 6))) (.leaf 34))) (.leaf 32)) (.leaf 10))) (.leaf 27))) (.leaf 11)))) (.leaf 13))) (.leaf 29)))) (.leaf 0))) (.node 5 (.node 18 (.node 25 (.node 27 (.node 3 (.node 360 (.leaf 12) (.node 4500 (.leaf 17) (.node 1125 (.leaf 23) (.node 6075 (.node 75 (.leaf 14) (.node 3240 (.leaf 21) (.leaf 28))) (.leaf 35))))) (.leaf 15)) (.leaf 4)) (.leaf 3)) (.leaf 2)) (.leaf 1))))) (.node 1 (.node 2025 (.node 135 (.node 5 (.leaf 1) (.node 18 (.leaf 2) (.node 25 (.leaf 3) (.node 27 (.leaf 4) (.node 3 (.leaf 15) (.node 360 (.node 4500 (.node 1125 (.node 6075 (.leaf 35) (.node 75 (.node 3240 (.leaf 28) (.leaf 21)) (.leaf 14))) (.leaf 23)) (.leaf 17)) (.leaf 12))))))) (.node 3 (.node 50 (.leaf 0) (.node 2250 (.node 6075 (.node 75 (.leaf 29) (.node 3375 (.node 25 (.leaf 13) (.node 1350 (.node 1125 (.node 10 (.leaf 11) (.node 450 (.node 54 (.leaf 27) (.node 540 (.node 4 (.leaf 10) (.node 81 (.leaf 32) (.node 3645 (.node 125 (.leaf 34) (.node 2 (.node 100 (.leaf 6) (.node 15 (.leaf 8) (.node 810 (.node 225 (.leaf 7) (.node 80 (.node 3600 (.leaf 31) (.leaf 24)) (.leaf 16))) (.leaf 20)))) (.leaf 9))) (.leaf 33)))) (.leaf 18))) (.leaf 19))) (.leaf 23)) (.leaf 22))) (.leaf 30))) (.leaf 35)) (.leaf 26))) (.leaf 15))) (.leaf 25)) (.leaf 5)))

theorem upper : Forces 45 6075 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(45) = 6075 -/
theorem f2 (N : ℕ) : Forces 45 N ↔ 6075 ≤ N := by
  have := iff_of_upper 45 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K45
