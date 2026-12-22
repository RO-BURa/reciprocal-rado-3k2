import RecipRado.Lower

/-! Certificate for k = 2385: every 2-colouring of [1, 17064675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K2385

def cls : List Iden := [
  ⟨1, 4768, [(1, 2), (2384, 4768)]⟩,
  ⟨1, 3576, [(1, 3), (2384, 3576)]⟩,
  ⟨1, 14316, [(7, 12), (1209, 4772), (1169, 7158)]⟩,
  ⟨1, 572400, [(980, 1200), (1032, 7155), (373, 9540)]⟩,
  ⟨1, 4096, [(1711, 2048), (674, 4096)]⟩,
  ⟨1, 1423248, [(1788, 2384), (597, 2388)]⟩,
  ⟨1, 2385, [(2385, 2385)]⟩,
  ⟨2, 14304, [(1, 3), (2384, 14304)]⟩,
  ⟨2, 6783207120, [(596, 2384), (596, 2385), (1193, 11381220)]⟩,
  ⟨2, 2262964320, [(596, 2385), (597, 2388), (1192, 11371680)]⟩,
  ⟨2, 5690610, [(1192, 2385), (1193, 5690610)]⟩,
  ⟨2, 4772, [(1, 2386), (2384, 4772)]⟩,
  ⟨2, 7158, [(597, 2386), (1788, 7158)]⟩,
  ⟨2, 1144800, [(640, 2400), (1443, 7155), (302, 9540)]⟩,
  ⟨2, 14310, [(795, 2862), (1590, 7155)]⟩,
  ⟨2, 4770, [(2385, 4770)]⟩,
  ⟨3, 28608, [(1, 4), (2384, 28608)]⟩,
  ⟨3, 14304, [(1, 6), (2384, 14304)]⟩,
  ⟨3, 17057520, [(1, 12), (596, 2385), (1788, 17057520)]⟩,
  ⟨3, 546069600, [(335, 1200), (66, 2400), (76, 2862), (1908, 17064675)]⟩,
  ⟨3, 14310, [(1, 2385), (1190, 4770), (1194, 14310)]⟩,
  ⟨3, 14316, [(2, 4772), (2383, 7158)]⟩,
  ⟨3, 7155, [(2385, 7155)]⟩,
  ⟨4, 28608, [(1, 6), (2384, 28608)]⟩,
  ⟨4, 14304, [(1, 3576), (594, 4768), (1790, 14304)]⟩,
  ⟨4, 34115040, [(1192, 7155), (1192, 14304), (1, 14310)]⟩,
  ⟨4, 9540, [(2385, 9540)]⟩,
  ⟨6, 57216, [(1, 8), (2384, 57216)]⟩,
  ⟨6, 28608, [(2383, 14304), (2, 28608)]⟩,
  ⟨6, 14310, [(2385, 14310)]⟩,
  ⟨8, 57216, [(1, 12), (2384, 57216)]⟩,
  ⟨8, 28608, [(1191, 14304), (1194, 28608)]⟩,
  ⟨12, 114432, [(1, 16), (2384, 114432)]⟩,
  ⟨12, 57216, [(2383, 28608), (2, 57216)]⟩,
  ⟨16, 114432, [(1, 24), (2384, 114432)]⟩,
  ⟨16, 57216, [(1191, 28608), (1194, 57216)]⟩,
  ⟨24, 228864, [(1, 32), (2384, 228864)]⟩,
  ⟨24, 114432, [(2383, 57216), (2, 114432)]⟩,
  ⟨32, 228864, [(1, 48), (2384, 228864)]⟩,
  ⟨32, 114432, [(1191, 57216), (1194, 114432)]⟩,
  ⟨48, 457728, [(1, 64), (2384, 457728)]⟩,
  ⟨48, 228864, [(2383, 114432), (2, 228864)]⟩,
  ⟨64, 457728, [(1, 96), (2384, 457728)]⟩,
  ⟨64, 228864, [(1191, 114432), (1194, 228864)]⟩,
  ⟨96, 915456, [(1, 128), (2384, 915456)]⟩,
  ⟨96, 457728, [(2383, 228864), (2, 457728)]⟩,
  ⟨128, 915456, [(1, 192), (2384, 915456)]⟩,
  ⟨128, 457728, [(1191, 228864), (1194, 457728)]⟩,
  ⟨192, 1830912, [(1, 256), (2384, 1830912)]⟩,
  ⟨192, 915456, [(2383, 457728), (2, 915456)]⟩,
  ⟨256, 1830912, [(1, 384), (2384, 1830912)]⟩,
  ⟨256, 915456, [(1191, 457728), (1194, 915456)]⟩,
  ⟨384, 3661824, [(1, 512), (2384, 3661824)]⟩,
  ⟨384, 1830912, [(2383, 915456), (2, 1830912)]⟩,
  ⟨512, 3661824, [(1, 768), (2384, 3661824)]⟩,
  ⟨512, 1830912, [(1191, 915456), (1194, 1830912)]⟩,
  ⟨768, 7323648, [(1, 1024), (2384, 7323648)]⟩,
  ⟨768, 3661824, [(2383, 1830912), (2, 3661824)]⟩,
  ⟨1024, 7323648, [(1, 1536), (2384, 7323648)]⟩,
  ⟨1024, 3661824, [(1191, 1830912), (1194, 3661824)]⟩,
  ⟨1200, 2862000, [(2385, 2862000)]⟩,
  ⟨1536, 14647296, [(1, 2048), (2384, 14647296)]⟩,
  ⟨1536, 7323648, [(2383, 3661824), (2, 7323648)]⟩,
  ⟨2048, 7323648, [(1191, 3661824), (1194, 7323648)]⟩,
  ⟨2384, 34115040, [(4, 14304), (8, 11371680), (2373, 17057520)]⟩,
  ⟨2386, 5690610, [(2385, 5690610)]⟩,
  ⟨2400, 5724000, [(2385, 5724000)]⟩,
  ⟨2862, 6825870, [(2385, 6825870)]⟩,
  ⟨3072, 14647296, [(2383, 7323648), (2, 14647296)]⟩,
  ⟨4096, 14647296, [(1191, 7323648), (1194, 14647296)]⟩,
  ⟨4770, 11381220, [(1, 5690610), (2384, 11381220)]⟩,
  ⟨7155, 17064675, [(2385, 17064675)]⟩
]

def tree : Tree := (.node 3 (.node 7155 (.leaf 22) (.node 17064675 (.node 14304 (.node 2 (.leaf 7) (.node 2862 (.node 4770 (.node 6 (.leaf 17) (.node 14310 (.node 2385 (.leaf 20) (.node 1 (.node 3576 (.leaf 1) (.node 5690610 (.node 2386 (.leaf 65) (.node 4772 (.node 7158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15)) (.leaf 14))) (.node 8 (.node 57216 (.node 6 (.leaf 27) (.node 28608 (.node 4 (.leaf 16) (.node 14310 (.node 9540 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 114432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 228864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 457728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 915456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1830912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3661824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 7323648 (.node 1536 (.leaf 62) (.node 2048 (.leaf 63) (.node 14647296 (.node 3072 (.leaf 68) (.node 4096 (.leaf 69) (.node 1 (.node 3576 (.leaf 1) (.node 2385 (.leaf 6) (.node 4768 (.node 2 (.leaf 0) (.node 5690610 (.node 2862 (.node 4770 (.node 2386 (.leaf 65) (.node 4772 (.node 7158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 14)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 61)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 28608 (.leaf 16) (.node 9540 (.leaf 26) (.node 6 (.node 14310 (.leaf 29) (.node 12 (.node 16 (.node 114432 (.leaf 32) (.node 24 (.node 32 (.node 228864 (.leaf 36) (.node 48 (.node 64 (.node 457728 (.leaf 40) (.node 96 (.node 128 (.node 915456 (.leaf 44) (.node 192 (.node 256 (.node 1830912 (.leaf 48) (.node 384 (.node 512 (.node 3661824 (.leaf 52) (.node 768 (.node 1024 (.node 7323648 (.leaf 56) (.node 1536 (.node 2048 (.node 14647296 (.leaf 61) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 1200 (.node 2385 (.node 17057520 (.leaf 18) (.node 2862000 (.leaf 60) (.node 2 (.node 5690610 (.leaf 10) (.node 4770 (.leaf 15) (.node 2386 (.node 4772 (.leaf 11) (.node 7158 (.leaf 12) (.node 11381220 (.node 2384 (.leaf 8) (.node 2388 (.node 11371680 (.leaf 9) (.leaf 64)) (.leaf 5))) (.leaf 70)))) (.leaf 65)))) (.node 4768 (.node 2400 (.node 2862 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 69)) (.leaf 68))) (.leaf 63)) (.leaf 62))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 14310 (.node 9540 (.node 6 (.leaf 29) (.node 28608 (.node 1 (.node 3576 (.leaf 1) (.node 2385 (.leaf 6) (.node 4768 (.node 2 (.leaf 0) (.node 5690610 (.node 2862 (.node 4770 (.node 2386 (.leaf 65) (.node 4772 (.node 7158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 14)) (.leaf 10))) (.leaf 24)))) (.node 2385 (.node 4770 (.leaf 20) (.node 2 (.node 5690610 (.leaf 10) (.node 2386 (.node 4772 (.leaf 11) (.node 7158 (.leaf 12) (.node 12 (.node 17057520 (.leaf 18) (.node 11381220 (.node 2384 (.leaf 8) (.node 2388 (.node 11371680 (.leaf 9) (.leaf 64)) (.leaf 5))) (.leaf 70))) (.leaf 2)))) (.leaf 65))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 28608 (.node 4 (.leaf 16) (.node 14310 (.node 9540 (.node 6 (.leaf 29) (.node 57216 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 114432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 228864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 457728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 915456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1830912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3661824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 7323648 (.node 1536 (.leaf 62) (.node 2048 (.leaf 63) (.node 14647296 (.node 3072 (.leaf 68) (.node 4096 (.leaf 69) (.node 1 (.node 3576 (.leaf 1) (.node 2385 (.leaf 6) (.node 4768 (.node 2 (.leaf 0) (.node 5690610 (.node 2862 (.node 4770 (.node 2386 (.leaf 65) (.node 4772 (.node 7158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 14)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 61)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 71))) (.node 7155 (.node 17064675 (.leaf 71) (.node 14304 (.node 8 (.node 28608 (.leaf 31) (.node 4 (.node 14310 (.leaf 25) (.node 9540 (.leaf 26) (.node 6 (.node 57216 (.leaf 27) (.node 12 (.node 16 (.node 114432 (.leaf 32) (.node 24 (.node 32 (.node 228864 (.leaf 36) (.node 48 (.node 64 (.node 457728 (.leaf 40) (.node 96 (.node 128 (.node 915456 (.leaf 44) (.node 192 (.node 256 (.node 1830912 (.leaf 48) (.node 384 (.node 512 (.node 3661824 (.leaf 52) (.node 768 (.node 1024 (.node 7323648 (.leaf 56) (.node 1536 (.node 2048 (.node 14647296 (.leaf 61) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 3576 (.node 2385 (.node 4768 (.leaf 24) (.node 2 (.node 5690610 (.leaf 10) (.node 2862 (.leaf 14) (.node 4770 (.leaf 15) (.node 2386 (.node 4772 (.leaf 11) (.node 7158 (.leaf 12) (.leaf 21))) (.leaf 65))))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 69)) (.leaf 68))) (.leaf 63)) (.leaf 62))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 57216 (.node 4 (.node 14310 (.leaf 25) (.node 9540 (.leaf 26) (.node 6 (.node 28608 (.leaf 23) (.node 1 (.node 2385 (.leaf 6) (.node 4770 (.node 2 (.leaf 15) (.node 5690610 (.node 2386 (.leaf 65) (.node 4772 (.node 7158 (.node 12 (.leaf 2) (.node 17057520 (.node 11381220 (.leaf 70) (.node 2384 (.node 2388 (.leaf 5) (.node 11371680 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 3576 (.node 2385 (.node 4768 (.leaf 24) (.node 2 (.node 5690610 (.leaf 10) (.node 2862 (.leaf 14) (.node 4770 (.leaf 15) (.node 2386 (.node 4772 (.leaf 11) (.node 7158 (.leaf 12) (.leaf 21))) (.leaf 65))))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 28608 (.node 9540 (.node 6 (.leaf 28) (.node 14310 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 114432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 228864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 457728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 915456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1830912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3661824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 7323648 (.node 1536 (.leaf 62) (.node 2048 (.leaf 63) (.node 14647296 (.node 3072 (.leaf 68) (.node 4096 (.leaf 69) (.node 1 (.node 1200 (.leaf 3) (.node 2385 (.leaf 6) (.node 17057520 (.node 2862000 (.node 2 (.node 4768 (.leaf 0) (.node 2400 (.leaf 13) (.node 2862 (.leaf 14) (.leaf 19)))) (.node 5690610 (.node 4770 (.node 2386 (.leaf 65) (.node 4772 (.node 7158 (.node 11381220 (.leaf 70) (.node 2384 (.node 2388 (.leaf 5) (.node 11371680 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 60)) (.leaf 18)))) (.leaf 4)))) (.leaf 61)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 28608 (.leaf 28) (.node 4 (.node 14310 (.leaf 25) (.node 9540 (.leaf 26) (.node 12 (.node 16 (.node 114432 (.leaf 32) (.node 24 (.node 32 (.node 228864 (.leaf 36) (.node 48 (.node 64 (.node 457728 (.leaf 40) (.node 96 (.node 128 (.node 915456 (.leaf 44) (.node 192 (.node 256 (.node 1830912 (.leaf 48) (.node 384 (.node 512 (.node 3661824 (.leaf 52) (.node 768 (.node 1024 (.node 7323648 (.leaf 56) (.node 1536 (.node 2048 (.node 14647296 (.leaf 61) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 3576 (.node 2385 (.node 4768 (.leaf 24) (.node 2 (.node 5690610 (.leaf 10) (.node 2862 (.leaf 14) (.node 4770 (.leaf 15) (.node 2386 (.node 4772 (.leaf 11) (.node 7158 (.leaf 12) (.leaf 21))) (.leaf 65))))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 69)) (.leaf 68))) (.leaf 63)) (.leaf 62))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 2862 (.leaf 14) (.node 4770 (.leaf 15) (.node 6 (.node 14310 (.leaf 29) (.node 2385 (.node 1 (.leaf 6) (.node 3576 (.node 5690610 (.leaf 10) (.node 2386 (.node 4772 (.leaf 11) (.node 7158 (.leaf 12) (.leaf 21))) (.leaf 65))) (.leaf 1))) (.leaf 20))) (.leaf 17)))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 2385 17064675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(2385) = 17064675 -/
theorem f2 (N : ℕ) : Forces 2385 N ↔ 17064675 ≤ N := by
  have := iff_of_upper 2385 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K2385
