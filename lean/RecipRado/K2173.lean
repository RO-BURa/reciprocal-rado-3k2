import RecipRado.Lower

/-! Certificate for k = 2173: every 2-colouring of [1, 14165787] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K2173

def cls : List Iden := [
  ⟨1, 4344, [(1, 2), (2172, 4344)]⟩,
  ⟨1, 3258, [(1, 3), (2172, 3258)]⟩,
  ⟨1, 13044, [(7, 12), (1103, 4348), (1063, 6522)]⟩,
  ⟨1, 1069116, [(1517, 1681), (576, 6519), (80, 8692)]⟩,
  ⟨1, 4096, [(1923, 2048), (250, 4096)]⟩,
  ⟨1, 1181568, [(1629, 2172), (544, 2176)]⟩,
  ⟨1, 2173, [(2173, 2173)]⟩,
  ⟨2, 13032, [(1, 3), (2172, 13032)]⟩,
  ⟨2, 5130374772, [(543, 2172), (543, 2173), (1087, 9448204)]⟩,
  ⟨2, 2567547264, [(543, 2173), (544, 2176), (1086, 9439512)]⟩,
  ⟨2, 4724102, [(1086, 2173), (1087, 4724102)]⟩,
  ⟨2, 4348, [(1, 2174), (2172, 4348)]⟩,
  ⟨2, 6522, [(544, 2174), (1629, 6522)]⟩,
  ⟨2, 104304, [(696, 2544), (1473, 6519), (4, 8692)]⟩,
  ⟨2, 1069116, [(1189, 3362), (864, 6519), (120, 8692)]⟩,
  ⟨2, 4346, [(2173, 4346)]⟩,
  ⟨3, 26064, [(1, 4), (2172, 26064)]⟩,
  ⟨3, 13032, [(1, 6), (2172, 13032)]⟩,
  ⟨3, 14159268, [(1, 12), (543, 2173), (1629, 14159268)]⟩,
  ⟨3, 226652592, [(527, 1681), (32, 2544), (24, 3362), (1590, 14165787)]⟩,
  ⟨3, 13038, [(1, 2173), (1084, 4346), (1088, 13038)]⟩,
  ⟨3, 13044, [(2, 4348), (2171, 6522)]⟩,
  ⟨3, 6519, [(2173, 6519)]⟩,
  ⟨4, 26064, [(1, 6), (2172, 26064)]⟩,
  ⟨4, 13032, [(1, 3258), (541, 4344), (1631, 13032)]⟩,
  ⟨4, 28318536, [(1086, 6519), (1086, 13032), (1, 13038)]⟩,
  ⟨4, 8692, [(2173, 8692)]⟩,
  ⟨6, 52128, [(1, 8), (2172, 52128)]⟩,
  ⟨6, 26064, [(2171, 13032), (2, 26064)]⟩,
  ⟨6, 13038, [(2173, 13038)]⟩,
  ⟨8, 52128, [(1, 12), (2172, 52128)]⟩,
  ⟨8, 26064, [(1085, 13032), (1088, 26064)]⟩,
  ⟨12, 104256, [(1, 16), (2172, 104256)]⟩,
  ⟨12, 52128, [(2171, 26064), (2, 52128)]⟩,
  ⟨16, 104256, [(1, 24), (2172, 104256)]⟩,
  ⟨16, 52128, [(1085, 26064), (1088, 52128)]⟩,
  ⟨24, 208512, [(1, 32), (2172, 208512)]⟩,
  ⟨24, 104256, [(2171, 52128), (2, 104256)]⟩,
  ⟨32, 208512, [(1, 48), (2172, 208512)]⟩,
  ⟨32, 104256, [(1085, 52128), (1088, 104256)]⟩,
  ⟨48, 417024, [(1, 64), (2172, 417024)]⟩,
  ⟨48, 208512, [(2171, 104256), (2, 208512)]⟩,
  ⟨64, 417024, [(1, 96), (2172, 417024)]⟩,
  ⟨64, 208512, [(1085, 104256), (1088, 208512)]⟩,
  ⟨96, 834048, [(1, 128), (2172, 834048)]⟩,
  ⟨96, 417024, [(2171, 208512), (2, 417024)]⟩,
  ⟨128, 834048, [(1, 192), (2172, 834048)]⟩,
  ⟨128, 417024, [(1085, 208512), (1088, 417024)]⟩,
  ⟨192, 1668096, [(1, 256), (2172, 1668096)]⟩,
  ⟨192, 834048, [(2171, 417024), (2, 834048)]⟩,
  ⟨256, 1668096, [(1, 384), (2172, 1668096)]⟩,
  ⟨256, 834048, [(1085, 417024), (1088, 834048)]⟩,
  ⟨384, 3336192, [(1, 512), (2172, 3336192)]⟩,
  ⟨384, 1668096, [(2171, 834048), (2, 1668096)]⟩,
  ⟨512, 3336192, [(1, 768), (2172, 3336192)]⟩,
  ⟨512, 1668096, [(1085, 834048), (1088, 1668096)]⟩,
  ⟨768, 6672384, [(1, 1024), (2172, 6672384)]⟩,
  ⟨768, 3336192, [(2171, 1668096), (2, 3336192)]⟩,
  ⟨1024, 6672384, [(1, 1536), (2172, 6672384)]⟩,
  ⟨1024, 3336192, [(1085, 1668096), (1088, 3336192)]⟩,
  ⟨1536, 13344768, [(1, 2048), (2172, 13344768)]⟩,
  ⟨1536, 6672384, [(2171, 3336192), (2, 6672384)]⟩,
  ⟨1681, 3652813, [(2173, 3652813)]⟩,
  ⟨2048, 6672384, [(1085, 3336192), (1088, 6672384)]⟩,
  ⟨2172, 28318536, [(4, 13032), (8, 9439512), (2161, 14159268)]⟩,
  ⟨2174, 4724102, [(2173, 4724102)]⟩,
  ⟨2544, 5528112, [(2173, 5528112)]⟩,
  ⟨3072, 13344768, [(2171, 6672384), (2, 13344768)]⟩,
  ⟨3362, 7305626, [(2173, 7305626)]⟩,
  ⟨4096, 13344768, [(1085, 6672384), (1088, 13344768)]⟩,
  ⟨4346, 9448204, [(1, 4724102), (2172, 9448204)]⟩,
  ⟨6519, 14165787, [(2173, 14165787)]⟩
]

