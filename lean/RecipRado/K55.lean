import RecipRado.Lower

/-! Certificate for k = 55: every 2-colouring of [1, 9075] has a monochromatic solution.
Author: AI Assistant -/

namespace RecipRado.K55

def cls : List Iden := [
  ⟨1, 81, [(1, 3), (54, 81)]⟩,
  ⟨1, 55, [(55, 55)]⟩,
  ⟨2, 5940, [(1, 3), (36, 220), (18, 5940)]⟩,
  ⟨2, 8910, [(15, 81), (11, 110), (29, 135)]⟩,
  ⟨3, 1320, [(1, 4), (28, 440), (26, 1320)]⟩,
  ⟨3, 1980, [(1, 4), (37, 495), (17, 1980)]⟩,
  ⟨3, 6600, [(1, 4), (40, 550), (14, 1320)]⟩,
  ⟨3, 9900, [(7, 22), (6, 2475), (42, 3300)]⟩,
  ⟨3, 18150, [(1, 25), (32, 110), (22, 9075)]⟩,
  ⟨3, 45375, [(8, 25), (22, 3025), (25, 4125)]⟩,
  ⟨3, 9075, [(17, 55), (13, 605), (25, 9075)]⟩,
  ⟨3, 18150, [(36, 110), (18, 3025), (1, 9075)]⟩,
  ⟨3, 165, [(55, 165)]⟩,
  ⟨4, 3960, [(2, 9), (4, 1320), (49, 1980)]⟩,
  ⟨4, 220, [(55, 220)]⟩,
  ⟨9, 19800, [(4, 440), (46, 495), (5, 550)]⟩,
  ⟨15, 36300, [(2, 33), (8, 7260), (45, 9075)]⟩,
  ⟨15, 9075, [(2, 165), (42, 825), (11, 3025)]⟩,
  ⟨22, 1980, [(1, 55), (54, 1980)]⟩,
  ⟨22, 1320, [(1, 220), (54, 1320)]⟩,
  ⟨25, 2475, [(1, 55), (54, 2475)]⟩,
  ⟨25, 3300, [(2, 110), (1, 165), (52, 3300)]⟩,
  ⟨25, 36300, [(24, 825), (8, 2420), (23, 3025)]⟩,
  ⟨33, 36300, [(2, 165), (8, 2420), (45, 3025)]⟩,
  ⟨55, 5940, [(1, 110), (54, 5940)]⟩,
  ⟨55, 5445, [(1, 121), (54, 5445)]⟩,
  ⟨55, 4455, [(1, 165), (54, 4455)]⟩,
  ⟨55, 9075, [(11, 825), (44, 9075)]⟩,
  ⟨55, 36300, [(40, 2420), (15, 9075)]⟩,
  ⟨55, 3025, [(55, 3025)]⟩,
  ⟨75, 9075, [(33, 3025), (22, 9075)]⟩,
  ⟨75, 4125, [(55, 4125)]⟩,
  ⟨110, 7260, [(1, 605), (54, 7260)]⟩,
  ⟨121, 9075, [(10, 3025), (45, 9075)]⟩,
  ⟨135, 245025, [(6, 4455), (9, 5445), (40, 9075)]⟩,
  ⟨165, 9075, [(55, 9075)]⟩
]

def tree : Tree := (.node 55 (.node 1 (.leaf 1) (.node 3025 (.leaf 29) (.node 9075 (.node 825 (.leaf 27) (.node 2420 (.leaf 28) (.node 25 (.node 2475 (.leaf 20) (.node 165 (.leaf 35) (.node 3 (.node 110 (.leaf 8) (.node 605 (.leaf 10) (.node 15 (.node 33 (.node 7260 (.leaf 16) (.leaf 32)) (.leaf 23)) (.leaf 17)))) (.leaf 12)))) (.leaf 22)))) (.node 75 (.node 4125 (.leaf 31) (.node 121 (.node 5445 (.leaf 25) (.node 165 (.node 3 (.leaf 12) (.node 81 (.node 25 (.node 110 (.node 2475 (.leaf 20) (.node 3300 (.leaf 21) (.node 22 (.node 1980 (.leaf 18) (.node 5940 (.leaf 24) (.node 4455 (.leaf 26) (.node 135 (.node 2 (.leaf 3) (.node 220 (.node 4 (.leaf 14) (.node 495 (.node 1320 (.leaf 19) (.node 440 (.node 550 (.node 9 (.leaf 15) (.leaf 13)) (.leaf 6)) (.leaf 4))) (.leaf 5))) (.leaf 2))) (.leaf 34))))) (.leaf 7)))) (.leaf 11)) (.leaf 9)) (.leaf 0))) (.leaf 35))) (.leaf 33))) (.leaf 30))))) (.node 1 (.node 3025 (.node 9075 (.node 75 (.leaf 30) (.node 4125 (.node 121 (.leaf 33) (.node 5445 (.node 165 (.leaf 35) (.node 3 (.node 81 (.leaf 0) (.node 25 (.leaf 9) (.node 110 (.leaf 11) (.node 2475 (.node 3300 (.node 22 (.leaf 7) (.node 1980 (.node 5940 (.node 4455 (.node 135 (.leaf 34) (.node 2 (.node 220 (.leaf 2) (.node 4 (.node 495 (.leaf 5) (.node 1320 (.node 440 (.leaf 4) (.node 550 (.leaf 6) (.node 9 (.leaf 13) (.leaf 15)))) (.leaf 19))) (.leaf 14))) (.leaf 3))) (.leaf 26)) (.leaf 24)) (.leaf 18))) (.leaf 21)) (.leaf 20))))) (.leaf 12))) (.leaf 25))) (.leaf 31))) (.node 825 (.node 2420 (.node 25 (.leaf 22) (.node 2475 (.node 165 (.node 3 (.leaf 12) (.node 110 (.node 605 (.node 15 (.leaf 17) (.node 33 (.leaf 23) (.node 7260 (.leaf 32) (.leaf 16)))) (.leaf 10)) (.leaf 8))) (.leaf 35)) (.leaf 20))) (.leaf 28)) (.leaf 27))) (.leaf 29)) (.leaf 1)))

theorem upper : Forces 55 9075 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(55) = 9075 -/
theorem f2 (N : ℕ) : Forces 55 N ↔ 9075 ≤ N := by
  have := iff_of_upper 55 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K55
