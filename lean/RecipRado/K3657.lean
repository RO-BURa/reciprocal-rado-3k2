import RecipRado.Lower

/-! Certificate for k = 3657: every 2-colouring of [1, 40120947] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3657

def cls : List Iden := [
  ⟨1, 7312, [(1, 2), (3656, 7312)]⟩,
  ⟨1, 5484, [(1, 3), (3656, 5484)]⟩,
  ⟨1, 21948, [(7, 12), (1845, 7316), (1805, 10974)]⟩,
  ⟨1, 4096, [(439, 2048), (3218, 4096)]⟩,
  ⟨1, 3345240, [(2742, 3656), (915, 3660)]⟩,
  ⟨1, 3657, [(3657, 3657)]⟩,
  ⟨2, 21936, [(1, 3), (3656, 21936)]⟩,
  ⟨2, 4212864, [(864, 3456), (2592, 10971), (201, 14628)]⟩,
  ⟨2, 24453715368, [(914, 3656), (914, 3657), (1829, 26754612)]⟩,
  ⟨2, 8155695120, [(914, 3657), (915, 3660), (1828, 26739984)]⟩,
  ⟨2, 13377306, [(1828, 3657), (1829, 13377306)]⟩,
  ⟨2, 7316, [(1, 3658), (3656, 7316)]⟩,
  ⟨2, 10974, [(915, 3658), (2742, 10974)]⟩,
  ⟨2, 8425728, [(3264, 6912), (40, 10971), (353, 14628)]⟩,
  ⟨2, 7314, [(3657, 7314)]⟩,
  ⟨3, 43872, [(1, 4), (3656, 43872)]⟩,
  ⟨3, 21936, [(1, 6), (3656, 21936)]⟩,
  ⟨3, 40109976, [(1, 12), (914, 3657), (2742, 40109976)]⟩,
  ⟨3, 10270962432, [(482, 3456), (677, 3657), (60, 6912), (2438, 40120947)]⟩,
  ⟨3, 21942, [(1, 3657), (1826, 7314), (1830, 21942)]⟩,
  ⟨3, 21948, [(2, 7316), (3655, 10974)]⟩,
  ⟨3, 10971, [(3657, 10971)]⟩,
  ⟨4, 43872, [(1, 6), (3656, 43872)]⟩,
  ⟨4, 21936, [(1, 5484), (912, 7312), (2744, 21936)]⟩,
  ⟨4, 80219952, [(1828, 10971), (1828, 21936), (1, 21942)]⟩,
  ⟨4, 14628, [(3657, 14628)]⟩,
  ⟨6, 87744, [(1, 8), (3656, 87744)]⟩,
  ⟨6, 43872, [(3655, 21936), (2, 43872)]⟩,
  ⟨6, 21942, [(3657, 21942)]⟩,
  ⟨8, 87744, [(1, 12), (3656, 87744)]⟩,
  ⟨8, 43872, [(1827, 21936), (1830, 43872)]⟩,
  ⟨12, 175488, [(1, 16), (3656, 175488)]⟩,
  ⟨12, 87744, [(3655, 43872), (2, 87744)]⟩,
  ⟨16, 175488, [(1, 24), (3656, 175488)]⟩,
  ⟨16, 87744, [(1827, 43872), (1830, 87744)]⟩,
  ⟨24, 350976, [(1, 32), (3656, 350976)]⟩,
  ⟨24, 175488, [(3655, 87744), (2, 175488)]⟩,
  ⟨32, 350976, [(1, 48), (3656, 350976)]⟩,
  ⟨32, 175488, [(1827, 87744), (1830, 175488)]⟩,
  ⟨48, 701952, [(1, 64), (3656, 701952)]⟩,
  ⟨48, 350976, [(3655, 175488), (2, 350976)]⟩,
  ⟨64, 701952, [(1, 96), (3656, 701952)]⟩,
  ⟨64, 350976, [(1827, 175488), (1830, 350976)]⟩,
  ⟨96, 1403904, [(1, 128), (3656, 1403904)]⟩,
  ⟨96, 701952, [(3655, 350976), (2, 701952)]⟩,
  ⟨128, 1403904, [(1, 192), (3656, 1403904)]⟩,
  ⟨128, 701952, [(1827, 350976), (1830, 701952)]⟩,
  ⟨192, 2807808, [(1, 256), (3656, 2807808)]⟩,
  ⟨192, 1403904, [(3655, 701952), (2, 1403904)]⟩,
  ⟨256, 2807808, [(1, 384), (3656, 2807808)]⟩,
  ⟨256, 1403904, [(1827, 701952), (1830, 1403904)]⟩,
  ⟨384, 5615616, [(1, 512), (3656, 5615616)]⟩,
  ⟨384, 2807808, [(3655, 1403904), (2, 2807808)]⟩,
  ⟨512, 5615616, [(1, 768), (3656, 5615616)]⟩,
  ⟨512, 2807808, [(1827, 1403904), (1830, 2807808)]⟩,
  ⟨768, 11231232, [(1, 1024), (3656, 11231232)]⟩,
  ⟨768, 5615616, [(3655, 2807808), (2, 5615616)]⟩,
  ⟨1024, 11231232, [(1, 1536), (3656, 11231232)]⟩,
  ⟨1024, 5615616, [(1827, 2807808), (1830, 5615616)]⟩,
  ⟨1536, 22462464, [(1, 2048), (3656, 22462464)]⟩,
  ⟨1536, 11231232, [(3655, 5615616), (2, 11231232)]⟩,
  ⟨2048, 11231232, [(1827, 5615616), (1830, 11231232)]⟩,
  ⟨3072, 22462464, [(3655, 11231232), (2, 22462464)]⟩,
  ⟨3456, 12638592, [(3657, 12638592)]⟩,
  ⟨3656, 80219952, [(4, 21936), (8, 26739984), (3645, 40109976)]⟩,
  ⟨3658, 13377306, [(3657, 13377306)]⟩,
  ⟨4096, 22462464, [(1827, 11231232), (1830, 22462464)]⟩,
  ⟨6912, 25277184, [(3657, 25277184)]⟩,
  ⟨7314, 26754612, [(1, 13377306), (3656, 26754612)]⟩,
  ⟨10971, 40120947, [(3657, 40120947)]⟩
]

