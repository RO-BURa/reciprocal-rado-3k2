import RecipRado.Lower

/-! Certificate for k = 1761: every 2-colouring of [1, 9303363] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1761

def cls : List Iden := [
  ⟨1, 3520, [(1, 2), (1760, 3520)]⟩,
  ⟨1, 2640, [(1, 3), (1760, 2640)]⟩,
  ⟨1, 10572, [(7, 12), (897, 3524), (857, 5286)]⟩,
  ⟨1, 15849, [(20, 27), (1184, 5283), (557, 15849)]⟩,
  ⟨1, 31698, [(40, 54), (1194, 5283), (527, 15849)]⟩,
  ⟨1, 21132, [(441, 587), (1296, 5283), (24, 7044)]⟩,
  ⟨1, 2048, [(287, 1024), (1474, 2048)]⟩,
  ⟨1, 21132, [(1007, 1174), (744, 5283), (10, 7044)]⟩,
  ⟨1, 776160, [(1320, 1760), (441, 1764)]⟩,
  ⟨1, 1761, [(1761, 1761)]⟩,
  ⟨2, 10560, [(1, 3), (1760, 10560)]⟩,
  ⟨2, 21132, [(2, 9), (593, 5283), (1166, 7044)]⟩,
  ⟨2, 2730536160, [(440, 1760), (440, 1761), (881, 6205764)]⟩,
  ⟨2, 911211840, [(440, 1761), (441, 1764), (880, 6198720)]⟩,
  ⟨2, 3102882, [(880, 1761), (881, 3102882)]⟩,
  ⟨2, 3524, [(1, 1762), (1760, 3524)]⟩,
  ⟨2, 5286, [(441, 1762), (1320, 5286)]⟩,
  ⟨2, 21132, [(705, 2348), (1053, 5283), (3, 7044)]⟩,
  ⟨2, 3522, [(1761, 3522)]⟩,
  ⟨3, 21120, [(1, 4), (1760, 21120)]⟩,
  ⟨3, 10560, [(1, 6), (1760, 10560)]⟩,
  ⟨3, 9298080, [(1, 12), (440, 1761), (1320, 9298080)]⟩,
  ⟨3, 18606726, [(7, 54), (137, 1761), (443, 3522), (1174, 9303363)]⟩,
  ⟨3, 10566, [(1, 1761), (878, 3522), (882, 10566)]⟩,
  ⟨3, 10572, [(2, 3524), (1759, 5286)]⟩,
  ⟨3, 5283, [(1761, 5283)]⟩,
  ⟨4, 21120, [(1, 6), (1760, 21120)]⟩,
  ⟨4, 10560, [(1, 2640), (438, 3520), (1322, 10560)]⟩,
  ⟨4, 18596160, [(880, 5283), (880, 10560), (1, 10566)]⟩,
  ⟨4, 7044, [(1761, 7044)]⟩,
  ⟨6, 42240, [(1, 8), (1760, 42240)]⟩,
  ⟨6, 21120, [(1759, 10560), (2, 21120)]⟩,
  ⟨6, 10566, [(1761, 10566)]⟩,
  ⟨8, 42240, [(1, 12), (1760, 42240)]⟩,
  ⟨8, 21120, [(879, 10560), (882, 21120)]⟩,
  ⟨9, 15849, [(1761, 15849)]⟩,
  ⟨12, 84480, [(1, 16), (1760, 84480)]⟩,
  ⟨12, 42240, [(1759, 21120), (2, 42240)]⟩,
  ⟨16, 84480, [(1, 24), (1760, 84480)]⟩,
  ⟨16, 42240, [(879, 21120), (882, 42240)]⟩,
  ⟨24, 168960, [(1, 32), (1760, 168960)]⟩,
  ⟨24, 84480, [(1759, 42240), (2, 84480)]⟩,
  ⟨27, 47547, [(1761, 47547)]⟩,
  ⟨32, 168960, [(1, 48), (1760, 168960)]⟩,
  ⟨32, 84480, [(879, 42240), (882, 84480)]⟩,
  ⟨48, 337920, [(1, 64), (1760, 337920)]⟩,
  ⟨48, 168960, [(1759, 84480), (2, 168960)]⟩,
  ⟨54, 95094, [(1761, 95094)]⟩,
  ⟨64, 337920, [(1, 96), (1760, 337920)]⟩,
  ⟨64, 168960, [(879, 84480), (882, 168960)]⟩,
  ⟨96, 675840, [(1, 128), (1760, 675840)]⟩,
  ⟨96, 337920, [(1759, 168960), (2, 337920)]⟩,
  ⟨128, 675840, [(1, 192), (1760, 675840)]⟩,
  ⟨128, 337920, [(879, 168960), (882, 337920)]⟩,
  ⟨192, 1351680, [(1, 256), (1760, 1351680)]⟩,
  ⟨192, 675840, [(1759, 337920), (2, 675840)]⟩,
  ⟨256, 1351680, [(1, 384), (1760, 1351680)]⟩,
  ⟨256, 675840, [(879, 337920), (882, 675840)]⟩,
  ⟨384, 2703360, [(1, 512), (1760, 2703360)]⟩,
  ⟨384, 1351680, [(1759, 675840), (2, 1351680)]⟩,
  ⟨512, 2703360, [(1, 768), (1760, 2703360)]⟩,
  ⟨512, 1351680, [(879, 675840), (882, 1351680)]⟩,
  ⟨587, 1033707, [(1761, 1033707)]⟩,
  ⟨768, 5406720, [(1, 1024), (1760, 5406720)]⟩,
  ⟨768, 2703360, [(1759, 1351680), (2, 2703360)]⟩,
  ⟨1024, 2703360, [(879, 1351680), (882, 2703360)]⟩,
  ⟨1174, 2067414, [(1761, 2067414)]⟩,
  ⟨1536, 5406720, [(1759, 2703360), (2, 5406720)]⟩,
  ⟨1760, 18596160, [(4, 10560), (8, 6198720), (1749, 9298080)]⟩,
  ⟨1762, 3102882, [(1761, 3102882)]⟩,
  ⟨2048, 5406720, [(879, 2703360), (882, 5406720)]⟩,
  ⟨2348, 4134828, [(1761, 4134828)]⟩,
  ⟨3522, 6205764, [(1, 3102882), (1760, 6205764)]⟩,
  ⟨5283, 9303363, [(1761, 9303363)]⟩
]

