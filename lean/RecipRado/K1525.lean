import RecipRado.Lower

/-! Certificate for k = 1525: every 2-colouring of [1, 6976875] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1525

def cls : List Iden := [
  ⟨1, 3048, [(1, 2), (1524, 3048)]⟩,
  ⟨1, 2286, [(1, 3), (1524, 2286)]⟩,
  ⟨1, 9156, [(7, 12), (779, 3052), (739, 4578)]⟩,
  ⟨1, 2048, [(523, 1024), (1002, 2048)]⟩,
  ⟨1, 36600, [(1436, 1464), (83, 4575), (6, 6100)]⟩,
  ⟨1, 582168, [(1143, 1524), (382, 1528)]⟩,
  ⟨1, 1525, [(1525, 1525)]⟩,
  ⟨2, 9144, [(1, 3), (1524, 9144)]⟩,
  ⟨2, 1773288300, [(381, 1524), (381, 1525), (763, 4654300)]⟩,
  ⟨2, 887806200, [(381, 1525), (382, 1528), (762, 4648200)]⟩,
  ⟨2, 2327150, [(762, 1525), (763, 2327150)]⟩,
  ⟨2, 3052, [(1, 1526), (1524, 3052)]⟩,
  ⟨2, 4578, [(382, 1526), (1143, 4578)]⟩,
  ⟨2, 457500, [(550, 1875), (857, 4575), (118, 6100)]⟩,
  ⟨2, 73200, [(1356, 2928), (168, 4575), (1, 6100)]⟩,
  ⟨2, 3050, [(1525, 3050)]⟩,
  ⟨3, 18288, [(1, 4), (1524, 18288)]⟩,
  ⟨3, 9144, [(1, 6), (1524, 9144)]⟩,
  ⟨3, 6972300, [(1, 12), (381, 1525), (1143, 6972300)]⟩,
  ⟨3, 111630000, [(360, 1464), (10, 1875), (240, 2928), (915, 6976875)]⟩,
  ⟨3, 9150, [(1, 1525), (760, 3050), (764, 9150)]⟩,
  ⟨3, 9156, [(2, 3052), (1523, 4578)]⟩,
  ⟨3, 4575, [(1525, 4575)]⟩,
  ⟨4, 18288, [(1, 6), (1524, 18288)]⟩,
  ⟨4, 9144, [(1, 2286), (379, 3048), (1145, 9144)]⟩,
  ⟨4, 13944600, [(762, 4575), (762, 9144), (1, 9150)]⟩,
  ⟨4, 6100, [(1525, 6100)]⟩,
  ⟨6, 36576, [(1, 8), (1524, 36576)]⟩,
  ⟨6, 18288, [(1523, 9144), (2, 18288)]⟩,
  ⟨6, 9150, [(1525, 9150)]⟩,
  ⟨8, 36576, [(1, 12), (1524, 36576)]⟩,
  ⟨8, 18288, [(761, 9144), (764, 18288)]⟩,
  ⟨12, 73152, [(1, 16), (1524, 73152)]⟩,
  ⟨12, 36576, [(1523, 18288), (2, 36576)]⟩,
  ⟨16, 73152, [(1, 24), (1524, 73152)]⟩,
  ⟨16, 36576, [(761, 18288), (764, 36576)]⟩,
  ⟨24, 146304, [(1, 32), (1524, 146304)]⟩,
  ⟨24, 73152, [(1523, 36576), (2, 73152)]⟩,
  ⟨32, 146304, [(1, 48), (1524, 146304)]⟩,
  ⟨32, 73152, [(761, 36576), (764, 73152)]⟩,
  ⟨48, 292608, [(1, 64), (1524, 292608)]⟩,
  ⟨48, 146304, [(1523, 73152), (2, 146304)]⟩,
  ⟨64, 292608, [(1, 96), (1524, 292608)]⟩,
  ⟨64, 146304, [(761, 73152), (764, 146304)]⟩,
  ⟨96, 585216, [(1, 128), (1524, 585216)]⟩,
  ⟨96, 292608, [(1523, 146304), (2, 292608)]⟩,
  ⟨128, 585216, [(1, 192), (1524, 585216)]⟩,
  ⟨128, 292608, [(761, 146304), (764, 292608)]⟩,
  ⟨192, 1170432, [(1, 256), (1524, 1170432)]⟩,
  ⟨192, 585216, [(1523, 292608), (2, 585216)]⟩,
  ⟨256, 1170432, [(1, 384), (1524, 1170432)]⟩,
  ⟨256, 585216, [(761, 292608), (764, 585216)]⟩,
  ⟨384, 2340864, [(1, 512), (1524, 2340864)]⟩,
  ⟨384, 1170432, [(1523, 585216), (2, 1170432)]⟩,
  ⟨512, 2340864, [(1, 768), (1524, 2340864)]⟩,
  ⟨512, 1170432, [(761, 585216), (764, 1170432)]⟩,
  ⟨768, 4681728, [(1, 1024), (1524, 4681728)]⟩,
  ⟨768, 2340864, [(1523, 1170432), (2, 2340864)]⟩,
  ⟨1024, 2340864, [(761, 1170432), (764, 2340864)]⟩,
  ⟨1464, 2232600, [(1525, 2232600)]⟩,
  ⟨1524, 13944600, [(4, 9144), (8, 4648200), (1513, 6972300)]⟩,
  ⟨1526, 2327150, [(1525, 2327150)]⟩,
  ⟨1536, 4681728, [(1523, 2340864), (2, 4681728)]⟩,
  ⟨1875, 2859375, [(1525, 2859375)]⟩,
  ⟨2048, 4681728, [(761, 2340864), (764, 4681728)]⟩,
  ⟨2928, 4465200, [(1525, 4465200)]⟩,
  ⟨3050, 4654300, [(1, 2327150), (1524, 4654300)]⟩,
  ⟨4575, 6976875, [(1525, 6976875)]⟩
]

