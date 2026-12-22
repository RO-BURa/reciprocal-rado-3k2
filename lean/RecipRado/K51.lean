import RecipRado.Lower

/-! Certificate for k = 51: every 2-colouring of [1, 7803] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K51

def cls : List Iden := [
  ⟨1, 51, [(51, 51)]⟩,
  ⟨2, 3468, [(1, 3), (33, 204), (17, 3468)]⟩,
  ⟨2, 2754, [(4, 9), (2, 51), (45, 2754)]⟩,
  ⟨2, 2448, [(12, 51), (24, 144), (15, 153)]⟩,
  ⟨2, 918, [(18, 54), (24, 153), (9, 918)]⟩,
  ⟨3, 2448, [(1, 4), (22, 306), (28, 2448)]⟩,
  ⟨3, 11016, [(11, 34), (28, 3672), (12, 5508)]⟩,
  ⟨3, 15606, [(13, 51), (4, 54), (34, 7803)]⟩,
  ⟨3, 918, [(15, 51), (36, 918)]⟩,
  ⟨3, 2448, [(44, 144), (3, 204), (4, 306)]⟩,
  ⟨3, 153, [(51, 153)]⟩,
  ⟨4, 1836, [(1, 6), (3, 459), (47, 612)]⟩,
  ⟨4, 31212, [(2, 9), (34, 1734), (15, 1836)]⟩,
  ⟨4, 2448, [(25, 144), (23, 306), (3, 2448)]⟩,
  ⟨4, 204, [(51, 204)]⟩,
  ⟨6, 306, [(51, 306)]⟩,
  ⟨9, 612, [(1, 34), (50, 612)]⟩,
  ⟨9, 918, [(1, 54), (7, 153), (43, 918)]⟩,
  ⟨9, 459, [(51, 459)]⟩,
  ⟨34, 1734, [(51, 1734)]⟩,
  ⟨36, 2448, [(1, 136), (50, 2448)]⟩,
  ⟨36, 10404, [(43, 1734), (7, 2601), (1, 3468)]⟩,
  ⟨36, 1836, [(51, 1836)]⟩,
  ⟨51, 7344, [(1, 153), (2, 306), (48, 7344)]⟩,
  ⟨51, 7344, [(1, 153), (23, 2448), (27, 7344)]⟩,
  ⟨51, 2601, [(51, 2601)]⟩,
  ⟨54, 2754, [(51, 2754)]⟩,
  ⟨68, 62424, [(8, 2601), (42, 3672), (1, 5202)]⟩,
  ⟨68, 3468, [(51, 3468)]⟩,
  ⟨72, 124848, [(28, 2601), (22, 7344), (1, 7803)]⟩,
  ⟨72, 3672, [(51, 3672)]⟩,
  ⟨102, 124848, [(12, 2601), (24, 7344), (15, 7803)]⟩,
  ⟨102, 5202, [(51, 5202)]⟩,
  ⟨108, 124848, [(10, 2601), (20, 7344), (21, 7803)]⟩,
  ⟨108, 5508, [(51, 5508)]⟩,
  ⟨136, 124848, [(2, 2601), (38, 7344), (11, 7803)]⟩,
  ⟨144, 7344, [(51, 7344)]⟩,
  ⟨153, 7803, [(51, 7803)]⟩
]

def tree : Tree := (.node 51 (.node 1 (.leaf 0) (.node 2601 (.leaf 25) (.node 3 (.node 918 (.leaf 8) (.node 153 (.leaf 10) (.node 7803 (.node 54 (.leaf 7) (.node 2 (.node 9 (.node 2754 (.leaf 2) (.leaf 26)) (.leaf 17)) (.leaf 4))) (.leaf 37)))) (.node 153 (.node 7803 (.leaf 37) (.node 7344 (.node 306 (.leaf 23) (.node 6 (.node 2448 (.leaf 24) (.node 4 (.node 204 (.leaf 14) (.node 144 (.leaf 36) (.leaf 9))) (.leaf 5))) (.leaf 15))) (.node 72 (.node 3672 (.leaf 30) (.node 102 (.node 5202 (.leaf 32) (.node 68 (.node 3468 (.leaf 28) (.node 108 (.node 5508 (.leaf 34) (.node 34 (.node 1734 (.leaf 19) (.node 36 (.node 1836 (.leaf 22) (.node 136 (.node 2448 (.leaf 20) (.node 144 (.node 2 (.leaf 3) (.node 204 (.node 4 (.leaf 14) (.node 306 (.node 9 (.node 6 (.leaf 15) (.node 612 (.leaf 16) (.node 459 (.leaf 18) (.leaf 11)))) (.leaf 12)) (.leaf 5))) (.leaf 1))) (.leaf 36))) (.leaf 35))) (.leaf 21))) (.leaf 6))) (.leaf 33))) (.leaf 27))) (.leaf 31))) (.leaf 29)))) (.leaf 10))))) (.node 1 (.node 2601 (.node 3 (.node 153 (.leaf 10) (.node 7803 (.node 7344 (.node 72 (.leaf 29) (.node 3672 (.node 102 (.leaf 31) (.node 5202 (.node 68 (.leaf 27) (.node 3468 (.node 108 (.leaf 33) (.node 5508 (.node 34 (.leaf 6) (.node 1734 (.node 36 (.leaf 21) (.node 1836 (.node 136 (.leaf 35) (.node 2448 (.node 144 (.leaf 36) (.node 2 (.node 204 (.leaf 1) (.node 4 (.node 306 (.leaf 5) (.node 9 (.leaf 12) (.node 6 (.node 612 (.node 459 (.leaf 11) (.leaf 18)) (.leaf 16)) (.leaf 15)))) (.leaf 14))) (.leaf 3))) (.leaf 20))) (.leaf 22))) (.leaf 19))) (.leaf 34))) (.leaf 28))) (.leaf 32))) (.leaf 30))) (.node 306 (.node 6 (.leaf 15) (.node 2448 (.node 4 (.leaf 5) (.node 204 (.node 144 (.leaf 9) (.leaf 36)) (.leaf 14))) (.leaf 24))) (.leaf 23))) (.leaf 37))) (.node 918 (.node 153 (.node 7803 (.leaf 37) (.node 54 (.node 2 (.leaf 4) (.node 9 (.leaf 17) (.node 2754 (.leaf 26) (.leaf 2)))) (.leaf 7))) (.leaf 10)) (.leaf 8))) (.leaf 25)) (.leaf 0)))

theorem upper : Forces 51 7803 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(51) = 7803 -/
theorem f2 (N : ℕ) : Forces 51 N ↔ 7803 ≤ N := by
  have := iff_of_upper 51 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K51
