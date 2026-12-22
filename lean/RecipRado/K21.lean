import RecipRado.Lower

/-! Certificate for k = 21: every 2-colouring of [1, 1323] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K21

def cls : List Iden := [
  ⟨1, 672, [(2, 3), (5, 16), (14, 672)]⟩,
  ⟨1, 21, [(21, 21)]⟩,
  ⟨2, 756, [(1, 3), (2, 14), (18, 756)]⟩,
  ⟨2, 588, [(1, 3), (13, 84), (7, 588)]⟩,
  ⟨2, 504, [(5, 21), (4, 56), (12, 63)]⟩,
  ⟨3, 1176, [(1, 4), (6, 168), (14, 294)]⟩,
  ⟨3, 1008, [(2, 7), (10, 336), (9, 504)]⟩,
  ⟨3, 1323, [(6, 21), (1, 27), (14, 1323)]⟩,
  ⟨3, 336, [(18, 56), (1, 168), (2, 336)]⟩,
  ⟨3, 63, [(21, 63)]⟩,
  ⟨4, 84, [(21, 84)]⟩,
  ⟨6, 2646, [(2, 14), (5, 378), (14, 1323)]⟩,
  ⟨6, 882, [(8, 63), (9, 294), (4, 441)]⟩,
  ⟨7, 168, [(1, 42), (20, 168)]⟩,
  ⟨9, 7938, [(2, 21), (12, 1134), (7, 1323)]⟩,
  ⟨9, 1323, [(2, 63), (12, 189), (7, 441)]⟩,
  ⟨14, 882, [(1, 63), (9, 294), (11, 441)]⟩,
  ⟨14, 294, [(21, 294)]⟩,
  ⟨16, 336, [(21, 336)]⟩,
  ⟨21, 1176, [(1, 49), (2, 168), (18, 1176)]⟩,
  ⟨21, 672, [(1, 56), (20, 672)]⟩,
  ⟨21, 1323, [(7, 189), (14, 1323)]⟩,
  ⟨21, 2646, [(12, 294), (9, 1323)]⟩,
  ⟨21, 2352, [(14, 336), (7, 1176)]⟩,
  ⟨21, 441, [(21, 441)]⟩,
  ⟨24, 10584, [(17, 441), (1, 1176), (3, 1323)]⟩,
  ⟨24, 504, [(21, 504)]⟩,
  ⟨27, 1134, [(1, 63), (2, 378), (18, 1134)]⟩,
  ⟨28, 10584, [(13, 441), (2, 1176), (6, 1323)]⟩,
  ⟨28, 588, [(21, 588)]⟩,
  ⟨36, 3528, [(7, 441), (14, 1176)]⟩,
  ⟨36, 756, [(21, 756)]⟩,
  ⟨42, 10584, [(5, 441), (4, 1176), (12, 1323)]⟩,
  ⟨49, 1323, [(3, 441), (18, 1323)]⟩,
  ⟨56, 1176, [(21, 1176)]⟩,
  ⟨63, 1323, [(21, 1323)]⟩
]

def tree : Tree := (.node 21 (.node 1 (.leaf 1) (.node 441 (.leaf 24) (.node 1323 (.node 189 (.leaf 21) (.node 294 (.leaf 22) (.node 14 (.node 63 (.leaf 35) (.node 3 (.node 27 (.leaf 7) (.node 6 (.node 378 (.leaf 11) (.node 9 (.node 1134 (.leaf 14) (.leaf 27)) (.leaf 15))) (.leaf 12))) (.leaf 9))) (.leaf 17)))) (.node 49 (.node 63 (.node 3 (.leaf 9) (.node 1176 (.node 168 (.leaf 19) (.node 336 (.leaf 23) (.node 56 (.leaf 34) (.leaf 8)))) (.node 24 (.node 504 (.leaf 26) (.node 28 (.node 588 (.leaf 29) (.node 36 (.node 756 (.leaf 31) (.node 42 (.node 56 (.node 2 (.leaf 4) (.node 14 (.node 84 (.node 4 (.leaf 10) (.node 294 (.leaf 17) (.node 168 (.node 7 (.leaf 13) (.node 336 (.node 16 (.leaf 18) (.node 672 (.leaf 20) (.leaf 0))) (.leaf 6))) (.leaf 5)))) (.leaf 3)) (.leaf 2))) (.leaf 34)) (.leaf 32))) (.leaf 30))) (.leaf 28))) (.leaf 25)))) (.leaf 35)) (.leaf 33))))) (.node 1 (.node 441 (.node 1323 (.node 49 (.leaf 33) (.node 63 (.leaf 35) (.node 3 (.node 1176 (.node 24 (.leaf 25) (.node 504 (.node 28 (.leaf 28) (.node 588 (.node 36 (.leaf 30) (.node 756 (.node 42 (.leaf 32) (.node 56 (.leaf 34) (.node 2 (.node 14 (.leaf 2) (.node 84 (.leaf 3) (.node 4 (.node 294 (.node 168 (.leaf 5) (.node 7 (.node 336 (.leaf 6) (.node 16 (.node 672 (.leaf 0) (.leaf 20)) (.leaf 18))) (.leaf 13))) (.leaf 17)) (.leaf 10)))) (.leaf 4)))) (.leaf 31))) (.leaf 29))) (.leaf 26))) (.node 168 (.node 336 (.node 56 (.leaf 8) (.leaf 34)) (.leaf 23)) (.leaf 19))) (.leaf 9)))) (.node 189 (.node 294 (.node 14 (.leaf 17) (.node 63 (.node 3 (.leaf 9) (.node 27 (.node 6 (.leaf 12) (.node 378 (.node 9 (.leaf 15) (.node 1134 (.leaf 27) (.leaf 14))) (.leaf 11))) (.leaf 7))) (.leaf 35))) (.leaf 22)) (.leaf 21))) (.leaf 24)) (.leaf 1)))

theorem upper : Forces 21 1323 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(21) = 1323 -/
theorem f2 (N : ℕ) : Forces 21 N ↔ 1323 ≤ N := by
  have := iff_of_upper 21 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K21