def tree : Tree := (.node 3 (.node 4575 (.leaf 22) (.node 6976875 (.node 9144 (.node 2 (.leaf 7) (.node 3050 (.node 6 (.leaf 17) (.node 9150 (.node 1525 (.leaf 20) (.node 1 (.node 2286 (.leaf 1) (.node 2327150 (.node 1526 (.leaf 61) (.node 3052 (.node 4578 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 36576 (.node 6 (.leaf 27) (.node 18288 (.node 4 (.leaf 16) (.node 9150 (.node 6100 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 73152 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 146304 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 292608 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 585216 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1170432 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 2340864 (.node 768 (.leaf 57) (.node 1024 (.leaf 58) (.node 4681728 (.node 1536 (.leaf 62) (.node 2048 (.leaf 64) (.node 1 (.node 2286 (.leaf 1) (.node 1525 (.leaf 6) (.node 3048 (.node 2 (.leaf 0) (.node 2327150 (.node 3050 (.node 1526 (.leaf 61) (.node 3052 (.node 4578 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 3)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 18288 (.leaf 16) (.node 6100 (.leaf 26) (.node 6 (.node 9150 (.leaf 29) (.node 12 (.node 16 (.node 73152 (.leaf 32) (.node 24 (.node 32 (.node 146304 (.leaf 36) (.node 48 (.node 64 (.node 292608 (.leaf 40) (.node 96 (.node 128 (.node 585216 (.leaf 44) (.node 192 (.node 256 (.node 1170432 (.leaf 48) (.node 384 (.node 512 (.node 2340864 (.leaf 52) (.node 768 (.node 1024 (.node 4681728 (.leaf 56) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1464 (.node 1525 (.node 6972300 (.leaf 18) (.node 2232600 (.leaf 59) (.node 2 (.node 2327150 (.leaf 10) (.node 3050 (.leaf 15) (.node 1526 (.node 3052 (.leaf 11) (.node 4578 (.leaf 12) (.node 4654300 (.node 1524 (.leaf 8) (.node 1528 (.node 4648200 (.leaf 9) (.leaf 60)) (.leaf 5))) (.leaf 66)))) (.leaf 61)))) (.node 3048 (.node 1875 (.node 2928 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 4))) (.leaf 64)) (.leaf 62))) (.leaf 58)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 9150 (.node 6100 (.node 6 (.leaf 29) (.node 18288 (.node 1 (.node 2286 (.leaf 1) (.node 1525 (.leaf 6) (.node 3048 (.node 2 (.leaf 0) (.node 2327150 (.node 3050 (.node 1526 (.leaf 61) (.node 3052 (.node 4578 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 1525 (.node 3050 (.leaf 20) (.node 2 (.node 2327150 (.leaf 10) (.node 1526 (.node 3052 (.leaf 11) (.node 4578 (.leaf 12) (.node 12 (.node 6972300 (.leaf 18) (.node 4654300 (.node 1524 (.leaf 8) (.node 1528 (.node 4648200 (.leaf 9) (.leaf 60)) (.leaf 5))) (.leaf 66))) (.leaf 2)))) (.leaf 61))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 18288 (.node 4 (.leaf 16) (.node 9150 (.node 6100 (.node 6 (.leaf 29) (.node 36576 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 73152 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 146304 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 292608 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 585216 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1170432 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 2340864 (.node 768 (.leaf 57) (.node 1024 (.leaf 58) (.node 4681728 (.node 1536 (.leaf 62) (.node 2048 (.leaf 64) (.node 1 (.node 2286 (.leaf 1) (.node 1525 (.leaf 6) (.node 3048 (.node 2 (.leaf 0) (.node 2327150 (.node 3050 (.node 1526 (.leaf 61) (.node 3052 (.node 4578 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 3)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 67))) (.node 4575 (.node 6976875 (.leaf 67) (.node 9144 (.node 8 (.node 18288 (.leaf 31) (.node 4 (.node 9150 (.leaf 25) (.node 6100 (.leaf 26) (.node 6 (.node 36576 (.leaf 27) (.node 12 (.node 16 (.node 73152 (.leaf 32) (.node 24 (.node 32 (.node 146304 (.leaf 36) (.node 48 (.node 64 (.node 292608 (.leaf 40) (.node 96 (.node 128 (.node 585216 (.leaf 44) (.node 192 (.node 256 (.node 1170432 (.leaf 48) (.node 384 (.node 512 (.node 2340864 (.leaf 52) (.node 768 (.node 1024 (.node 4681728 (.leaf 56) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2286 (.node 1525 (.node 3048 (.leaf 24) (.node 2 (.node 2327150 (.leaf 10) (.node 3050 (.leaf 15) (.node 1526 (.node 3052 (.leaf 11) (.node 4578 (.leaf 12) (.leaf 21))) (.leaf 61)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 64)) (.leaf 62))) (.leaf 58)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 36576 (.node 4 (.node 9150 (.leaf 25) (.node 6100 (.leaf 26) (.node 6 (.node 18288 (.leaf 23) (.node 1 (.node 1525 (.leaf 6) (.node 3050 (.node 2 (.leaf 15) (.node 2327150 (.node 1526 (.leaf 61) (.node 3052 (.node 4578 (.node 12 (.leaf 2) (.node 6972300 (.node 4654300 (.leaf 66) (.node 1524 (.node 1528 (.leaf 5) (.node 4648200 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 2286 (.node 1525 (.node 3048 (.leaf 24) (.node 2 (.node 2327150 (.leaf 10) (.node 3050 (.leaf 15) (.node 1526 (.node 3052 (.leaf 11) (.node 4578 (.leaf 12) (.leaf 21))) (.leaf 61)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 18288 (.node 6100 (.node 6 (.leaf 28) (.node 9150 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 73152 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 146304 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 292608 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 585216 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1170432 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 2340864 (.node 768 (.leaf 57) (.node 1024 (.leaf 58) (.node 4681728 (.node 1536 (.leaf 62) (.node 2048 (.leaf 64) (.node 1 (.node 1464 (.leaf 4) (.node 1525 (.leaf 6) (.node 6972300 (.node 2232600 (.node 2 (.node 3048 (.leaf 0) (.node 1875 (.leaf 13) (.node 2928 (.leaf 14) (.leaf 19)))) (.node 2327150 (.node 3050 (.node 1526 (.leaf 61) (.node 3052 (.node 4578 (.node 4654300 (.leaf 66) (.node 1524 (.node 1528 (.leaf 5) (.node 4648200 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 59)) (.leaf 18)))) (.leaf 3)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 18288 (.leaf 28) (.node 4 (.node 9150 (.leaf 25) (.node 6100 (.leaf 26) (.node 12 (.node 16 (.node 73152 (.leaf 32) (.node 24 (.node 32 (.node 146304 (.leaf 36) (.node 48 (.node 64 (.node 292608 (.leaf 40) (.node 96 (.node 128 (.node 585216 (.leaf 44) (.node 192 (.node 256 (.node 1170432 (.leaf 48) (.node 384 (.node 512 (.node 2340864 (.leaf 52) (.node 768 (.node 1024 (.node 4681728 (.leaf 56) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2286 (.node 1525 (.node 3048 (.leaf 24) (.node 2 (.node 2327150 (.leaf 10) (.node 3050 (.leaf 15) (.node 1526 (.node 3052 (.leaf 11) (.node 4578 (.leaf 12) (.leaf 21))) (.leaf 61)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 64)) (.leaf 62))) (.leaf 58)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 3050 (.leaf 15) (.node 6 (.node 9150 (.leaf 29) (.node 1525 (.node 1 (.leaf 6) (.node 2286 (.node 2327150 (.leaf 10) (.node 1526 (.node 3052 (.leaf 11) (.node 4578 (.leaf 12) (.leaf 21))) (.leaf 61))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 1525 6976875 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1525) = 6976875 -/
theorem f2 (N : ℕ) : Forces 1525 N ↔ 6976875 ≤ N := by
  have := iff_of_upper 1525 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1525
