import RecipRado.Lower

/-! Certificate for k = 3561: every 2-colouring of [1, 38042163] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3561

def cls : List Iden := [
  ⟨1, 7120, [(1, 2), (3560, 7120)]⟩,
  ⟨1, 5340, [(1, 3), (3560, 5340)]⟩,
  ⟨1, 21372, [(7, 12), (1797, 7124), (1757, 10686)]⟩,
  ⟨1, 4096, [(535, 2048), (3026, 4096)]⟩,
  ⟨1, 3171960, [(2670, 3560), (891, 3564)]⟩,
  ⟨1, 3561, [(3561, 3561)]⟩,
  ⟨2, 21360, [(1, 3), (3560, 21360)]⟩,
  ⟨2, 4102272, [(864, 3456), (2592, 10683), (105, 14244)]⟩,
  ⟨2, 22578021960, [(890, 3560), (890, 3561), (1781, 25368564)]⟩,
  ⟨2, 7530233040, [(890, 3561), (891, 3564), (1780, 25354320)]⟩,
  ⟨2, 12684282, [(1780, 3561), (1781, 12684282)]⟩,
  ⟨2, 7124, [(1, 3562), (3560, 7124)]⟩,
  ⟨2, 10686, [(891, 3562), (2670, 10686)]⟩,
  ⟨2, 8204544, [(3264, 6912), (296, 10683), (1, 14244)]⟩,
  ⟨2, 7122, [(3561, 7122)]⟩,
  ⟨3, 42720, [(1, 4), (3560, 42720)]⟩,
  ⟨3, 21360, [(1, 6), (3560, 21360)]⟩,
  ⟨3, 38031480, [(1, 12), (890, 3561), (2670, 38031480)]⟩,
  ⟨3, 9738793728, [(248, 3456), (923, 3561), (16, 6912), (2374, 38042163)]⟩,
  ⟨3, 21366, [(1, 3561), (1778, 7122), (1782, 21366)]⟩,
  ⟨3, 21372, [(2, 7124), (3559, 10686)]⟩,
  ⟨3, 10683, [(3561, 10683)]⟩,
  ⟨4, 42720, [(1, 6), (3560, 42720)]⟩,
  ⟨4, 21360, [(1, 5340), (888, 7120), (2672, 21360)]⟩,
  ⟨4, 76062960, [(1780, 10683), (1780, 21360), (1, 21366)]⟩,
  ⟨4, 14244, [(3561, 14244)]⟩,
  ⟨6, 85440, [(1, 8), (3560, 85440)]⟩,
  ⟨6, 42720, [(3559, 21360), (2, 42720)]⟩,
  ⟨6, 21366, [(3561, 21366)]⟩,
  ⟨8, 85440, [(1, 12), (3560, 85440)]⟩,
  ⟨8, 42720, [(1779, 21360), (1782, 42720)]⟩,
  ⟨12, 170880, [(1, 16), (3560, 170880)]⟩,
  ⟨12, 85440, [(3559, 42720), (2, 85440)]⟩,
  ⟨16, 170880, [(1, 24), (3560, 170880)]⟩,
  ⟨16, 85440, [(1779, 42720), (1782, 85440)]⟩,
  ⟨24, 341760, [(1, 32), (3560, 341760)]⟩,
  ⟨24, 170880, [(3559, 85440), (2, 170880)]⟩,
  ⟨32, 341760, [(1, 48), (3560, 341760)]⟩,
  ⟨32, 170880, [(1779, 85440), (1782, 170880)]⟩,
  ⟨48, 683520, [(1, 64), (3560, 683520)]⟩,
  ⟨48, 341760, [(3559, 170880), (2, 341760)]⟩,
  ⟨64, 683520, [(1, 96), (3560, 683520)]⟩,
  ⟨64, 341760, [(1779, 170880), (1782, 341760)]⟩,
  ⟨96, 1367040, [(1, 128), (3560, 1367040)]⟩,
  ⟨96, 683520, [(3559, 341760), (2, 683520)]⟩,
  ⟨128, 1367040, [(1, 192), (3560, 1367040)]⟩,
  ⟨128, 683520, [(1779, 341760), (1782, 683520)]⟩,
  ⟨192, 2734080, [(1, 256), (3560, 2734080)]⟩,
  ⟨192, 1367040, [(3559, 683520), (2, 1367040)]⟩,
  ⟨256, 2734080, [(1, 384), (3560, 2734080)]⟩,
  ⟨256, 1367040, [(1779, 683520), (1782, 1367040)]⟩,
  ⟨384, 5468160, [(1, 512), (3560, 5468160)]⟩,
  ⟨384, 2734080, [(3559, 1367040), (2, 2734080)]⟩,
  ⟨512, 5468160, [(1, 768), (3560, 5468160)]⟩,
  ⟨512, 2734080, [(1779, 1367040), (1782, 2734080)]⟩,
  ⟨768, 10936320, [(1, 1024), (3560, 10936320)]⟩,
  ⟨768, 5468160, [(3559, 2734080), (2, 5468160)]⟩,
  ⟨1024, 10936320, [(1, 1536), (3560, 10936320)]⟩,
  ⟨1024, 5468160, [(1779, 2734080), (1782, 5468160)]⟩,
  ⟨1536, 21872640, [(1, 2048), (3560, 21872640)]⟩,
  ⟨1536, 10936320, [(3559, 5468160), (2, 10936320)]⟩,
  ⟨2048, 10936320, [(1779, 5468160), (1782, 10936320)]⟩,
  ⟨3072, 21872640, [(3559, 10936320), (2, 21872640)]⟩,
  ⟨3456, 12306816, [(3561, 12306816)]⟩,
  ⟨3560, 76062960, [(4, 21360), (8, 25354320), (3549, 38031480)]⟩,
  ⟨3562, 12684282, [(3561, 12684282)]⟩,
  ⟨4096, 21872640, [(1779, 10936320), (1782, 21872640)]⟩,
  ⟨6912, 24613632, [(3561, 24613632)]⟩,
  ⟨7122, 25368564, [(1, 12684282), (3560, 25368564)]⟩,
  ⟨10683, 38042163, [(3561, 38042163)]⟩
]

