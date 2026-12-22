import RecipRado.Lower

/-! Certificate for k = 39: every 2-colouring of [1, 4563] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K39

def cls : List Iden := [
  ⟨1, 39, [(39, 39)]⟩,
  ⟨2, 2028, [(1, 3), (25, 156), (13, 2028)]⟩,
  ⟨2, 1404, [(9, 39), (18, 108), (12, 117)]⟩,
  ⟨3, 2808, [(1, 4), (28, 351), (10, 2808)]⟩,
  ⟨3, 936, [(4, 18), (3, 39), (32, 936)]⟩,
  ⟨3, 702, [(1, 27), (10, 39), (28, 702)]⟩,
  ⟨3, 4212, [(7, 39), (8, 54), (24, 4212)]⟩,
  ⟨3, 1053, [(12, 39), (27, 1053)]⟩,
  ⟨3, 27378, [(20, 78), (6, 81), (13, 4563)]⟩,
  ⟨3, 1404, [(30, 108), (8, 156), (1, 234)]⟩,
  ⟨3, 117, [(39, 117)]⟩,
  ⟨4, 4212, [(2, 9), (6, 1053), (31, 1404)]⟩,
  ⟨4, 6084, [(3, 13), (9, 1521), (27, 2028)]⟩,
  ⟨4, 5616, [(21, 108), (10, 234), (8, 624)]⟩,
  ⟨4, 156, [(39, 156)]⟩,
  ⟨9, 351, [(39, 351)]⟩,
  ⟨13, 2808, [(1, 39), (2, 52), (36, 2808)]⟩,
  ⟨13, 1404, [(1, 39), (2, 78), (36, 1404)]⟩,
  ⟨13, 1053, [(1, 39), (2, 117), (36, 1053)]⟩,
  ⟨18, 702, [(39, 702)]⟩,
  ⟨27, 9126, [(1, 39), (4, 1014), (34, 4563)]⟩,
  ⟨27, 9126, [(1, 39), (28, 3042), (10, 4563)]⟩,
  ⟨27, 1053, [(39, 1053)]⟩,
  ⟨39, 4212, [(1, 117), (2, 234), (36, 4212)]⟩,
  ⟨39, 16848, [(12, 624), (27, 4212)]⟩,
  ⟨39, 1521, [(39, 1521)]⟩,
  ⟨52, 54756, [(24, 1521), (9, 4212), (6, 4563)]⟩,
  ⟨52, 2028, [(39, 2028)]⟩,
  ⟨54, 9126, [(1, 702), (7, 1014), (31, 3042)]⟩,
  ⟨78, 54756, [(9, 1521), (18, 4212), (12, 4563)]⟩,
  ⟨78, 3042, [(39, 3042)]⟩,
  ⟨81, 8424, [(2, 936), (2, 1053), (35, 4212)]⟩,
  ⟨108, 4212, [(39, 4212)]⟩,
  ⟨117, 4563, [(39, 4563)]⟩
]

def tree : Tree := (.node 39 (.node 1 (.leaf 0) (.node 1521 (.leaf 25) (.node 3 (.node 1053 (.leaf 7) (.node 117 (.leaf 10) (.node 27 (.node 702 (.leaf 5) (.node 18 (.node 936 (.leaf 4) (.node 4563 (.node 1014 (.leaf 20) (.node 3042 (.leaf 21) (.node 54 (.node 4212 (.leaf 6) (.node 78 (.node 81 (.leaf 8) (.leaf 31)) (.leaf 30))) (.leaf 28)))) (.leaf 33))) (.leaf 19))) (.leaf 22)))) (.node 117 (.node 4563 (.leaf 33) (.node 4212 (.node 234 (.leaf 23) (.node 624 (.leaf 24) (.node 108 (.leaf 32) (.node 156 (.node 4 (.leaf 14) (.leaf 13)) (.leaf 9))))) (.node 52 (.node 2028 (.leaf 27) (.node 78 (.node 3042 (.leaf 30) (.node 108 (.node 2 (.leaf 2) (.node 156 (.node 4 (.leaf 14) (.node 13 (.node 2808 (.leaf 16) (.node 351 (.node 9 (.leaf 15) (.node 1404 (.leaf 17) (.node 1053 (.leaf 18) (.leaf 11)))) (.leaf 3))) (.leaf 12))) (.leaf 1))) (.leaf 32))) (.leaf 29))) (.leaf 26)))) (.leaf 10))))) (.node 1 (.node 1521 (.node 3 (.node 117 (.leaf 10) (.node 4563 (.node 4212 (.node 52 (.leaf 26) (.node 2028 (.node 78 (.leaf 29) (.node 3042 (.node 108 (.leaf 32) (.node 2 (.node 156 (.leaf 1) (.node 4 (.node 13 (.leaf 12) (.node 2808 (.node 351 (.leaf 3) (.node 9 (.node 1404 (.node 1053 (.leaf 11) (.leaf 18)) (.leaf 17)) (.leaf 15))) (.leaf 16))) (.leaf 14))) (.leaf 2))) (.leaf 30))) (.leaf 27))) (.node 234 (.node 624 (.node 108 (.node 156 (.leaf 9) (.node 4 (.leaf 13) (.leaf 14))) (.leaf 32)) (.leaf 24)) (.leaf 23))) (.leaf 33))) (.node 1053 (.node 117 (.node 27 (.leaf 22) (.node 702 (.node 18 (.leaf 19) (.node 936 (.node 4563 (.leaf 33) (.node 1014 (.node 3042 (.node 54 (.leaf 28) (.node 4212 (.node 78 (.leaf 30) (.node 81 (.leaf 31) (.leaf 8))) (.leaf 6))) (.leaf 21)) (.leaf 20))) (.leaf 4))) (.leaf 5))) (.leaf 10)) (.leaf 7))) (.leaf 25)) (.leaf 0)))

theorem upper : Forces 39 4563 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(39) = 4563 -/
theorem f2 (N : ℕ) : Forces 39 N ↔ 4563 ≤ N := by
  have := iff_of_upper 39 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K39