def tree : Tree := (.node 3 (.node 5283 (.leaf 25) (.node 9303363 (.node 10560 (.node 2 (.leaf 10) (.node 3522 (.node 6 (.leaf 20) (.node 10566 (.node 1761 (.leaf 23) (.node 1 (.node 2640 (.leaf 1) (.node 3102882 (.node 1762 (.leaf 69) (.node 3524 (.node 5286 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 9))) (.leaf 32))) (.leaf 18))) (.node 8 (.node 42240 (.node 6 (.leaf 30) (.node 21120 (.node 4 (.leaf 19) (.node 10566 (.node 7044 (.node 12 (.leaf 33) (.node 16 (.leaf 39) (.node 84480 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 168960 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 337920 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 675840 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 1351680 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 2703360 (.node 768 (.leaf 64) (.node 1024 (.leaf 65) (.node 5406720 (.node 1536 (.leaf 67) (.node 2048 (.leaf 70) (.node 1 (.node 2640 (.leaf 1) (.node 1761 (.leaf 9) (.node 3520 (.node 2 (.leaf 0) (.node 3102882 (.node 3522 (.node 1762 (.leaf 69) (.node 3524 (.node 5286 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 63)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 29)) (.leaf 28))) (.leaf 31))) (.node 4 (.node 21120 (.leaf 19) (.node 7044 (.leaf 29) (.node 6 (.node 10566 (.leaf 32) (.node 12 (.node 16 (.node 84480 (.leaf 36) (.node 24 (.node 32 (.node 168960 (.leaf 40) (.node 48 (.node 64 (.node 337920 (.leaf 45) (.node 96 (.node 128 (.node 675840 (.leaf 50) (.node 192 (.node 256 (.node 1351680 (.leaf 54) (.node 384 (.node 512 (.node 2703360 (.leaf 58) (.node 768 (.node 1024 (.node 5406720 (.leaf 63) (.node 1536 (.node 2048 (.node 1 (.leaf 6) (.node 587 (.node 1174 (.node 1761 (.node 9298080 (.leaf 21) (.node 1033707 (.leaf 62) (.node 2067414 (.leaf 66) (.node 2 (.node 3102882 (.leaf 14) (.node 3522 (.leaf 18) (.node 1762 (.node 3524 (.leaf 15) (.node 5286 (.leaf 16) (.node 6205764 (.node 1760 (.leaf 12) (.node 1764 (.node 6198720 (.leaf 13) (.leaf 68)) (.leaf 8))) (.leaf 72)))) (.leaf 69)))) (.node 3520 (.node 9 (.node 2348 (.node 3522 (.node 54 (.leaf 22) (.node 15849 (.leaf 35) (.leaf 4))) (.leaf 18)) (.leaf 17)) (.leaf 11)) (.leaf 0)))))) (.leaf 9)) (.leaf 7)) (.leaf 5))) (.leaf 70)) (.leaf 67))) (.leaf 65)) (.leaf 64))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 31)))) (.node 10566 (.node 7044 (.node 6 (.leaf 32) (.node 21120 (.node 1 (.node 2640 (.leaf 1) (.node 1761 (.leaf 9) (.node 3520 (.node 2 (.leaf 0) (.node 3102882 (.node 3522 (.node 1762 (.leaf 69) (.node 3524 (.node 5286 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.node 1761 (.node 3522 (.leaf 23) (.node 2 (.node 3102882 (.leaf 14) (.node 1762 (.node 3524 (.leaf 15) (.node 5286 (.leaf 16) (.node 12 (.node 9298080 (.leaf 21) (.node 6205764 (.node 1760 (.leaf 12) (.node 1764 (.node 6198720 (.leaf 13) (.leaf 68)) (.leaf 8))) (.leaf 72))) (.leaf 2)))) (.leaf 69))) (.leaf 18))) (.leaf 9))) (.leaf 26))) (.leaf 29)) (.leaf 28)))) (.node 21120 (.node 4 (.leaf 19) (.node 10566 (.node 7044 (.node 6 (.leaf 32) (.node 42240 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 84480 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 168960 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 337920 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 675840 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 1351680 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 2703360 (.node 768 (.leaf 64) (.node 1024 (.leaf 65) (.node 5406720 (.node 1536 (.leaf 67) (.node 2048 (.leaf 70) (.node 1 (.node 2640 (.leaf 1) (.node 1761 (.leaf 9) (.node 3520 (.node 2 (.leaf 0) (.node 3102882 (.node 3522 (.node 1762 (.leaf 69) (.node 3524 (.node 5286 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 63)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 30))) (.leaf 29)) (.leaf 28))) (.leaf 34)))) (.leaf 73))) (.node 5283 (.node 9303363 (.leaf 73) (.node 10560 (.node 8 (.node 21120 (.leaf 34) (.node 4 (.node 10566 (.leaf 28) (.node 7044 (.leaf 29) (.node 6 (.node 42240 (.leaf 30) (.node 12 (.node 16 (.node 84480 (.leaf 36) (.node 24 (.node 32 (.node 168960 (.leaf 40) (.node 48 (.node 64 (.node 337920 (.leaf 45) (.node 96 (.node 128 (.node 675840 (.leaf 50) (.node 192 (.node 256 (.node 1351680 (.leaf 54) (.node 384 (.node 512 (.node 2703360 (.leaf 58) (.node 768 (.node 1024 (.node 5406720 (.leaf 63) (.node 1536 (.node 2048 (.node 1 (.leaf 6) (.node 2640 (.node 1761 (.node 3520 (.leaf 27) (.node 2 (.node 3102882 (.leaf 14) (.node 3522 (.leaf 18) (.node 1762 (.node 3524 (.leaf 15) (.node 5286 (.leaf 16) (.leaf 24))) (.leaf 69)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 70)) (.leaf 67))) (.leaf 65)) (.leaf 64))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 32)))) (.leaf 19))) (.node 42240 (.node 4 (.node 10566 (.leaf 28) (.node 7044 (.leaf 29) (.node 6 (.node 21120 (.leaf 26) (.node 1 (.node 1761 (.leaf 9) (.node 3522 (.node 2 (.leaf 18) (.node 3102882 (.node 1762 (.leaf 69) (.node 3524 (.node 5286 (.node 12 (.leaf 2) (.node 9298080 (.node 6205764 (.leaf 72) (.node 1760 (.node 1764 (.leaf 8) (.node 6198720 (.leaf 68) (.leaf 13))) (.leaf 12))) (.leaf 21))) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 23))) (.node 2640 (.node 1761 (.node 3520 (.leaf 27) (.node 2 (.node 3102882 (.leaf 14) (.node 3522 (.leaf 18) (.node 1762 (.node 3524 (.leaf 15) (.node 5286 (.leaf 16) (.leaf 24))) (.leaf 69)))) (.leaf 0))) (.leaf 9)) (.leaf 1)))) (.leaf 32)))) (.node 21120 (.node 7044 (.node 6 (.leaf 31) (.node 10566 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 84480 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 168960 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 337920 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 675840 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 1351680 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 2703360 (.node 768 (.leaf 64) (.node 1024 (.leaf 65) (.node 5406720 (.node 1536 (.leaf 67) (.node 2048 (.leaf 70) (.node 1 (.node 587 (.leaf 5) (.node 1174 (.leaf 7) (.node 1761 (.leaf 9) (.node 9298080 (.node 1033707 (.node 2067414 (.node 2 (.node 3520 (.leaf 0) (.node 9 (.leaf 11) (.node 2348 (.leaf 17) (.node 3522 (.leaf 18) (.node 54 (.node 15849 (.leaf 4) (.leaf 35)) (.leaf 22)))))) (.node 3102882 (.node 3522 (.node 1762 (.leaf 69) (.node 3524 (.node 5286 (.node 6205764 (.leaf 72) (.node 1760 (.node 1764 (.leaf 8) (.node 6198720 (.leaf 68) (.leaf 13))) (.leaf 12))) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 66)) (.leaf 62)) (.leaf 21))))) (.leaf 6)))) (.leaf 63)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32))) (.leaf 29)) (.leaf 19))) (.node 6 (.node 21120 (.leaf 31) (.node 4 (.node 10566 (.leaf 28) (.node 7044 (.leaf 29) (.node 12 (.node 16 (.node 84480 (.leaf 36) (.node 24 (.node 32 (.node 168960 (.leaf 40) (.node 48 (.node 64 (.node 337920 (.leaf 45) (.node 96 (.node 128 (.node 675840 (.leaf 50) (.node 192 (.node 256 (.node 1351680 (.leaf 54) (.node 384 (.node 512 (.node 2703360 (.leaf 58) (.node 768 (.node 1024 (.node 5406720 (.leaf 63) (.node 1536 (.node 2048 (.node 1 (.leaf 6) (.node 2640 (.node 1761 (.node 3520 (.leaf 27) (.node 2 (.node 3102882 (.leaf 14) (.node 3522 (.leaf 18) (.node 1762 (.node 3524 (.leaf 15) (.node 5286 (.leaf 16) (.leaf 24))) (.leaf 69)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 70)) (.leaf 67))) (.leaf 65)) (.leaf 64))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 33)))) (.leaf 19))) (.leaf 30)))) (.node 2 (.node 3522 (.leaf 18) (.node 6 (.node 10566 (.leaf 32) (.node 1761 (.node 1 (.leaf 9) (.node 2640 (.node 3102882 (.leaf 14) (.node 1762 (.node 3524 (.leaf 15) (.node 5286 (.leaf 16) (.leaf 24))) (.leaf 69))) (.leaf 1))) (.leaf 23))) (.leaf 20))) (.leaf 10)))) (.leaf 25)))

theorem upper : Forces 1761 9303363 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1761) = 9303363 -/
theorem f2 (N : ℕ) : Forces 1761 N ↔ 9303363 ≤ N := by
  have := iff_of_upper 1761 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1761