def tree : Tree := (.node 3 (.node 10683 (.leaf 21) (.node 38042163 (.node 21360 (.node 2 (.leaf 6) (.node 7122 (.node 6 (.leaf 16) (.node 21366 (.node 3561 (.leaf 19) (.node 1 (.node 5340 (.leaf 1) (.node 12684282 (.node 3562 (.leaf 65) (.node 7124 (.node 10686 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 85440 (.node 6 (.leaf 26) (.node 42720 (.node 4 (.leaf 15) (.node 21366 (.node 14244 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 170880 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 341760 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 683520 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1367040 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2734080 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5468160 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 10936320 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 21872640 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5340 (.leaf 1) (.node 3561 (.leaf 5) (.node 7120 (.node 2 (.leaf 0) (.node 12684282 (.node 7122 (.node 3562 (.leaf 65) (.node 7124 (.node 10686 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 42720 (.leaf 15) (.node 14244 (.leaf 25) (.node 6 (.node 21366 (.leaf 28) (.node 12 (.node 16 (.node 170880 (.leaf 31) (.node 24 (.node 32 (.node 341760 (.leaf 35) (.node 48 (.node 64 (.node 683520 (.leaf 39) (.node 96 (.node 128 (.node 1367040 (.leaf 43) (.node 192 (.node 256 (.node 2734080 (.leaf 47) (.node 384 (.node 512 (.node 5468160 (.leaf 51) (.node 768 (.node 1024 (.node 10936320 (.leaf 55) (.node 1536 (.node 2048 (.node 21872640 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3561 (.node 38031480 (.leaf 17) (.node 2 (.node 12684282 (.leaf 10) (.node 7122 (.leaf 14) (.node 3562 (.node 7124 (.leaf 11) (.node 10686 (.leaf 12) (.node 25368564 (.node 3560 (.leaf 8) (.node 3564 (.node 25354320 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7120 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 21366 (.node 14244 (.node 6 (.leaf 28) (.node 42720 (.node 1 (.node 5340 (.leaf 1) (.node 3561 (.leaf 5) (.node 7120 (.node 2 (.leaf 0) (.node 12684282 (.node 7122 (.node 3562 (.leaf 65) (.node 7124 (.node 10686 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3561 (.node 7122 (.leaf 19) (.node 2 (.node 12684282 (.leaf 10) (.node 3562 (.node 7124 (.leaf 11) (.node 10686 (.leaf 12) (.node 12 (.node 38031480 (.leaf 17) (.node 25368564 (.node 3560 (.leaf 8) (.node 3564 (.node 25354320 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 42720 (.node 4 (.leaf 15) (.node 21366 (.node 14244 (.node 6 (.leaf 28) (.node 85440 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 170880 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 341760 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 683520 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1367040 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2734080 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5468160 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 10936320 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 21872640 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5340 (.leaf 1) (.node 3561 (.leaf 5) (.node 7120 (.node 2 (.leaf 0) (.node 12684282 (.node 7122 (.node 3562 (.leaf 65) (.node 7124 (.node 10686 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 10683 (.node 38042163 (.leaf 69) (.node 21360 (.node 8 (.node 42720 (.leaf 30) (.node 4 (.node 21366 (.leaf 24) (.node 14244 (.leaf 25) (.node 6 (.node 85440 (.leaf 26) (.node 12 (.node 16 (.node 170880 (.leaf 31) (.node 24 (.node 32 (.node 341760 (.leaf 35) (.node 48 (.node 64 (.node 683520 (.leaf 39) (.node 96 (.node 128 (.node 1367040 (.leaf 43) (.node 192 (.node 256 (.node 2734080 (.leaf 47) (.node 384 (.node 512 (.node 5468160 (.leaf 51) (.node 768 (.node 1024 (.node 10936320 (.leaf 55) (.node 1536 (.node 2048 (.node 21872640 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5340 (.node 3561 (.node 7120 (.leaf 23) (.node 2 (.node 12684282 (.leaf 10) (.node 7122 (.leaf 14) (.node 3562 (.node 7124 (.leaf 11) (.node 10686 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 85440 (.node 4 (.node 21366 (.leaf 24) (.node 14244 (.leaf 25) (.node 6 (.node 42720 (.leaf 22) (.node 1 (.node 3561 (.leaf 5) (.node 7122 (.node 2 (.leaf 14) (.node 12684282 (.node 3562 (.leaf 65) (.node 7124 (.node 10686 (.node 12 (.leaf 2) (.node 38031480 (.node 25368564 (.leaf 68) (.node 3560 (.node 3564 (.leaf 4) (.node 25354320 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5340 (.node 3561 (.node 7120 (.leaf 23) (.node 2 (.node 12684282 (.leaf 10) (.node 7122 (.leaf 14) (.node 3562 (.node 7124 (.leaf 11) (.node 10686 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 42720 (.node 14244 (.node 6 (.leaf 27) (.node 21366 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 170880 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 341760 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 683520 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1367040 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2734080 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5468160 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 10936320 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 21872640 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3561 (.leaf 5) (.node 38031480 (.node 2 (.node 7120 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 12684282 (.node 7122 (.node 3562 (.leaf 65) (.node 7124 (.node 10686 (.node 25368564 (.leaf 68) (.node 3560 (.node 3564 (.leaf 4) (.node 25354320 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 42720 (.leaf 27) (.node 4 (.node 21366 (.leaf 24) (.node 14244 (.leaf 25) (.node 12 (.node 16 (.node 170880 (.leaf 31) (.node 24 (.node 32 (.node 341760 (.leaf 35) (.node 48 (.node 64 (.node 683520 (.leaf 39) (.node 96 (.node 128 (.node 1367040 (.leaf 43) (.node 192 (.node 256 (.node 2734080 (.leaf 47) (.node 384 (.node 512 (.node 5468160 (.leaf 51) (.node 768 (.node 1024 (.node 10936320 (.leaf 55) (.node 1536 (.node 2048 (.node 21872640 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5340 (.node 3561 (.node 7120 (.leaf 23) (.node 2 (.node 12684282 (.leaf 10) (.node 7122 (.leaf 14) (.node 3562 (.node 7124 (.leaf 11) (.node 10686 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7122 (.leaf 14) (.node 6 (.node 21366 (.leaf 28) (.node 3561 (.node 1 (.leaf 5) (.node 5340 (.node 12684282 (.leaf 10) (.node 3562 (.node 7124 (.leaf 11) (.node 10686 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3561 38042163 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3561) = 38042163 -/
theorem f2 (N : ℕ) : Forces 3561 N ↔ 38042163 ≤ N := by
  have := iff_of_upper 3561 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3561