def tree : Tree := (.node 3 (.node 10971 (.leaf 21) (.node 40120947 (.node 21936 (.node 2 (.leaf 6) (.node 7314 (.node 6 (.leaf 16) (.node 21942 (.node 3657 (.leaf 19) (.node 1 (.node 5484 (.leaf 1) (.node 13377306 (.node 3658 (.leaf 65) (.node 7316 (.node 10974 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 87744 (.node 6 (.leaf 26) (.node 43872 (.node 4 (.leaf 15) (.node 21942 (.node 14628 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 175488 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 350976 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 701952 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1403904 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2807808 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5615616 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11231232 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22462464 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5484 (.leaf 1) (.node 3657 (.leaf 5) (.node 7312 (.node 2 (.leaf 0) (.node 13377306 (.node 7314 (.node 3658 (.leaf 65) (.node 7316 (.node 10974 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 43872 (.leaf 15) (.node 14628 (.leaf 25) (.node 6 (.node 21942 (.leaf 28) (.node 12 (.node 16 (.node 175488 (.leaf 31) (.node 24 (.node 32 (.node 350976 (.leaf 35) (.node 48 (.node 64 (.node 701952 (.leaf 39) (.node 96 (.node 128 (.node 1403904 (.leaf 43) (.node 192 (.node 256 (.node 2807808 (.leaf 47) (.node 384 (.node 512 (.node 5615616 (.leaf 51) (.node 768 (.node 1024 (.node 11231232 (.leaf 55) (.node 1536 (.node 2048 (.node 22462464 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3657 (.node 40109976 (.leaf 17) (.node 2 (.node 13377306 (.leaf 10) (.node 7314 (.leaf 14) (.node 3658 (.node 7316 (.leaf 11) (.node 10974 (.leaf 12) (.node 26754612 (.node 3656 (.leaf 8) (.node 3660 (.node 26739984 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7312 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 21942 (.node 14628 (.node 6 (.leaf 28) (.node 43872 (.node 1 (.node 5484 (.leaf 1) (.node 3657 (.leaf 5) (.node 7312 (.node 2 (.leaf 0) (.node 13377306 (.node 7314 (.node 3658 (.leaf 65) (.node 7316 (.node 10974 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3657 (.node 7314 (.leaf 19) (.node 2 (.node 13377306 (.leaf 10) (.node 3658 (.node 7316 (.leaf 11) (.node 10974 (.leaf 12) (.node 12 (.node 40109976 (.leaf 17) (.node 26754612 (.node 3656 (.leaf 8) (.node 3660 (.node 26739984 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 43872 (.node 4 (.leaf 15) (.node 21942 (.node 14628 (.node 6 (.leaf 28) (.node 87744 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 175488 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 350976 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 701952 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1403904 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2807808 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5615616 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11231232 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22462464 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5484 (.leaf 1) (.node 3657 (.leaf 5) (.node 7312 (.node 2 (.leaf 0) (.node 13377306 (.node 7314 (.node 3658 (.leaf 65) (.node 7316 (.node 10974 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 10971 (.node 40120947 (.leaf 69) (.node 21936 (.node 8 (.node 43872 (.leaf 30) (.node 4 (.node 21942 (.leaf 24) (.node 14628 (.leaf 25) (.node 6 (.node 87744 (.leaf 26) (.node 12 (.node 16 (.node 175488 (.leaf 31) (.node 24 (.node 32 (.node 350976 (.leaf 35) (.node 48 (.node 64 (.node 701952 (.leaf 39) (.node 96 (.node 128 (.node 1403904 (.leaf 43) (.node 192 (.node 256 (.node 2807808 (.leaf 47) (.node 384 (.node 512 (.node 5615616 (.leaf 51) (.node 768 (.node 1024 (.node 11231232 (.leaf 55) (.node 1536 (.node 2048 (.node 22462464 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5484 (.node 3657 (.node 7312 (.leaf 23) (.node 2 (.node 13377306 (.leaf 10) (.node 7314 (.leaf 14) (.node 3658 (.node 7316 (.leaf 11) (.node 10974 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 87744 (.node 4 (.node 21942 (.leaf 24) (.node 14628 (.leaf 25) (.node 6 (.node 43872 (.leaf 22) (.node 1 (.node 3657 (.leaf 5) (.node 7314 (.node 2 (.leaf 14) (.node 13377306 (.node 3658 (.leaf 65) (.node 7316 (.node 10974 (.node 12 (.leaf 2) (.node 40109976 (.node 26754612 (.leaf 68) (.node 3656 (.node 3660 (.leaf 4) (.node 26739984 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5484 (.node 3657 (.node 7312 (.leaf 23) (.node 2 (.node 13377306 (.leaf 10) (.node 7314 (.leaf 14) (.node 3658 (.node 7316 (.leaf 11) (.node 10974 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 43872 (.node 14628 (.node 6 (.leaf 27) (.node 21942 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 175488 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 350976 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 701952 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1403904 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2807808 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5615616 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11231232 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22462464 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3657 (.leaf 5) (.node 40109976 (.node 2 (.node 7312 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 13377306 (.node 7314 (.node 3658 (.leaf 65) (.node 7316 (.node 10974 (.node 26754612 (.leaf 68) (.node 3656 (.node 3660 (.leaf 4) (.node 26739984 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 43872 (.leaf 27) (.node 4 (.node 21942 (.leaf 24) (.node 14628 (.leaf 25) (.node 12 (.node 16 (.node 175488 (.leaf 31) (.node 24 (.node 32 (.node 350976 (.leaf 35) (.node 48 (.node 64 (.node 701952 (.leaf 39) (.node 96 (.node 128 (.node 1403904 (.leaf 43) (.node 192 (.node 256 (.node 2807808 (.leaf 47) (.node 384 (.node 512 (.node 5615616 (.leaf 51) (.node 768 (.node 1024 (.node 11231232 (.leaf 55) (.node 1536 (.node 2048 (.node 22462464 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5484 (.node 3657 (.node 7312 (.leaf 23) (.node 2 (.node 13377306 (.leaf 10) (.node 7314 (.leaf 14) (.node 3658 (.node 7316 (.leaf 11) (.node 10974 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7314 (.leaf 14) (.node 6 (.node 21942 (.leaf 28) (.node 3657 (.node 1 (.leaf 5) (.node 5484 (.node 13377306 (.leaf 10) (.node 3658 (.node 7316 (.leaf 11) (.node 10974 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3657 40120947 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3657) = 40120947 -/
theorem f2 (N : ℕ) : Forces 3657 N ↔ 40120947 ≤ N := by
  have := iff_of_upper 3657 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3657
