import RecipRado.Lower

/-! Certificate for k = 3885: every 2-colouring of [1, 45279675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3885

def cls : List Iden := [
  ⟨1, 7768, [(1, 2), (3884, 7768)]⟩,
  ⟨1, 5826, [(1, 3), (3884, 5826)]⟩,
  ⟨1, 23316, [(7, 12), (1959, 7772), (1919, 11658)]⟩,
  ⟨1, 4096, [(211, 2048), (3674, 4096)]⟩,
  ⟨1, 3775248, [(2913, 3884), (972, 3888)]⟩,
  ⟨1, 3885, [(3885, 3885)]⟩,
  ⟨2, 23304, [(1, 3), (3884, 23304)]⟩,
  ⟨2, 4475520, [(864, 3456), (2592, 11655), (429, 15540)]⟩,
  ⟨2, 29318587620, [(971, 3884), (971, 3885), (1943, 30194220)]⟩,
  ⟨2, 4888946160, [(971, 3885), (972, 3888), (1942, 30178680)]⟩,
  ⟨2, 15097110, [(1942, 3885), (1943, 15097110)]⟩,
  ⟨2, 7772, [(1, 3886), (3884, 7772)]⟩,
  ⟨2, 11658, [(972, 3886), (2913, 11658)]⟩,
  ⟨2, 8951040, [(2880, 6912), (870, 11655), (135, 15540)]⟩,
  ⟨2, 7770, [(3885, 7770)]⟩,
  ⟨3, 46608, [(1, 4), (3884, 46608)]⟩,
  ⟨3, 23304, [(1, 6), (3884, 23304)]⟩,
  ⟨3, 45268020, [(1, 12), (971, 3885), (2913, 45268020)]⟩,
  ⟨3, 11591596800, [(224, 3456), (1007, 3885), (64, 6912), (2590, 45279675)]⟩,
  ⟨3, 23310, [(1, 3885), (1940, 7770), (1944, 23310)]⟩,
  ⟨3, 23316, [(2, 7772), (3883, 11658)]⟩,
  ⟨3, 11655, [(3885, 11655)]⟩,
  ⟨4, 46608, [(1, 6), (3884, 46608)]⟩,
  ⟨4, 23304, [(1, 5826), (969, 7768), (2915, 23304)]⟩,
  ⟨4, 90536040, [(1942, 11655), (1942, 23304), (1, 23310)]⟩,
  ⟨4, 15540, [(3885, 15540)]⟩,
  ⟨6, 93216, [(1, 8), (3884, 93216)]⟩,
  ⟨6, 46608, [(3883, 23304), (2, 46608)]⟩,
  ⟨6, 23310, [(3885, 23310)]⟩,
  ⟨8, 93216, [(1, 12), (3884, 93216)]⟩,
  ⟨8, 46608, [(1941, 23304), (1944, 46608)]⟩,
  ⟨12, 186432, [(1, 16), (3884, 186432)]⟩,
  ⟨12, 93216, [(3883, 46608), (2, 93216)]⟩,
  ⟨16, 186432, [(1, 24), (3884, 186432)]⟩,
  ⟨16, 93216, [(1941, 46608), (1944, 93216)]⟩,
  ⟨24, 372864, [(1, 32), (3884, 372864)]⟩,
  ⟨24, 186432, [(3883, 93216), (2, 186432)]⟩,
  ⟨32, 372864, [(1, 48), (3884, 372864)]⟩,
  ⟨32, 186432, [(1941, 93216), (1944, 186432)]⟩,
  ⟨48, 745728, [(1, 64), (3884, 745728)]⟩,
  ⟨48, 372864, [(3883, 186432), (2, 372864)]⟩,
  ⟨64, 745728, [(1, 96), (3884, 745728)]⟩,
  ⟨64, 372864, [(1941, 186432), (1944, 372864)]⟩,
  ⟨96, 1491456, [(1, 128), (3884, 1491456)]⟩,
  ⟨96, 745728, [(3883, 372864), (2, 745728)]⟩,
  ⟨128, 1491456, [(1, 192), (3884, 1491456)]⟩,
  ⟨128, 745728, [(1941, 372864), (1944, 745728)]⟩,
  ⟨192, 2982912, [(1, 256), (3884, 2982912)]⟩,
  ⟨192, 1491456, [(3883, 745728), (2, 1491456)]⟩,
  ⟨256, 2982912, [(1, 384), (3884, 2982912)]⟩,
  ⟨256, 1491456, [(1941, 745728), (1944, 1491456)]⟩,
  ⟨384, 5965824, [(1, 512), (3884, 5965824)]⟩,
  ⟨384, 2982912, [(3883, 1491456), (2, 2982912)]⟩,
  ⟨512, 5965824, [(1, 768), (3884, 5965824)]⟩,
  ⟨512, 2982912, [(1941, 1491456), (1944, 2982912)]⟩,
  ⟨768, 11931648, [(1, 1024), (3884, 11931648)]⟩,
  ⟨768, 5965824, [(3883, 2982912), (2, 5965824)]⟩,
  ⟨1024, 11931648, [(1, 1536), (3884, 11931648)]⟩,
  ⟨1024, 5965824, [(1941, 2982912), (1944, 5965824)]⟩,
  ⟨1536, 23863296, [(1, 2048), (3884, 23863296)]⟩,
  ⟨1536, 11931648, [(3883, 5965824), (2, 11931648)]⟩,
  ⟨2048, 11931648, [(1941, 5965824), (1944, 11931648)]⟩,
  ⟨3072, 23863296, [(3883, 11931648), (2, 23863296)]⟩,
  ⟨3456, 13426560, [(3885, 13426560)]⟩,
  ⟨3884, 90536040, [(4, 23304), (8, 30178680), (3873, 45268020)]⟩,
  ⟨3886, 15097110, [(3885, 15097110)]⟩,
  ⟨4096, 23863296, [(1941, 11931648), (1944, 23863296)]⟩,
  ⟨6912, 26853120, [(3885, 26853120)]⟩,
  ⟨7770, 30194220, [(1, 15097110), (3884, 30194220)]⟩,
  ⟨11655, 45279675, [(3885, 45279675)]⟩
]

def tree : Tree := (.node 3 (.node 11655 (.leaf 21) (.node 45279675 (.node 23304 (.node 2 (.leaf 6) (.node 7770 (.node 6 (.leaf 16) (.node 23310 (.node 3885 (.leaf 19) (.node 1 (.node 5826 (.leaf 1) (.node 15097110 (.node 3886 (.leaf 65) (.node 7772 (.node 11658 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 93216 (.node 6 (.leaf 26) (.node 46608 (.node 4 (.leaf 15) (.node 23310 (.node 15540 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 186432 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 372864 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 745728 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1491456 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2982912 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5965824 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11931648 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23863296 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5826 (.leaf 1) (.node 3885 (.leaf 5) (.node 7768 (.node 2 (.leaf 0) (.node 15097110 (.node 7770 (.node 3886 (.leaf 65) (.node 7772 (.node 11658 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 46608 (.leaf 15) (.node 15540 (.leaf 25) (.node 6 (.node 23310 (.leaf 28) (.node 12 (.node 16 (.node 186432 (.leaf 31) (.node 24 (.node 32 (.node 372864 (.leaf 35) (.node 48 (.node 64 (.node 745728 (.leaf 39) (.node 96 (.node 128 (.node 1491456 (.leaf 43) (.node 192 (.node 256 (.node 2982912 (.leaf 47) (.node 384 (.node 512 (.node 5965824 (.leaf 51) (.node 768 (.node 1024 (.node 11931648 (.leaf 55) (.node 1536 (.node 2048 (.node 23863296 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3885 (.node 45268020 (.leaf 17) (.node 2 (.node 15097110 (.leaf 10) (.node 7770 (.leaf 14) (.node 3886 (.node 7772 (.leaf 11) (.node 11658 (.leaf 12) (.node 30194220 (.node 3884 (.leaf 8) (.node 3888 (.node 30178680 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7768 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 23310 (.node 15540 (.node 6 (.leaf 28) (.node 46608 (.node 1 (.node 5826 (.leaf 1) (.node 3885 (.leaf 5) (.node 7768 (.node 2 (.leaf 0) (.node 15097110 (.node 7770 (.node 3886 (.leaf 65) (.node 7772 (.node 11658 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3885 (.node 7770 (.leaf 19) (.node 2 (.node 15097110 (.leaf 10) (.node 3886 (.node 7772 (.leaf 11) (.node 11658 (.leaf 12) (.node 12 (.node 45268020 (.leaf 17) (.node 30194220 (.node 3884 (.leaf 8) (.node 3888 (.node 30178680 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 46608 (.node 4 (.leaf 15) (.node 23310 (.node 15540 (.node 6 (.leaf 28) (.node 93216 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 186432 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 372864 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 745728 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1491456 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2982912 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5965824 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11931648 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23863296 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5826 (.leaf 1) (.node 3885 (.leaf 5) (.node 7768 (.node 2 (.leaf 0) (.node 15097110 (.node 7770 (.node 3886 (.leaf 65) (.node 7772 (.node 11658 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11655 (.node 45279675 (.leaf 69) (.node 23304 (.node 8 (.node 46608 (.leaf 30) (.node 4 (.node 23310 (.leaf 24) (.node 15540 (.leaf 25) (.node 6 (.node 93216 (.leaf 26) (.node 12 (.node 16 (.node 186432 (.leaf 31) (.node 24 (.node 32 (.node 372864 (.leaf 35) (.node 48 (.node 64 (.node 745728 (.leaf 39) (.node 96 (.node 128 (.node 1491456 (.leaf 43) (.node 192 (.node 256 (.node 2982912 (.leaf 47) (.node 384 (.node 512 (.node 5965824 (.leaf 51) (.node 768 (.node 1024 (.node 11931648 (.leaf 55) (.node 1536 (.node 2048 (.node 23863296 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5826 (.node 3885 (.node 7768 (.leaf 23) (.node 2 (.node 15097110 (.leaf 10) (.node 7770 (.leaf 14) (.node 3886 (.node 7772 (.leaf 11) (.node 11658 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 93216 (.node 4 (.node 23310 (.leaf 24) (.node 15540 (.leaf 25) (.node 6 (.node 46608 (.leaf 22) (.node 1 (.node 3885 (.leaf 5) (.node 7770 (.node 2 (.leaf 14) (.node 15097110 (.node 3886 (.leaf 65) (.node 7772 (.node 11658 (.node 12 (.leaf 2) (.node 45268020 (.node 30194220 (.leaf 68) (.node 3884 (.node 3888 (.leaf 4) (.node 30178680 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5826 (.node 3885 (.node 7768 (.leaf 23) (.node 2 (.node 15097110 (.leaf 10) (.node 7770 (.leaf 14) (.node 3886 (.node 7772 (.leaf 11) (.node 11658 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 46608 (.node 15540 (.node 6 (.leaf 27) (.node 23310 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 186432 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 372864 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 745728 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1491456 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2982912 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5965824 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11931648 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23863296 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3885 (.leaf 5) (.node 45268020 (.node 2 (.node 7768 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 15097110 (.node 7770 (.node 3886 (.leaf 65) (.node 7772 (.node 11658 (.node 30194220 (.leaf 68) (.node 3884 (.node 3888 (.leaf 4) (.node 30178680 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 46608 (.leaf 27) (.node 4 (.node 23310 (.leaf 24) (.node 15540 (.leaf 25) (.node 12 (.node 16 (.node 186432 (.leaf 31) (.node 24 (.node 32 (.node 372864 (.leaf 35) (.node 48 (.node 64 (.node 745728 (.leaf 39) (.node 96 (.node 128 (.node 1491456 (.leaf 43) (.node 192 (.node 256 (.node 2982912 (.leaf 47) (.node 384 (.node 512 (.node 5965824 (.leaf 51) (.node 768 (.node 1024 (.node 11931648 (.leaf 55) (.node 1536 (.node 2048 (.node 23863296 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5826 (.node 3885 (.node 7768 (.leaf 23) (.node 2 (.node 15097110 (.leaf 10) (.node 7770 (.leaf 14) (.node 3886 (.node 7772 (.leaf 11) (.node 11658 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7770 (.leaf 14) (.node 6 (.node 23310 (.leaf 28) (.node 3885 (.node 1 (.leaf 5) (.node 5826 (.node 15097110 (.leaf 10) (.node 3886 (.node 7772 (.leaf 11) (.node 11658 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3885 45279675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3885) = 45279675 -/
theorem f2 (N : ℕ) : Forces 3885 N ↔ 45279675 ≤ N := by
  have := iff_of_upper 3885 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3885