def tree : Tree := (.node 3 (.node 6519 (.leaf 22) (.node 14165787 (.node 13032 (.node 2 (.leaf 7) (.node 4346 (.node 6 (.leaf 17) (.node 13038 (.node 2173 (.leaf 20) (.node 1 (.node 3258 (.leaf 1) (.node 4724102 (.node 2174 (.leaf 65) (.node 4348 (.node 6522 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 52128 (.node 6 (.leaf 27) (.node 26064 (.node 4 (.leaf 16) (.node 13038 (.node 8692 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 104256 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 208512 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 417024 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 834048 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1668096 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3336192 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 6672384 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 13344768 (.node 3072 (.leaf 67) (.node 4096 (.leaf 69) (.node 1 (.node 3258 (.leaf 1) (.node 2173 (.leaf 6) (.node 4344 (.node 2 (.leaf 0) (.node 4724102 (.node 4346 (.node 2174 (.leaf 65) (.node 4348 (.node 6522 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 26064 (.leaf 16) (.node 8692 (.leaf 26) (.node 6 (.node 13038 (.leaf 29) (.node 12 (.node 16 (.node 104256 (.leaf 32) (.node 24 (.node 32 (.node 208512 (.leaf 36) (.node 48 (.node 64 (.node 417024 (.leaf 40) (.node 96 (.node 128 (.node 834048 (.leaf 44) (.node 192 (.node 256 (.node 1668096 (.leaf 48) (.node 384 (.node 512 (.node 3336192 (.leaf 52) (.node 768 (.node 1024 (.node 6672384 (.leaf 56) (.node 1536 (.node 2048 (.node 13344768 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 1681 (.node 2173 (.node 14159268 (.leaf 18) (.node 3652813 (.leaf 62) (.node 2 (.node 4724102 (.leaf 10) (.node 4346 (.leaf 15) (.node 2174 (.node 4348 (.leaf 11) (.node 6522 (.leaf 12) (.node 9448204 (.node 2172 (.leaf 8) (.node 2176 (.node 9439512 (.leaf 9) (.leaf 64)) (.leaf 5))) (.leaf 70)))) (.leaf 65)))) (.node 4344 (.node 2544 (.node 3362 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 69)) (.leaf 67))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 13038 (.node 8692 (.node 6 (.leaf 29) (.node 26064 (.node 1 (.node 3258 (.leaf 1) (.node 2173 (.leaf 6) (.node 4344 (.node 2 (.leaf 0) (.node 4724102 (.node 4346 (.node 2174 (.leaf 65) (.node 4348 (.node 6522 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 2173 (.node 4346 (.leaf 20) (.node 2 (.node 4724102 (.leaf 10) (.node 2174 (.node 4348 (.leaf 11) (.node 6522 (.leaf 12) (.node 12 (.node 14159268 (.leaf 18) (.node 9448204 (.node 2172 (.leaf 8) (.node 2176 (.node 9439512 (.leaf 9) (.leaf 64)) (.leaf 5))) (.leaf 70))) (.leaf 2)))) (.leaf 65))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 26064 (.node 4 (.leaf 16) (.node 13038 (.node 8692 (.node 6 (.leaf 29) (.node 52128 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 104256 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 208512 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 417024 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 834048 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1668096 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3336192 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 6672384 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 13344768 (.node 3072 (.leaf 67) (.node 4096 (.leaf 69) (.node 1 (.node 3258 (.leaf 1) (.node 2173 (.leaf 6) (.node 4344 (.node 2 (.leaf 0) (.node 4724102 (.node 4346 (.node 2174 (.leaf 65) (.node 4348 (.node 6522 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 71))) (.node 6519 (.node 14165787 (.leaf 71) (.node 13032 (.node 8 (.node 26064 (.leaf 31) (.node 4 (.node 13038 (.leaf 25) (.node 8692 (.leaf 26) (.node 6 (.node 52128 (.leaf 27) (.node 12 (.node 16 (.node 104256 (.leaf 32) (.node 24 (.node 32 (.node 208512 (.leaf 36) (.node 48 (.node 64 (.node 417024 (.leaf 40) (.node 96 (.node 128 (.node 834048 (.leaf 44) (.node 192 (.node 256 (.node 1668096 (.leaf 48) (.node 384 (.node 512 (.node 3336192 (.leaf 52) (.node 768 (.node 1024 (.node 6672384 (.leaf 56) (.node 1536 (.node 2048 (.node 13344768 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 3258 (.node 2173 (.node 4344 (.leaf 24) (.node 2 (.node 4724102 (.leaf 10) (.node 4346 (.leaf 15) (.node 2174 (.node 4348 (.leaf 11) (.node 6522 (.leaf 12) (.leaf 21))) (.leaf 65)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 69)) (.leaf 67))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 52128 (.node 4 (.node 13038 (.leaf 25) (.node 8692 (.leaf 26) (.node 6 (.node 26064 (.leaf 23) (.node 1 (.node 2173 (.leaf 6) (.node 4346 (.node 2 (.leaf 15) (.node 4724102 (.node 2174 (.leaf 65) (.node 4348 (.node 6522 (.node 12 (.leaf 2) (.node 14159268 (.node 9448204 (.leaf 70) (.node 2172 (.node 2176 (.leaf 5) (.node 9439512 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 3258 (.node 2173 (.node 4344 (.leaf 24) (.node 2 (.node 4724102 (.leaf 10) (.node 4346 (.leaf 15) (.node 2174 (.node 4348 (.leaf 11) (.node 6522 (.leaf 12) (.leaf 21))) (.leaf 65)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 26064 (.node 8692 (.node 6 (.leaf 28) (.node 13038 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 104256 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 208512 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 417024 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 834048 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1668096 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3336192 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 6672384 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 13344768 (.node 3072 (.leaf 67) (.node 4096 (.leaf 69) (.node 1 (.node 1681 (.leaf 3) (.node 2173 (.leaf 6) (.node 14159268 (.node 3652813 (.node 2 (.node 4344 (.leaf 0) (.node 2544 (.leaf 13) (.node 3362 (.leaf 14) (.leaf 19)))) (.node 4724102 (.node 4346 (.node 2174 (.leaf 65) (.node 4348 (.node 6522 (.node 9448204 (.leaf 70) (.node 2172 (.node 2176 (.leaf 5) (.node 9439512 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 62)) (.leaf 18)))) (.leaf 4)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 26064 (.leaf 28) (.node 4 (.node 13038 (.leaf 25) (.node 8692 (.leaf 26) (.node 12 (.node 16 (.node 104256 (.leaf 32) (.node 24 (.node 32 (.node 208512 (.leaf 36) (.node 48 (.node 64 (.node 417024 (.leaf 40) (.node 96 (.node 128 (.node 834048 (.leaf 44) (.node 192 (.node 256 (.node 1668096 (.leaf 48) (.node 384 (.node 512 (.node 3336192 (.leaf 52) (.node 768 (.node 1024 (.node 6672384 (.leaf 56) (.node 1536 (.node 2048 (.node 13344768 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 3258 (.node 2173 (.node 4344 (.leaf 24) (.node 2 (.node 4724102 (.leaf 10) (.node 4346 (.leaf 15) (.node 2174 (.node 4348 (.leaf 11) (.node 6522 (.leaf 12) (.leaf 21))) (.leaf 65)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 69)) (.leaf 67))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 4346 (.leaf 15) (.node 6 (.node 13038 (.leaf 29) (.node 2173 (.node 1 (.leaf 6) (.node 3258 (.node 4724102 (.leaf 10) (.node 2174 (.node 4348 (.leaf 11) (.node 6522 (.leaf 12) (.leaf 21))) (.leaf 65))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 2173 14165787 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(2173) = 14165787 -/
theorem f2 (N : ℕ) : Forces 2173 N ↔ 14165787 ≤ N := by
  have := iff_of_upper 2173 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K2173
