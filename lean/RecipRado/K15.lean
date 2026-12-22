import RecipRado.Lower

/-! Certificate for k = 15: every 2-colouring of [1, 675] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K15

def cls : List Iden := [
  ⟨1, 450, [(4, 6), (5, 25), (6, 45)]⟩,
  ⟨1, 15, [(15, 15)]⟩,
  ⟨2, 300, [(1, 3), (9, 60), (5, 300)]⟩,
  ⟨2, 120, [(3, 15), (12, 40)]⟩,
  ⟨3, 900, [(1, 4), (5, 150), (9, 180)]⟩,
  ⟨3, 810, [(3, 10), (3, 270), (9, 405)]⟩,
  ⟨3, 675, [(3, 15), (3, 25), (9, 675)]⟩,
  ⟨3, 90, [(3, 15), (12, 90)]⟩,
  ⟨3, 120, [(10, 40), (5, 60)]⟩,
  ⟨3, 45, [(15, 45)]⟩,
  ⟨4, 60, [(15, 60)]⟩,
  ⟨5, 2250, [(1, 6), (5, 375), (9, 450)]⟩,
  ⟨5, 450, [(3, 25), (4, 90), (8, 225)]⟩,
  ⟨10, 180, [(1, 45), (14, 180)]⟩,
  ⟨10, 150, [(15, 150)]⟩,
  ⟨15, 225, [(15, 225)]⟩,
  ⟨18, 1800, [(11, 225), (4, 600)]⟩,
  ⟨18, 270, [(15, 270)]⟩,
  ⟨20, 1800, [(9, 225), (6, 600)]⟩,
  ⟨20, 300, [(15, 300)]⟩,
  ⟨25, 600, [(1, 60), (14, 600)]⟩,
  ⟨25, 450, [(3, 225), (12, 450)]⟩,
  ⟨25, 675, [(6, 225), (9, 675)]⟩,
  ⟨25, 375, [(15, 375)]⟩,
  ⟨27, 675, [(5, 225), (10, 675)]⟩,
  ⟨27, 405, [(15, 405)]⟩,
  ⟨40, 600, [(15, 600)]⟩,
  ⟨45, 675, [(15, 675)]⟩
]

def tree : Tree := (.node 15 (.node 1 (.leaf 1) (.node 225 (.leaf 15) (.node 25 (.node 375 (.leaf 23) (.node 600 (.node 60 (.leaf 20) (.node 4 (.node 40 (.leaf 26) (.node 3 (.node 675 (.leaf 6) (.node 90 (.leaf 7) (.node 45 (.leaf 9) (.leaf 27)))) (.leaf 8))) (.leaf 10))) (.node 18 (.node 270 (.leaf 17) (.node 20 (.node 300 (.leaf 19) (.node 40 (.node 2 (.leaf 3) (.node 3 (.node 675 (.leaf 6) (.node 90 (.leaf 7) (.node 60 (.leaf 8) (.node 45 (.leaf 9) (.leaf 27))))) (.node 60 (.node 45 (.node 4 (.leaf 10) (.node 675 (.leaf 27) (.node 27 (.node 405 (.leaf 25) (.node 10 (.node 180 (.leaf 13) (.node 150 (.leaf 14) (.leaf 4))) (.leaf 5))) (.leaf 24)))) (.leaf 9)) (.leaf 2)))) (.leaf 26))) (.leaf 18))) (.leaf 16)))) (.node 450 (.node 675 (.node 375 (.node 45 (.leaf 27) (.node 6 (.node 3 (.node 90 (.leaf 7) (.node 5 (.leaf 11) (.leaf 12))) (.leaf 9)) (.leaf 0))) (.leaf 23)) (.leaf 22)) (.leaf 21))))) (.node 1 (.node 225 (.node 25 (.node 450 (.leaf 21) (.node 675 (.leaf 22) (.node 375 (.leaf 23) (.node 45 (.node 6 (.leaf 0) (.node 3 (.leaf 9) (.node 90 (.node 5 (.leaf 12) (.leaf 11)) (.leaf 7)))) (.leaf 27))))) (.node 375 (.node 600 (.node 18 (.leaf 16) (.node 270 (.node 20 (.leaf 18) (.node 300 (.node 40 (.leaf 26) (.node 2 (.node 3 (.node 60 (.leaf 2) (.node 45 (.leaf 9) (.node 4 (.node 675 (.node 27 (.leaf 24) (.node 405 (.node 10 (.leaf 5) (.node 180 (.node 150 (.leaf 4) (.leaf 14)) (.leaf 13))) (.leaf 25))) (.leaf 27)) (.leaf 10)))) (.node 675 (.node 90 (.node 60 (.node 45 (.leaf 27) (.leaf 9)) (.leaf 8)) (.leaf 7)) (.leaf 6))) (.leaf 3))) (.leaf 19))) (.leaf 17))) (.node 60 (.node 4 (.leaf 10) (.node 40 (.node 3 (.leaf 8) (.node 675 (.node 90 (.node 45 (.leaf 27) (.leaf 9)) (.leaf 7)) (.leaf 6))) (.leaf 26))) (.leaf 20))) (.leaf 23))) (.leaf 15)) (.leaf 1)))

theorem upper : Forces 15 675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(15) = 675 -/
theorem f2 (N : ℕ) : Forces 15 N ↔ 675 ≤ N := by
  have := iff_of_upper 15 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K15
