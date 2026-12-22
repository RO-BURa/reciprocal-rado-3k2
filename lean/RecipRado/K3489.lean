import RecipRado.Lower

/-! Certificate for k = 3489: every 2-colouring of [1, 36519363] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3489

def cls : List Iden := [
  ⟨1, 6976, [(1, 2), (3488, 6976)]⟩,
  ⟨1, 5232, [(1, 3), (3488, 5232)]⟩,
  ⟨1, 20940, [(7, 12), (1761, 6980), (1721, 10470)]⟩,
  ⟨1, 31401, [(20, 27), (2336, 10467), (1133, 31401)]⟩,
  ⟨1, 62802, [(40, 54), (2346, 10467), (1103, 31401)]⟩,
  ⟨1, 41868, [(873, 1163), (2592, 10467), (24, 13956)]⟩,
  ⟨1, 4096, [(607, 2048), (2882, 4096)]⟩,
  ⟨1, 41868, [(1994, 2326), (1491, 10467), (4, 13956)]⟩,
  ⟨1, 3045024, [(2616, 3488), (873, 3492)]⟩,
  ⟨1, 3489, [(3489, 3489)]⟩,
  ⟨2, 20928, [(1, 3), (3488, 20928)]⟩,
  ⟨2, 41868, [(2, 9), (1169, 10467), (2318, 13956)]⟩,
  ⟨2, 21236007840, [(872, 3488), (872, 3489), (1745, 24353220)]⟩,
  ⟨2, 7082725824, [(872, 3489), (873, 3492), (1744, 24339264)]⟩,
  ⟨2, 12176610, [(1744, 3489), (1745, 12176610)]⟩,
  ⟨2, 6980, [(1, 3490), (3488, 6980)]⟩,
  ⟨2, 10470, [(873, 3490), (2616, 10470)]⟩,
  ⟨2, 41868, [(1396, 4652), (2091, 10467), (2, 13956)]⟩,
  ⟨2, 6978, [(3489, 6978)]⟩,
  ⟨3, 41856, [(1, 4), (3488, 41856)]⟩,
  ⟨3, 20928, [(1, 6), (3488, 20928)]⟩,
  ⟨3, 36508896, [(1, 12), (872, 3489), (2616, 36508896)]⟩,
  ⟨3, 73038726, [(7, 54), (265, 3489), (891, 6978), (2326, 36519363)]⟩,
  ⟨3, 20934, [(1, 3489), (1742, 6978), (1746, 20934)]⟩,
  ⟨3, 20940, [(2, 6980), (3487, 10470)]⟩,
  ⟨3, 10467, [(3489, 10467)]⟩,
  ⟨4, 41856, [(1, 6), (3488, 41856)]⟩,
  ⟨4, 20928, [(1, 5232), (870, 6976), (2618, 20928)]⟩,
  ⟨4, 73017792, [(1744, 10467), (1744, 20928), (1, 20934)]⟩,
  ⟨4, 13956, [(3489, 13956)]⟩,
  ⟨6, 83712, [(1, 8), (3488, 83712)]⟩,
  ⟨6, 41856, [(3487, 20928), (2, 41856)]⟩,
  ⟨6, 20934, [(3489, 20934)]⟩,
  ⟨8, 83712, [(1, 12), (3488, 83712)]⟩,
  ⟨8, 41856, [(1743, 20928), (1746, 41856)]⟩,
  ⟨9, 31401, [(3489, 31401)]⟩,
  ⟨12, 167424, [(1, 16), (3488, 167424)]⟩,
  ⟨12, 83712, [(3487, 41856), (2, 83712)]⟩,
  ⟨16, 167424, [(1, 24), (3488, 167424)]⟩,
  ⟨16, 83712, [(1743, 41856), (1746, 83712)]⟩,
  ⟨24, 334848, [(1, 32), (3488, 334848)]⟩,
  ⟨24, 167424, [(3487, 83712), (2, 167424)]⟩,
  ⟨27, 94203, [(3489, 94203)]⟩,
  ⟨32, 334848, [(1, 48), (3488, 334848)]⟩,
  ⟨32, 167424, [(1743, 83712), (1746, 167424)]⟩,
  ⟨48, 669696, [(1, 64), (3488, 669696)]⟩,
  ⟨48, 334848, [(3487, 167424), (2, 334848)]⟩,
  ⟨54, 188406, [(3489, 188406)]⟩,
  ⟨64, 669696, [(1, 96), (3488, 669696)]⟩,
  ⟨64, 334848, [(1743, 167424), (1746, 334848)]⟩,
  ⟨96, 1339392, [(1, 128), (3488, 1339392)]⟩,
  ⟨96, 669696, [(3487, 334848), (2, 669696)]⟩,
  ⟨128, 1339392, [(1, 192), (3488, 1339392)]⟩,
  ⟨128, 669696, [(1743, 334848), (1746, 669696)]⟩,
  ⟨192, 2678784, [(1, 256), (3488, 2678784)]⟩,
  ⟨192, 1339392, [(3487, 669696), (2, 1339392)]⟩,
  ⟨256, 2678784, [(1, 384), (3488, 2678784)]⟩,
  ⟨256, 1339392, [(1743, 669696), (1746, 1339392)]⟩,
  ⟨384, 5357568, [(1, 512), (3488, 5357568)]⟩,
  ⟨384, 2678784, [(3487, 1339392), (2, 2678784)]⟩,
  ⟨512, 5357568, [(1, 768), (3488, 5357568)]⟩,
  ⟨512, 2678784, [(1743, 1339392), (1746, 2678784)]⟩,
  ⟨768, 10715136, [(1, 1024), (3488, 10715136)]⟩,
  ⟨768, 5357568, [(3487, 2678784), (2, 5357568)]⟩,
  ⟨1024, 10715136, [(1, 1536), (3488, 10715136)]⟩,
  ⟨1024, 5357568, [(1743, 2678784), (1746, 5357568)]⟩,
  ⟨1163, 4057707, [(3489, 4057707)]⟩,
  ⟨1536, 21430272, [(1, 2048), (3488, 21430272)]⟩,
  ⟨1536, 10715136, [(3487, 5357568), (2, 10715136)]⟩,
  ⟨2048, 10715136, [(1743, 5357568), (1746, 10715136)]⟩,
  ⟨2326, 8115414, [(3489, 8115414)]⟩,
  ⟨3072, 21430272, [(3487, 10715136), (2, 21430272)]⟩,
  ⟨3488, 73017792, [(4, 20928), (8, 24339264), (3477, 36508896)]⟩,
  ⟨3490, 12176610, [(3489, 12176610)]⟩,
  ⟨4096, 21430272, [(1743, 10715136), (1746, 21430272)]⟩,
  ⟨4652, 16230828, [(3489, 16230828)]⟩,
  ⟨6978, 24353220, [(1, 12176610), (3488, 24353220)]⟩,
  ⟨10467, 36519363, [(3489, 36519363)]⟩
]

