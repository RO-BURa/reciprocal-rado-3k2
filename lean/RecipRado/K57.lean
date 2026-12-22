import RecipRado.Lower

/-! Certificate for k = 57: every 2-colouring of [1, 9747] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K57

def cls : List Iden := [
  ⟨1, 3078, [(14, 19), (36, 162), (7, 171)]⟩,
  ⟨1, 57, [(57, 57)]⟩,
  ⟨2, 4332, [(1, 3), (37, 228), (19, 4332)]⟩,
  ⟨2, 3078, [(14, 57), (9, 162), (34, 171)]⟩,
  ⟨3, 4104, [(1, 4), (26, 342), (30, 4104)]⟩,
  ⟨3, 8664, [(1, 4), (37, 456), (19, 8664)]⟩,
  ⟨3, 3078, [(11, 57), (12, 162), (34, 513)]⟩,
  ⟨3, 6156, [(5, 57), (36, 162), (16, 684)]⟩,
  ⟨3, 3078, [(52, 162), (4, 342), (1, 1539)]⟩,
  ⟨3, 171, [(57, 171)]⟩,
  ⟨4, 12996, [(9, 38), (27, 3249), (21, 4332)]⟩,
  ⟨4, 228, [(57, 228)]⟩,
  ⟨6, 51984, [(1, 8), (38, 1083), (18, 2736)]⟩,
  ⟨6, 19494, [(3, 19), (9, 2166), (45, 9747)]⟩,
  ⟨6, 58482, [(4, 57), (15, 162), (38, 9747)]⟩,
  ⟨6, 2052, [(15, 171), (36, 513), (6, 684)]⟩,
  ⟨6, 342, [(57, 342)]⟩,
  ⟨8, 456, [(57, 456)]⟩,
  ⟨9, 175446, [(2, 19), (36, 9234), (19, 9747)]⟩,
  ⟨9, 38988, [(14, 171), (19, 1083), (24, 2052)]⟩,
  ⟨19, 1083, [(57, 1083)]⟩,
  ⟨38, 2736, [(1, 171), (56, 2736)]⟩,
  ⟨38, 2166, [(57, 2166)]⟩,
  ⟨57, 77976, [(1, 114), (18, 4104), (38, 8664)]⟩,
  ⟨57, 9234, [(1, 171), (2, 342), (54, 9234)]⟩,
  ⟨57, 175446, [(14, 1083), (36, 9234), (7, 9747)]⟩,
  ⟨57, 9234, [(21, 1539), (36, 9234)]⟩,
  ⟨57, 18468, [(30, 2052), (27, 9234)]⟩,
  ⟨57, 3249, [(57, 3249)]⟩,
  ⟨72, 25992, [(38, 3249), (19, 8664)]⟩,
  ⟨72, 4104, [(57, 4104)]⟩,
  ⟨76, 77976, [(35, 3249), (10, 8664), (12, 9747)]⟩,
  ⟨76, 4332, [(57, 4332)]⟩,
  ⟨114, 175446, [(14, 3249), (9, 9234), (34, 9747)]⟩,
  ⟨114, 6498, [(57, 6498)]⟩,
  ⟨152, 77976, [(3, 4104), (6, 6498), (48, 9747)]⟩,
  ⟨152, 8664, [(57, 8664)]⟩,
  ⟨162, 9234, [(57, 9234)]⟩,
  ⟨171, 9747, [(57, 9747)]⟩
]

def tree : Tree := (.node 57 (.node 1 (.leaf 1) (.node 3249 (.leaf 28) (.node 9234 (.node 1539 (.leaf 26) (.node 2052 (.leaf 27) (.node 162 (.leaf 37) (.node 171 (.node 3 (.leaf 9) (.node 342 (.leaf 24) (.leaf 8))) (.node 19 (.node 3 (.node 1083 (.leaf 20) (.node 9 (.node 9747 (.leaf 18) (.leaf 38)) (.leaf 19))) (.leaf 9)) (.leaf 0)))))) (.node 162 (.node 171 (.node 2 (.leaf 3) (.node 3 (.leaf 9) (.node 9747 (.leaf 38) (.node 114 (.node 6498 (.leaf 34) (.node 8664 (.node 4104 (.leaf 23) (.node 72 (.node 152 (.leaf 36) (.leaf 35)) (.leaf 30))) (.node 72 (.node 4104 (.leaf 30) (.node 76 (.node 4332 (.leaf 32) (.node 228 (.node 4 (.leaf 11) (.node 342 (.node 456 (.node 38 (.node 6 (.leaf 16) (.node 8 (.leaf 17) (.node 2736 (.leaf 21) (.node 1083 (.node 19 (.leaf 20) (.node 2166 (.leaf 22) (.leaf 13))) (.leaf 12))))) (.leaf 10)) (.leaf 5)) (.leaf 4))) (.leaf 2))) (.leaf 31))) (.leaf 29)))) (.leaf 33))))) (.node 3 (.node 513 (.leaf 6) (.node 684 (.leaf 7) (.node 6 (.node 9747 (.leaf 14) (.leaf 38)) (.leaf 15)))) (.leaf 9))) (.leaf 37))))) (.node 1 (.node 3249 (.node 9234 (.node 162 (.leaf 37) (.node 171 (.node 3 (.leaf 9) (.node 513 (.node 684 (.node 6 (.leaf 15) (.node 9747 (.leaf 38) (.leaf 14))) (.leaf 7)) (.leaf 6))) (.node 2 (.node 3 (.node 9747 (.node 114 (.leaf 33) (.node 6498 (.node 8664 (.node 72 (.leaf 29) (.node 4104 (.node 76 (.leaf 31) (.node 4332 (.node 228 (.leaf 2) (.node 4 (.node 342 (.leaf 4) (.node 456 (.leaf 5) (.node 38 (.leaf 10) (.node 6 (.node 8 (.node 2736 (.node 1083 (.leaf 12) (.node 19 (.node 2166 (.leaf 13) (.leaf 22)) (.leaf 20))) (.leaf 21)) (.leaf 17)) (.leaf 16))))) (.leaf 11))) (.leaf 32))) (.leaf 30))) (.node 4104 (.node 72 (.leaf 30) (.node 152 (.leaf 35) (.leaf 36))) (.leaf 23))) (.leaf 34))) (.leaf 38)) (.leaf 9)) (.leaf 3)))) (.node 1539 (.node 2052 (.node 162 (.node 171 (.node 19 (.leaf 0) (.node 3 (.leaf 9) (.node 1083 (.node 9 (.leaf 19) (.node 9747 (.leaf 38) (.leaf 18))) (.leaf 20)))) (.node 3 (.node 342 (.leaf 8) (.leaf 24)) (.leaf 9))) (.leaf 37)) (.leaf 27)) (.leaf 26))) (.leaf 28)) (.leaf 1)))

theorem upper : Forces 57 9747 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(57) = 9747 -/
theorem f2 (N : ℕ) : Forces 57 N ↔ 9747 ≤ N := by
  have := iff_of_upper 57 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K57
