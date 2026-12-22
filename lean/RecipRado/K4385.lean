import RecipRado.Lower

/-! Certificate for k = 4385: every 2-colouring of [1, 57684675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K4385

def cls : List Iden := [
  ⟨1, 8768, [(1, 2), (4384, 8768)]⟩,
  ⟨1, 6576, [(1, 3), (4384, 6576)]⟩,
  ⟨1, 26316, [(7, 12), (2209, 8772), (2169, 13158)]⟩,
  ⟨1, 2104800, [(1960, 2400), (2372, 13155), (53, 17540)]⟩,
  ⟨1, 8192, [(3807, 4096), (578, 8192)]⟩,
  ⟨1, 4809248, [(3288, 4384), (1097, 4388)]⟩,
  ⟨1, 4385, [(4385, 4385)]⟩,
  ⟨2, 26304, [(1, 3), (4384, 26304)]⟩,
  ⟨2, 42157881120, [(1096, 4384), (1096, 4385), (2193, 38465220)]⟩,
  ⟨2, 42177104960, [(1096, 4385), (1097, 4388), (2192, 38447680)]⟩,
  ⟨2, 19232610, [(2192, 4385), (2193, 19232610)]⟩,
  ⟨2, 8772, [(1, 4386), (4384, 8772)]⟩,
  ⟨2, 13158, [(1097, 4386), (3288, 13158)]⟩,
  ⟨2, 4209600, [(1280, 4800), (2963, 13155), (142, 17540)]⟩,
  ⟨2, 52620, [(1462, 5262), (2921, 13155), (2, 17540)]⟩,
  ⟨2, 8770, [(4385, 8770)]⟩,
  ⟨3, 52608, [(1, 4), (4384, 52608)]⟩,
  ⟨3, 26304, [(1, 6), (4384, 26304)]⟩,
  ⟨3, 57671520, [(1, 12), (1096, 4385), (3288, 57671520)]⟩,
  ⟨3, 3691819200, [(735, 2400), (2, 4800), (140, 5262), (3508, 57684675)]⟩,
  ⟨3, 26310, [(1, 4385), (2190, 8770), (2194, 26310)]⟩,
  ⟨3, 26316, [(2, 8772), (4383, 13158)]⟩,
  ⟨3, 13155, [(4385, 13155)]⟩,
  ⟨4, 52608, [(1, 6), (4384, 52608)]⟩,
  ⟨4, 26304, [(1, 6576), (1094, 8768), (3290, 26304)]⟩,
  ⟨4, 115343040, [(2192, 13155), (2192, 26304), (1, 26310)]⟩,
  ⟨4, 17540, [(4385, 17540)]⟩,
  ⟨6, 105216, [(1, 8), (4384, 105216)]⟩,
  ⟨6, 52608, [(4383, 26304), (2, 52608)]⟩,
  ⟨6, 26310, [(4385, 26310)]⟩,
  ⟨8, 105216, [(1, 12), (4384, 105216)]⟩,
  ⟨8, 52608, [(2191, 26304), (2194, 52608)]⟩,
  ⟨12, 210432, [(1, 16), (4384, 210432)]⟩,
  ⟨12, 105216, [(4383, 52608), (2, 105216)]⟩,
  ⟨16, 210432, [(1, 24), (4384, 210432)]⟩,
  ⟨16, 105216, [(2191, 52608), (2194, 105216)]⟩,
  ⟨24, 420864, [(1, 32), (4384, 420864)]⟩,
  ⟨24, 210432, [(4383, 105216), (2, 210432)]⟩,
  ⟨32, 420864, [(1, 48), (4384, 420864)]⟩,
  ⟨32, 210432, [(2191, 105216), (2194, 210432)]⟩,
  ⟨48, 841728, [(1, 64), (4384, 841728)]⟩,
  ⟨48, 420864, [(4383, 210432), (2, 420864)]⟩,
  ⟨64, 841728, [(1, 96), (4384, 841728)]⟩,
  ⟨64, 420864, [(2191, 210432), (2194, 420864)]⟩,
  ⟨96, 1683456, [(1, 128), (4384, 1683456)]⟩,
  ⟨96, 841728, [(4383, 420864), (2, 841728)]⟩,
  ⟨128, 1683456, [(1, 192), (4384, 1683456)]⟩,
  ⟨128, 841728, [(2191, 420864), (2194, 841728)]⟩,
  ⟨192, 3366912, [(1, 256), (4384, 3366912)]⟩,
  ⟨192, 1683456, [(4383, 841728), (2, 1683456)]⟩,
  ⟨256, 3366912, [(1, 384), (4384, 3366912)]⟩,
  ⟨256, 1683456, [(2191, 841728), (2194, 1683456)]⟩,
  ⟨384, 6733824, [(1, 512), (4384, 6733824)]⟩,
  ⟨384, 3366912, [(4383, 1683456), (2, 3366912)]⟩,
  ⟨512, 6733824, [(1, 768), (4384, 6733824)]⟩,
  ⟨512, 3366912, [(2191, 1683456), (2194, 3366912)]⟩,
  ⟨768, 13467648, [(1, 1024), (4384, 13467648)]⟩,
  ⟨768, 6733824, [(4383, 3366912), (2, 6733824)]⟩,
  ⟨1024, 13467648, [(1, 1536), (4384, 13467648)]⟩,
  ⟨1024, 6733824, [(2191, 3366912), (2194, 6733824)]⟩,
  ⟨1536, 26935296, [(1, 2048), (4384, 26935296)]⟩,
  ⟨1536, 13467648, [(4383, 6733824), (2, 13467648)]⟩,
  ⟨2048, 26935296, [(1, 3072), (4384, 26935296)]⟩,
  ⟨2048, 13467648, [(2191, 6733824), (2194, 13467648)]⟩,
  ⟨2400, 10524000, [(4385, 10524000)]⟩,
  ⟨3072, 53870592, [(1, 4096), (4384, 53870592)]⟩,
  ⟨3072, 26935296, [(4383, 13467648), (2, 26935296)]⟩,
  ⟨4096, 26935296, [(2191, 13467648), (2194, 26935296)]⟩,
  ⟨4384, 115343040, [(4, 26304), (8, 38447680), (4373, 57671520)]⟩,
  ⟨4386, 19232610, [(4385, 19232610)]⟩,
  ⟨4800, 21048000, [(4385, 21048000)]⟩,
  ⟨5262, 23073870, [(4385, 23073870)]⟩,
  ⟨6144, 53870592, [(4383, 26935296), (2, 53870592)]⟩,
  ⟨8192, 53870592, [(2191, 26935296), (2194, 53870592)]⟩,
  ⟨8770, 38465220, [(1, 19232610), (4384, 38465220)]⟩,
  ⟨13155, 57684675, [(4385, 57684675)]⟩
]

def tree : Tree := (.node 3 (.node 13155 (.leaf 22) (.node 57684675 (.node 26304 (.node 2 (.leaf 7) (.node 8770 (.node 6 (.leaf 17) (.node 26310 (.node 4385 (.leaf 20) (.node 1 (.node 6576 (.leaf 1) (.node 19232610 (.node 4386 (.leaf 69) (.node 8772 (.node 13158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 105216 (.node 6 (.leaf 27) (.node 52608 (.node 4 (.leaf 16) (.node 26310 (.node 17540 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 210432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 420864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 841728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1683456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3366912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 6733824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 13467648 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 26935296 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 53870592 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 6576 (.leaf 1) (.node 4385 (.leaf 6) (.node 8768 (.node 2 (.leaf 0) (.node 19232610 (.node 8770 (.node 4386 (.leaf 69) (.node 8772 (.node 13158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 52608 (.leaf 16) (.node 17540 (.leaf 26) (.node 6 (.node 26310 (.leaf 29) (.node 12 (.node 16 (.node 210432 (.leaf 32) (.node 24 (.node 32 (.node 420864 (.leaf 36) (.node 48 (.node 64 (.node 841728 (.leaf 40) (.node 96 (.node 128 (.node 1683456 (.leaf 44) (.node 192 (.node 256 (.node 3366912 (.leaf 48) (.node 384 (.node 512 (.node 6733824 (.leaf 52) (.node 768 (.node 1024 (.node 13467648 (.leaf 56) (.node 1536 (.node 2048 (.node 26935296 (.leaf 60) (.node 3072 (.node 4096 (.node 53870592 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 2400 (.node 4385 (.node 57671520 (.leaf 18) (.node 10524000 (.leaf 64) (.node 2 (.node 19232610 (.leaf 10) (.node 8770 (.leaf 15) (.node 4386 (.node 8772 (.leaf 11) (.node 13158 (.leaf 12) (.node 38465220 (.node 4384 (.leaf 8) (.node 4388 (.node 38447680 (.leaf 9) (.leaf 68)) (.leaf 5))) (.leaf 74)))) (.leaf 69)))) (.node 8768 (.node 4800 (.node 5262 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 26310 (.node 17540 (.node 6 (.leaf 29) (.node 52608 (.node 1 (.node 6576 (.leaf 1) (.node 4385 (.leaf 6) (.node 8768 (.node 2 (.leaf 0) (.node 19232610 (.node 8770 (.node 4386 (.leaf 69) (.node 8772 (.node 13158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 4385 (.node 8770 (.leaf 20) (.node 2 (.node 19232610 (.leaf 10) (.node 4386 (.node 8772 (.leaf 11) (.node 13158 (.leaf 12) (.node 12 (.node 57671520 (.leaf 18) (.node 38465220 (.node 4384 (.leaf 8) (.node 4388 (.node 38447680 (.leaf 9) (.leaf 68)) (.leaf 5))) (.leaf 74))) (.leaf 2)))) (.leaf 69))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 52608 (.node 4 (.leaf 16) (.node 26310 (.node 17540 (.node 6 (.leaf 29) (.node 105216 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 210432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 420864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 841728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1683456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3366912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 6733824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 13467648 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 26935296 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 53870592 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 6576 (.leaf 1) (.node 4385 (.leaf 6) (.node 8768 (.node 2 (.leaf 0) (.node 19232610 (.node 8770 (.node 4386 (.leaf 69) (.node 8772 (.node 13158 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 75))) (.node 13155 (.node 57684675 (.leaf 75) (.node 26304 (.node 8 (.node 52608 (.leaf 31) (.node 4 (.node 26310 (.leaf 25) (.node 17540 (.leaf 26) (.node 6 (.node 105216 (.leaf 27) (.node 12 (.node 16 (.node 210432 (.leaf 32) (.node 24 (.node 32 (.node 420864 (.leaf 36) (.node 48 (.node 64 (.node 841728 (.leaf 40) (.node 96 (.node 128 (.node 1683456 (.leaf 44) (.node 192 (.node 256 (.node 3366912 (.leaf 48) (.node 384 (.node 512 (.node 6733824 (.leaf 52) (.node 768 (.node 1024 (.node 13467648 (.leaf 56) (.node 1536 (.node 2048 (.node 26935296 (.leaf 60) (.node 3072 (.node 4096 (.node 53870592 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 6576 (.node 4385 (.node 8768 (.leaf 24) (.node 2 (.node 19232610 (.leaf 10) (.node 8770 (.leaf 15) (.node 4386 (.node 8772 (.leaf 11) (.node 13158 (.leaf 12) (.leaf 21))) (.leaf 69)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 105216 (.node 4 (.node 26310 (.leaf 25) (.node 17540 (.leaf 26) (.node 6 (.node 52608 (.leaf 23) (.node 1 (.node 4385 (.leaf 6) (.node 8770 (.node 2 (.leaf 15) (.node 19232610 (.node 4386 (.leaf 69) (.node 8772 (.node 13158 (.node 12 (.leaf 2) (.node 57671520 (.node 38465220 (.leaf 74) (.node 4384 (.node 4388 (.leaf 5) (.node 38447680 (.leaf 68) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 6576 (.node 4385 (.node 8768 (.leaf 24) (.node 2 (.node 19232610 (.leaf 10) (.node 8770 (.leaf 15) (.node 4386 (.node 8772 (.leaf 11) (.node 13158 (.leaf 12) (.leaf 21))) (.leaf 69)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 52608 (.node 17540 (.node 6 (.leaf 28) (.node 26310 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 210432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 420864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 841728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1683456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3366912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 6733824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 13467648 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 26935296 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 53870592 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 2400 (.leaf 3) (.node 4385 (.leaf 6) (.node 57671520 (.node 10524000 (.node 2 (.node 8768 (.leaf 0) (.node 4800 (.leaf 13) (.node 5262 (.leaf 14) (.leaf 19)))) (.node 19232610 (.node 8770 (.node 4386 (.leaf 69) (.node 8772 (.node 13158 (.node 38465220 (.leaf 74) (.node 4384 (.node 4388 (.leaf 5) (.node 38447680 (.leaf 68) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 64)) (.leaf 18)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 52608 (.leaf 28) (.node 4 (.node 26310 (.leaf 25) (.node 17540 (.leaf 26) (.node 12 (.node 16 (.node 210432 (.leaf 32) (.node 24 (.node 32 (.node 420864 (.leaf 36) (.node 48 (.node 64 (.node 841728 (.leaf 40) (.node 96 (.node 128 (.node 1683456 (.leaf 44) (.node 192 (.node 256 (.node 3366912 (.leaf 48) (.node 384 (.node 512 (.node 6733824 (.leaf 52) (.node 768 (.node 1024 (.node 13467648 (.leaf 56) (.node 1536 (.node 2048 (.node 26935296 (.leaf 60) (.node 3072 (.node 4096 (.node 53870592 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 6576 (.node 4385 (.node 8768 (.leaf 24) (.node 2 (.node 19232610 (.leaf 10) (.node 8770 (.leaf 15) (.node 4386 (.node 8772 (.leaf 11) (.node 13158 (.leaf 12) (.leaf 21))) (.leaf 69)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 8770 (.leaf 15) (.node 6 (.node 26310 (.leaf 29) (.node 4385 (.node 1 (.leaf 6) (.node 6576 (.node 19232610 (.leaf 10) (.node 4386 (.node 8772 (.leaf 11) (.node 13158 (.leaf 12) (.leaf 21))) (.leaf 69))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 4385 57684675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(4385) = 57684675 -/
theorem f2 (N : ℕ) : Forces 4385 N ↔ 57684675 ≤ N := by
  have := iff_of_upper 4385 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K4385
