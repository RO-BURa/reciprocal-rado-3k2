import RecipRado.Lower

/-! Certificate for k = 65: every 2-colouring of [1, 12675] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K65

def cls : List Iden := [
  ⟨1, 96, [(1, 3), (64, 96)]⟩,
  ⟨1, 390, [(20, 26), (45, 195)]⟩,
  ⟨1, 65, [(65, 65)]⟩,
  ⟨2, 780, [(1, 3), (33, 260), (31, 780)]⟩,
  ⟨2, 2400, [(8, 96), (11, 100), (46, 150)]⟩,
  ⟨3, 3900, [(1, 4), (5, 650), (59, 780)]⟩,
  ⟨3, 117000, [(3, 10), (50, 1625), (12, 4680)]⟩,
  ⟨3, 63375, [(8, 25), (52, 4225), (5, 4875)]⟩,
  ⟨3, 25350, [(18, 65), (8, 150), (39, 12675)]⟩,
  ⟨3, 195, [(65, 195)]⟩,
  ⟨4, 260, [(65, 260)]⟩,
  ⟨5, 780, [(2, 26), (3, 65), (60, 780)]⟩,
  ⟨5, 12675, [(11, 65), (2, 75), (52, 12675)]⟩,
  ⟨5, 25350, [(36, 195), (24, 1690), (5, 4225)]⟩,
  ⟨10, 780, [(1, 78), (1, 156), (63, 780)]⟩,
  ⟨10, 650, [(65, 650)]⟩,
  ⟨15, 152100, [(4, 65), (48, 11700), (13, 12675)]⟩,
  ⟨15, 25350, [(7, 195), (48, 1690), (10, 4225)]⟩,
  ⟨25, 23400, [(1, 150), (4, 195), (60, 4680)]⟩,
  ⟨25, 1625, [(65, 1625)]⟩,
  ⟨65, 6760, [(1, 169), (64, 6760)]⟩,
  ⟨65, 6240, [(1, 195), (64, 6240)]⟩,
  ⟨65, 25350, [(20, 1690), (45, 12675)]⟩,
  ⟨65, 4225, [(65, 4225)]⟩,
  ⟨75, 11700, [(1, 150), (1, 780), (63, 11700)]⟩,
  ⟨75, 7800, [(1, 195), (64, 7800)]⟩,
  ⟨75, 12675, [(52, 4225), (13, 12675)]⟩,
  ⟨75, 4875, [(65, 4875)]⟩,
  ⟨78, 405600, [(35, 4225), (8, 6240), (22, 6760)]⟩,
  ⟨100, 405600, [(36, 6240), (26, 6760), (3, 7800)]⟩,
  ⟨150, 405600, [(8, 6240), (18, 7800), (39, 12675)]⟩,
  ⟨156, 5272800, [(8, 6240), (52, 10985), (5, 12675)]⟩,
  ⟨169, 12675, [(5, 4225), (60, 12675)]⟩,
  ⟨169, 10985, [(65, 10985)]⟩,
  ⟨195, 12675, [(65, 12675)]⟩
]

def tree : Tree := (.node 65 (.node 1 (.leaf 2) (.node 4225 (.leaf 23) (.node 195 (.node 3 (.leaf 9) (.node 96 (.node 6240 (.leaf 21) (.node 12675 (.leaf 34) (.node 75 (.node 7800 (.leaf 25) (.node 4875 (.leaf 27) (.node 25 (.node 1625 (.leaf 19) (.node 150 (.node 4680 (.leaf 18) (.node 10 (.node 650 (.leaf 15) (.node 169 (.node 6760 (.leaf 20) (.node 78 (.node 100 (.node 2 (.leaf 4) (.node 10985 (.leaf 33) (.node 156 (.node 780 (.leaf 14) (.node 260 (.node 4 (.leaf 10) (.leaf 5)) (.leaf 3))) (.leaf 31)))) (.leaf 29)) (.leaf 28))) (.leaf 32))) (.leaf 6))) (.leaf 30))) (.leaf 7)))) (.leaf 26)))) (.leaf 0))) (.node 26 (.node 3 (.node 12675 (.node 150 (.leaf 8) (.node 1690 (.leaf 22) (.node 5 (.node 780 (.leaf 11) (.node 75 (.leaf 12) (.node 15 (.node 11700 (.leaf 16) (.leaf 24)) (.leaf 17)))) (.leaf 13)))) (.leaf 34)) (.leaf 9)) (.leaf 1))))) (.node 1 (.node 4225 (.node 195 (.node 26 (.leaf 1) (.node 3 (.leaf 9) (.node 12675 (.leaf 34) (.node 150 (.node 1690 (.node 5 (.leaf 13) (.node 780 (.node 75 (.node 15 (.leaf 17) (.node 11700 (.leaf 24) (.leaf 16))) (.leaf 12)) (.leaf 11))) (.leaf 22)) (.leaf 8))))) (.node 3 (.node 96 (.leaf 0) (.node 6240 (.node 12675 (.node 75 (.leaf 26) (.node 7800 (.node 4875 (.node 25 (.leaf 7) (.node 1625 (.node 150 (.leaf 30) (.node 4680 (.node 10 (.leaf 6) (.node 650 (.node 169 (.leaf 32) (.node 6760 (.node 78 (.leaf 28) (.node 100 (.leaf 29) (.node 2 (.node 10985 (.node 156 (.leaf 31) (.node 780 (.node 260 (.leaf 3) (.node 4 (.leaf 5) (.leaf 10))) (.leaf 14))) (.leaf 33)) (.leaf 4)))) (.leaf 20))) (.leaf 15))) (.leaf 18))) (.leaf 19))) (.leaf 27)) (.leaf 25))) (.leaf 34)) (.leaf 21))) (.leaf 9))) (.leaf 23)) (.leaf 2)))

theorem upper : Forces 65 12675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(65) = 12675 -/
theorem f2 (N : ℕ) : Forces 65 N ↔ 12675 ≤ N := by
  have := iff_of_upper 65 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K65
