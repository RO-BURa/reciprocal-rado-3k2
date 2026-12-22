import RecipRado.Lower

/-! Certificate for k = 33: every 2-colouring of [1, 3267] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K33

def cls : List Iden := [
  ⟨1, 1584, [(2, 3), (7, 22), (24, 1584)]⟩,
  ⟨1, 48, [(1, 3), (32, 48)]⟩,
  ⟨1, 396, [(21, 22), (2, 99), (10, 396)]⟩,
  ⟨1, 33, [(33, 33)]⟩,
  ⟨2, 1452, [(1, 3), (21, 132), (11, 1452)]⟩,
  ⟨2, 1056, [(5, 11), (20, 528), (8, 1056)]⟩,
  ⟨2, 264, [(2, 22), (3, 33), (28, 88)]⟩,
  ⟨3, 1980, [(1, 4), (5, 330), (27, 396)]⟩,
  ⟨3, 29040, [(3, 10), (22, 726), (8, 2640)]⟩,
  ⟨3, 825, [(1, 11), (7, 33), (25, 825)]⟩,
  ⟨3, 1188, [(2, 12), (4, 33), (27, 594)]⟩,
  ⟨3, 3168, [(1, 12), (8, 33), (24, 3168)]⟩,
  ⟨3, 17424, [(5, 16), (11, 1089), (17, 1584)]⟩,
  ⟨3, 34848, [(10, 32), (22, 1089), (1, 1584)]⟩,
  ⟨3, 396, [(9, 33), (24, 396)]⟩,
  ⟨3, 17424, [(14, 44), (11, 1089), (8, 1584)]⟩,
  ⟨3, 49005, [(10, 55), (12, 81), (11, 3267)]⟩,
  ⟨3, 99, [(33, 99)]⟩,
  ⟨4, 792, [(2, 12), (1, 22), (30, 792)]⟩,
  ⟨4, 3564, [(1, 12), (5, 33), (27, 1782)]⟩,
  ⟨4, 396, [(22, 99), (11, 396)]⟩,
  ⟨4, 132, [(33, 132)]⟩,
  ⟨6, 2970, [(2, 18), (1, 22), (30, 2970)]⟩,
  ⟨6, 396, [(11, 99), (22, 396)]⟩,
  ⟨10, 330, [(33, 330)]⟩,
  ⟨11, 396, [(1, 99), (32, 396)]⟩,
  ⟨12, 396, [(33, 396)]⟩,
  ⟨16, 2640, [(1, 48), (2, 66), (30, 2640)]⟩,
  ⟨16, 528, [(33, 528)]⟩,
  ⟨18, 4356, [(1, 99), (10, 396), (22, 1089)]⟩,
  ⟨22, 726, [(33, 726)]⟩,
  ⟨32, 1056, [(33, 1056)]⟩,
  ⟨33, 1584, [(1, 99), (32, 1584)]⟩,
  ⟨33, 1089, [(33, 1089)]⟩,
  ⟨44, 1452, [(33, 1452)]⟩,
  ⟨55, 14850, [(2, 594), (5, 825), (26, 2970)]⟩,
  ⟨66, 52272, [(4, 1089), (8, 1584), (21, 3267)]⟩,
  ⟨81, 28512, [(1, 792), (4, 1782), (28, 3168)]⟩,
  ⟨88, 52272, [(1, 1089), (2, 1584), (30, 3267)]⟩,
  ⟨99, 3267, [(33, 3267)]⟩
]

def tree : Tree := (.node 33 (.node 1 (.leaf 3) (.node 1089 (.leaf 33) (.node 3 (.node 396 (.leaf 14) (.node 99 (.leaf 17) (.node 22 (.node 4 (.node 132 (.leaf 21) (.node 6 (.node 11 (.node 825 (.leaf 9) (.node 12 (.node 594 (.leaf 10) (.node 3168 (.leaf 11) (.node 792 (.leaf 18) (.node 1782 (.leaf 19) (.node 18 (.node 2970 (.leaf 22) (.node 726 (.leaf 30) (.node 55 (.node 81 (.node 3267 (.leaf 16) (.leaf 39)) (.leaf 37)) (.leaf 35)))) (.leaf 29)))))) (.leaf 26))) (.leaf 25)) (.leaf 23))) (.leaf 20)) (.leaf 2)))) (.node 48 (.node 99 (.node 1584 (.leaf 32) (.node 22 (.node 16 (.node 32 (.node 44 (.node 528 (.leaf 28) (.node 726 (.leaf 30) (.node 1056 (.leaf 31) (.node 1452 (.leaf 34) (.node 3267 (.leaf 39) (.node 66 (.node 2640 (.leaf 27) (.node 10 (.node 330 (.leaf 24) (.node 88 (.node 2 (.leaf 6) (.node 132 (.node 11 (.node 4 (.leaf 21) (.node 396 (.leaf 25) (.leaf 7))) (.leaf 5)) (.leaf 4))) (.leaf 38))) (.leaf 8))) (.leaf 36))))))) (.leaf 15)) (.leaf 13)) (.leaf 12)) (.leaf 0))) (.leaf 17)) (.leaf 1))))) (.node 1 (.node 1089 (.node 3 (.node 48 (.leaf 1) (.node 99 (.leaf 17) (.node 1584 (.node 22 (.leaf 0) (.node 16 (.leaf 12) (.node 32 (.leaf 13) (.node 44 (.leaf 15) (.node 528 (.node 726 (.node 1056 (.node 1452 (.node 3267 (.node 66 (.leaf 36) (.node 2640 (.node 10 (.leaf 8) (.node 330 (.node 88 (.leaf 38) (.node 2 (.node 132 (.leaf 4) (.node 11 (.leaf 5) (.node 4 (.node 396 (.leaf 7) (.leaf 25)) (.leaf 21)))) (.leaf 6))) (.leaf 24))) (.leaf 27))) (.leaf 39)) (.leaf 34)) (.leaf 31)) (.leaf 30)) (.leaf 28)))))) (.leaf 32)))) (.node 396 (.node 99 (.node 22 (.leaf 2) (.node 4 (.leaf 20) (.node 132 (.node 6 (.leaf 23) (.node 11 (.leaf 25) (.node 825 (.node 12 (.leaf 26) (.node 594 (.node 3168 (.node 792 (.node 1782 (.node 18 (.leaf 29) (.node 2970 (.node 726 (.node 55 (.leaf 35) (.node 81 (.leaf 37) (.node 3267 (.leaf 39) (.leaf 16)))) (.leaf 30)) (.leaf 22))) (.leaf 19)) (.leaf 18)) (.leaf 11)) (.leaf 10))) (.leaf 9)))) (.leaf 21)))) (.leaf 17)) (.leaf 14))) (.leaf 33)) (.leaf 3)))

theorem upper : Forces 33 3267 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(33) = 3267 -/
theorem f2 (N : ℕ) : Forces 33 N ↔ 3267 ≤ N := by
  have := iff_of_upper 33 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K33
