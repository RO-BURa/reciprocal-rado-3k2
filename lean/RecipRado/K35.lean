import RecipRado.Lower

/-! Certificate for k = 35: every 2-colouring of [1, 3675] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K35

def cls : List Iden := [
  ⟨1, 35, [(35, 35)]⟩,
  ⟨2, 1260, [(1, 3), (22, 140), (12, 1260)]⟩,
  ⟨2, 150, [(1, 25), (1, 50), (33, 75)]⟩,
  ⟨3, 2100, [(1, 4), (5, 350), (29, 420)]⟩,
  ⟨3, 36750, [(3, 10), (25, 875), (7, 1470)]⟩,
  ⟨3, 3675, [(6, 21), (1, 25), (28, 3675)]⟩,
  ⟨3, 18375, [(8, 25), (7, 1225), (20, 2625)]⟩,
  ⟨3, 36750, [(16, 50), (14, 1225), (5, 2625)]⟩,
  ⟨3, 105, [(35, 105)]⟩,
  ⟨4, 140, [(35, 140)]⟩,
  ⟨10, 420, [(1, 84), (1, 105), (33, 420)]⟩,
  ⟨10, 350, [(35, 350)]⟩,
  ⟨21, 7350, [(2, 105), (12, 1050), (21, 1225)]⟩,
  ⟨25, 3150, [(1, 50), (1, 105), (33, 3150)]⟩,
  ⟨25, 7350, [(1, 105), (20, 1050), (14, 1225)]⟩,
  ⟨25, 1575, [(2, 105), (33, 1575)]⟩,
  ⟨25, 8400, [(3, 105), (32, 2800)]⟩,
  ⟨25, 875, [(35, 875)]⟩,
  ⟨35, 7350, [(28, 1050), (7, 3675)]⟩,
  ⟨35, 1225, [(35, 1225)]⟩,
  ⟨36, 126000, [(20, 875), (4, 2800), (11, 3150)]⟩,
  ⟨36, 1260, [(35, 1260)]⟩,
  ⟨42, 110250, [(14, 1225), (6, 1575), (15, 1750)]⟩,
  ⟨42, 1470, [(35, 1470)]⟩,
  ⟨50, 1750, [(35, 1750)]⟩,
  ⟨75, 3675, [(7, 1225), (28, 3675)]⟩,
  ⟨75, 2625, [(35, 2625)]⟩,
  ⟨84, 25200, [(1, 1575), (12, 2800), (22, 3150)]⟩,
  ⟨105, 3675, [(35, 3675)]⟩
]

def tree : Tree := (.node 35 (.node 1 (.leaf 0) (.node 1225 (.leaf 19) (.node 3675 (.node 1050 (.leaf 18) (.node 105 (.leaf 28) (.node 3 (.node 21 (.node 25 (.leaf 5) (.leaf 14)) (.leaf 12)) (.leaf 8)))) (.node 75 (.node 2625 (.leaf 26) (.node 105 (.node 3 (.leaf 8) (.node 25 (.node 50 (.node 2 (.leaf 2) (.node 3150 (.leaf 13) (.node 1575 (.leaf 15) (.node 2800 (.leaf 16) (.node 875 (.leaf 17) (.node 36 (.node 1260 (.leaf 21) (.node 140 (.node 4 (.leaf 9) (.node 1750 (.leaf 24) (.node 42 (.node 1470 (.leaf 23) (.node 10 (.node 350 (.leaf 11) (.node 420 (.node 84 (.leaf 10) (.leaf 27)) (.leaf 3))) (.leaf 4))) (.leaf 22)))) (.leaf 1))) (.leaf 20))))))) (.leaf 7)) (.leaf 6))) (.leaf 28))) (.leaf 25))))) (.node 1 (.node 1225 (.node 3675 (.node 75 (.leaf 25) (.node 2625 (.node 105 (.leaf 28) (.node 3 (.node 25 (.leaf 6) (.node 50 (.leaf 7) (.node 2 (.node 3150 (.node 1575 (.node 2800 (.node 875 (.node 36 (.leaf 20) (.node 1260 (.node 140 (.leaf 1) (.node 4 (.node 1750 (.node 42 (.leaf 22) (.node 1470 (.node 10 (.leaf 4) (.node 350 (.node 420 (.leaf 3) (.node 84 (.leaf 27) (.leaf 10))) (.leaf 11))) (.leaf 23))) (.leaf 24)) (.leaf 9))) (.leaf 21))) (.leaf 17)) (.leaf 16)) (.leaf 15)) (.leaf 13)) (.leaf 2)))) (.leaf 8))) (.leaf 26))) (.node 1050 (.node 105 (.node 3 (.leaf 8) (.node 21 (.leaf 12) (.node 25 (.leaf 14) (.leaf 5)))) (.leaf 28)) (.leaf 18))) (.leaf 19)) (.leaf 0)))

theorem upper : Forces 35 3675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(35) = 3675 -/
theorem f2 (N : ℕ) : Forces 35 N ↔ 3675 ≤ N := by
  have := iff_of_upper 35 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K35