def tree : Tree := (.node 3 (.node 10467 (.leaf 25) (.node 36519363 (.node 20928 (.node 2 (.leaf 10) (.node 6978 (.node 6 (.leaf 20) (.node 20934 (.node 3489 (.leaf 23) (.node 1 (.node 5232 (.leaf 1) (.node 12176610 (.node 3490 (.leaf 73) (.node 6980 (.node 10470 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 9))) (.leaf 32))) (.leaf 18))) (.node 8 (.node 83712 (.node 6 (.leaf 30) (.node 41856 (.node 4 (.leaf 19) (.node 20934 (.node 13956 (.node 12 (.leaf 33) (.node 16 (.leaf 39) (.node 167424 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 334848 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 669696 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 1339392 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 2678784 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 5357568 (.node 768 (.leaf 63) (.node 1024 (.leaf 65) (.node 10715136 (.node 1536 (.leaf 68) (.node 2048 (.leaf 69) (.node 21430272 (.node 3072 (.leaf 71) (.node 4096 (.leaf 74) (.node 1 (.node 5232 (.leaf 1) (.node 3489 (.leaf 9) (.node 6976 (.node 2 (.leaf 0) (.node 12176610 (.node 6978 (.node 3490 (.leaf 73) (.node 6980 (.node 10470 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 67)))) (.leaf 62)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 29)) (.leaf 28))) (.leaf 31))) (.node 4 (.node 41856 (.leaf 19) (.node 13956 (.leaf 29) (.node 6 (.node 20934 (.leaf 32) (.node 12 (.node 16 (.node 167424 (.leaf 36) (.node 24 (.node 32 (.node 334848 (.leaf 40) (.node 48 (.node 64 (.node 669696 (.leaf 45) (.node 96 (.node 128 (.node 1339392 (.leaf 50) (.node 192 (.node 256 (.node 2678784 (.leaf 54) (.node 384 (.node 512 (.node 5357568 (.leaf 58) (.node 768 (.node 1024 (.node 10715136 (.leaf 62) (.node 1536 (.node 2048 (.node 21430272 (.leaf 67) (.node 3072 (.node 4096 (.node 1 (.leaf 6) (.node 1163 (.node 2326 (.node 3489 (.node 36508896 (.leaf 21) (.node 4057707 (.leaf 66) (.node 8115414 (.leaf 70) (.node 2 (.node 12176610 (.leaf 14) (.node 6978 (.leaf 18) (.node 3490 (.node 6980 (.leaf 15) (.node 10470 (.leaf 16) (.node 24353220 (.node 3488 (.leaf 12) (.node 3492 (.node 24339264 (.leaf 13) (.leaf 72)) (.leaf 8))) (.leaf 76)))) (.leaf 73)))) (.node 6976 (.node 9 (.node 4652 (.node 6978 (.node 54 (.leaf 22) (.node 31401 (.leaf 35) (.leaf 4))) (.leaf 18)) (.leaf 17)) (.leaf 11)) (.leaf 0)))))) (.leaf 9)) (.leaf 7)) (.leaf 5))) (.leaf 74)) (.leaf 71))) (.leaf 69)) (.leaf 68))) (.leaf 65)) (.leaf 63))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 31)))) (.node 20934 (.node 13956 (.node 6 (.leaf 32) (.node 41856 (.node 1 (.node 5232 (.leaf 1) (.node 3489 (.leaf 9) (.node 6976 (.node 2 (.leaf 0) (.node 12176610 (.node 6978 (.node 3490 (.leaf 73) (.node 6980 (.node 10470 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.node 3489 (.node 6978 (.leaf 23) (.node 2 (.node 12176610 (.leaf 14) (.node 3490 (.node 6980 (.leaf 15) (.node 10470 (.leaf 16) (.node 12 (.node 36508896 (.leaf 21) (.node 24353220 (.node 3488 (.leaf 12) (.node 3492 (.node 24339264 (.leaf 13) (.leaf 72)) (.leaf 8))) (.leaf 76))) (.leaf 2)))) (.leaf 73))) (.leaf 18))) (.leaf 9))) (.leaf 26))) (.leaf 29)) (.leaf 28)))) (.node 41856 (.node 4 (.leaf 19) (.node 20934 (.node 13956 (.node 6 (.leaf 32) (.node 83712 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 167424 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 334848 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 669696 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 1339392 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 2678784 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 5357568 (.node 768 (.leaf 63) (.node 1024 (.leaf 65) (.node 10715136 (.node 1536 (.leaf 68) (.node 2048 (.leaf 69) (.node 21430272 (.node 3072 (.leaf 71) (.node 4096 (.leaf 74) (.node 1 (.node 5232 (.leaf 1) (.node 3489 (.leaf 9) (.node 6976 (.node 2 (.leaf 0) (.node 12176610 (.node 6978 (.node 3490 (.leaf 73) (.node 6980 (.node 10470 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 67)))) (.leaf 62)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 30))) (.leaf 29)) (.leaf 28))) (.leaf 34)))) (.leaf 77))) (.node 10467 (.node 36519363 (.leaf 77) (.node 20928 (.node 8 (.node 41856 (.leaf 34) (.node 4 (.node 20934 (.leaf 28) (.node 13956 (.leaf 29) (.node 6 (.node 83712 (.leaf 30) (.node 12 (.node 16 (.node 167424 (.leaf 36) (.node 24 (.node 32 (.node 334848 (.leaf 40) (.node 48 (.node 64 (.node 669696 (.leaf 45) (.node 96 (.node 128 (.node 1339392 (.leaf 50) (.node 192 (.node 256 (.node 2678784 (.leaf 54) (.node 384 (.node 512 (.node 5357568 (.leaf 58) (.node 768 (.node 1024 (.node 10715136 (.leaf 62) (.node 1536 (.node 2048 (.node 21430272 (.leaf 67) (.node 3072 (.node 4096 (.node 1 (.leaf 6) (.node 5232 (.node 3489 (.node 6976 (.leaf 27) (.node 2 (.node 12176610 (.leaf 14) (.node 6978 (.leaf 18) (.node 3490 (.node 6980 (.leaf 15) (.node 10470 (.leaf 16) (.leaf 24))) (.leaf 73)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 74)) (.leaf 71))) (.leaf 69)) (.leaf 68))) (.leaf 65)) (.leaf 63))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 32)))) (.leaf 19))) (.node 83712 (.node 4 (.node 20934 (.leaf 28) (.node 13956 (.leaf 29) (.node 6 (.node 41856 (.leaf 26) (.node 1 (.node 3489 (.leaf 9) (.node 6978 (.node 2 (.leaf 18) (.node 12176610 (.node 3490 (.leaf 73) (.node 6980 (.node 10470 (.node 12 (.leaf 2) (.node 36508896 (.node 24353220 (.leaf 76) (.node 3488 (.node 3492 (.leaf 8) (.node 24339264 (.leaf 72) (.leaf 13))) (.leaf 12))) (.leaf 21))) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 23))) (.node 5232 (.node 3489 (.node 6976 (.leaf 27) (.node 2 (.node 12176610 (.leaf 14) (.node 6978 (.leaf 18) (.node 3490 (.node 6980 (.leaf 15) (.node 10470 (.leaf 16) (.leaf 24))) (.leaf 73)))) (.leaf 0))) (.leaf 9)) (.leaf 1)))) (.leaf 32)))) (.node 41856 (.node 13956 (.node 6 (.leaf 31) (.node 20934 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 167424 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 334848 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 669696 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 1339392 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 2678784 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 5357568 (.node 768 (.leaf 63) (.node 1024 (.leaf 65) (.node 10715136 (.node 1536 (.leaf 68) (.node 2048 (.leaf 69) (.node 21430272 (.node 3072 (.leaf 71) (.node 4096 (.leaf 74) (.node 1 (.node 1163 (.leaf 5) (.node 2326 (.leaf 7) (.node 3489 (.leaf 9) (.node 36508896 (.node 4057707 (.node 8115414 (.node 2 (.node 6976 (.leaf 0) (.node 9 (.leaf 11) (.node 4652 (.leaf 17) (.node 6978 (.leaf 18) (.node 54 (.node 31401 (.leaf 4) (.leaf 35)) (.leaf 22)))))) (.node 12176610 (.node 6978 (.node 3490 (.leaf 73) (.node 6980 (.node 10470 (.node 24353220 (.leaf 76) (.node 3488 (.node 3492 (.leaf 8) (.node 24339264 (.leaf 72) (.leaf 13))) (.leaf 12))) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 70)) (.leaf 66)) (.leaf 21))))) (.leaf 6)))) (.leaf 67)))) (.leaf 62)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32))) (.leaf 29)) (.leaf 19))) (.node 6 (.node 41856 (.leaf 31) (.node 4 (.node 20934 (.leaf 28) (.node 13956 (.leaf 29) (.node 12 (.node 16 (.node 167424 (.leaf 36) (.node 24 (.node 32 (.node 334848 (.leaf 40) (.node 48 (.node 64 (.node 669696 (.leaf 45) (.node 96 (.node 128 (.node 1339392 (.leaf 50) (.node 192 (.node 256 (.node 2678784 (.leaf 54) (.node 384 (.node 512 (.node 5357568 (.leaf 58) (.node 768 (.node 1024 (.node 10715136 (.leaf 62) (.node 1536 (.node 2048 (.node 21430272 (.leaf 67) (.node 3072 (.node 4096 (.node 1 (.leaf 6) (.node 5232 (.node 3489 (.node 6976 (.leaf 27) (.node 2 (.node 12176610 (.leaf 14) (.node 6978 (.leaf 18) (.node 3490 (.node 6980 (.leaf 15) (.node 10470 (.leaf 16) (.leaf 24))) (.leaf 73)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 74)) (.leaf 71))) (.leaf 69)) (.leaf 68))) (.leaf 65)) (.leaf 63))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 33)))) (.leaf 19))) (.leaf 30)))) (.node 2 (.node 6978 (.leaf 18) (.node 6 (.node 20934 (.leaf 32) (.node 3489 (.node 1 (.leaf 9) (.node 5232 (.node 12176610 (.leaf 14) (.node 3490 (.node 6980 (.leaf 15) (.node 10470 (.leaf 16) (.leaf 24))) (.leaf 73))) (.leaf 1))) (.leaf 23))) (.leaf 20))) (.leaf 10)))) (.leaf 25)))

theorem upper : Forces 3489 36519363 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3489) = 36519363 -/
theorem f2 (N : ℕ) : Forces 3489 N ↔ 36519363 ≤ N := by
  have := iff_of_upper 3489 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3489
