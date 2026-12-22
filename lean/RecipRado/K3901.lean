import RecipRado.Lower

/-! Certificate for k = 3901: every 2-colouring of [1, 45653403] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3901

def cls : List Iden := [
  ⟨1, 7800, [(1, 2), (3900, 7800)]⟩,
  ⟨1, 5850, [(1, 3), (3900, 5850)]⟩,
  ⟨1, 23412, [(7, 12), (1967, 7804), (1927, 11706)]⟩,
  ⟨1, 93624, [(1602, 1992), (2268, 11703), (31, 15604)]⟩,
  ⟨1, 4096, [(195, 2048), (3706, 4096)]⟩,
  ⟨1, 3806400, [(2925, 3900), (976, 3904)]⟩,
  ⟨1, 3901, [(3901, 3901)]⟩,
  ⟨2, 23400, [(1, 3), (3900, 23400)]⟩,
  ⟨2, 29682318900, [(975, 3900), (975, 3901), (1951, 30443404)]⟩,
  ⟨2, 14848766400, [(975, 3901), (976, 3904), (1950, 30427800)]⟩,
  ⟨2, 15221702, [(1950, 3901), (1951, 15221702)]⟩,
  ⟨2, 7804, [(1, 3902), (3900, 7804)]⟩,
  ⟨2, 11706, [(976, 3902), (2925, 11706)]⟩,
  ⟨2, 187248, [(1008, 3984), (2883, 11703), (10, 15604)]⟩,
  ⟨2, 2200164, [(2585, 6627), (1198, 11703), (118, 15604)]⟩,
  ⟨2, 7802, [(3901, 7802)]⟩,
  ⟨3, 46800, [(1, 4), (3900, 46800)]⟩,
  ⟨3, 23400, [(1, 6), (3900, 23400)]⟩,
  ⟨3, 45641700, [(1, 12), (975, 3901), (2925, 45641700)]⟩,
  ⟨3, 730454448, [(623, 1992), (18, 3984), (106, 6627), (3154, 45653403)]⟩,
  ⟨3, 23406, [(1, 3901), (1948, 7802), (1952, 23406)]⟩,
  ⟨3, 23412, [(2, 7804), (3899, 11706)]⟩,
  ⟨3, 11703, [(3901, 11703)]⟩,
  ⟨4, 46800, [(1, 6), (3900, 46800)]⟩,
  ⟨4, 23400, [(1, 5850), (973, 7800), (2927, 23400)]⟩,
  ⟨4, 91283400, [(1950, 11703), (1950, 23400), (1, 23406)]⟩,
  ⟨4, 15604, [(3901, 15604)]⟩,
  ⟨6, 93600, [(1, 8), (3900, 93600)]⟩,
  ⟨6, 46800, [(3899, 23400), (2, 46800)]⟩,
  ⟨6, 23406, [(3901, 23406)]⟩,
  ⟨8, 93600, [(1, 12), (3900, 93600)]⟩,
  ⟨8, 46800, [(1949, 23400), (1952, 46800)]⟩,
  ⟨12, 187200, [(1, 16), (3900, 187200)]⟩,
  ⟨12, 93600, [(3899, 46800), (2, 93600)]⟩,
  ⟨16, 187200, [(1, 24), (3900, 187200)]⟩,
  ⟨16, 93600, [(1949, 46800), (1952, 93600)]⟩,
  ⟨24, 374400, [(1, 32), (3900, 374400)]⟩,
  ⟨24, 187200, [(3899, 93600), (2, 187200)]⟩,
  ⟨32, 374400, [(1, 48), (3900, 374400)]⟩,
  ⟨32, 187200, [(1949, 93600), (1952, 187200)]⟩,
  ⟨48, 748800, [(1, 64), (3900, 748800)]⟩,
  ⟨48, 374400, [(3899, 187200), (2, 374400)]⟩,
  ⟨64, 748800, [(1, 96), (3900, 748800)]⟩,
  ⟨64, 374400, [(1949, 187200), (1952, 374400)]⟩,
  ⟨96, 1497600, [(1, 128), (3900, 1497600)]⟩,
  ⟨96, 748800, [(3899, 374400), (2, 748800)]⟩,
  ⟨128, 1497600, [(1, 192), (3900, 1497600)]⟩,
  ⟨128, 748800, [(1949, 374400), (1952, 748800)]⟩,
  ⟨192, 2995200, [(1, 256), (3900, 2995200)]⟩,
  ⟨192, 1497600, [(3899, 748800), (2, 1497600)]⟩,
  ⟨256, 2995200, [(1, 384), (3900, 2995200)]⟩,
  ⟨256, 1497600, [(1949, 748800), (1952, 1497600)]⟩,
  ⟨384, 5990400, [(1, 512), (3900, 5990400)]⟩,
  ⟨384, 2995200, [(3899, 1497600), (2, 2995200)]⟩,
  ⟨512, 5990400, [(1, 768), (3900, 5990400)]⟩,
  ⟨512, 2995200, [(1949, 1497600), (1952, 2995200)]⟩,
  ⟨768, 11980800, [(1, 1024), (3900, 11980800)]⟩,
  ⟨768, 5990400, [(3899, 2995200), (2, 5990400)]⟩,
  ⟨1024, 11980800, [(1, 1536), (3900, 11980800)]⟩,
  ⟨1024, 5990400, [(1949, 2995200), (1952, 5990400)]⟩,
  ⟨1536, 23961600, [(1, 2048), (3900, 23961600)]⟩,
  ⟨1536, 11980800, [(3899, 5990400), (2, 11980800)]⟩,
  ⟨1992, 7770792, [(3901, 7770792)]⟩,
  ⟨2048, 11980800, [(1949, 5990400), (1952, 11980800)]⟩,
  ⟨3072, 23961600, [(3899, 11980800), (2, 23961600)]⟩,
  ⟨3900, 91283400, [(4, 23400), (8, 30427800), (3889, 45641700)]⟩,
  ⟨3902, 15221702, [(3901, 15221702)]⟩,
  ⟨3984, 15541584, [(3901, 15541584)]⟩,
  ⟨4096, 23961600, [(1949, 11980800), (1952, 23961600)]⟩,
  ⟨6627, 25851927, [(3901, 25851927)]⟩,
  ⟨7802, 30443404, [(1, 15221702), (3900, 30443404)]⟩,
  ⟨11703, 45653403, [(3901, 45653403)]⟩
]

def tree : Tree := (.node 3 (.node 11703 (.leaf 22) (.node 45653403 (.node 23400 (.node 2 (.leaf 7) (.node 7802 (.node 6 (.leaf 17) (.node 23406 (.node 3901 (.leaf 20) (.node 1 (.node 5850 (.leaf 1) (.node 15221702 (.node 3902 (.leaf 66) (.node 7804 (.node 11706 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 93600 (.node 6 (.leaf 27) (.node 46800 (.node 4 (.leaf 16) (.node 23406 (.node 15604 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 187200 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 374400 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 748800 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1497600 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 2995200 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 5990400 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 11980800 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 23961600 (.node 3072 (.leaf 64) (.node 4096 (.leaf 68) (.node 1 (.node 5850 (.leaf 1) (.node 3901 (.leaf 6) (.node 7800 (.node 2 (.leaf 0) (.node 15221702 (.node 7802 (.node 3902 (.leaf 66) (.node 7804 (.node 11706 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 46800 (.leaf 16) (.node 15604 (.leaf 26) (.node 6 (.node 23406 (.leaf 29) (.node 12 (.node 16 (.node 187200 (.leaf 32) (.node 24 (.node 32 (.node 374400 (.leaf 36) (.node 48 (.node 64 (.node 748800 (.leaf 40) (.node 96 (.node 128 (.node 1497600 (.leaf 44) (.node 192 (.node 256 (.node 2995200 (.leaf 48) (.node 384 (.node 512 (.node 5990400 (.leaf 52) (.node 768 (.node 1024 (.node 11980800 (.leaf 56) (.node 1536 (.node 2048 (.node 23961600 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 1992 (.node 3901 (.node 45641700 (.leaf 18) (.node 7770792 (.leaf 62) (.node 2 (.node 15221702 (.leaf 10) (.node 7802 (.leaf 15) (.node 3902 (.node 7804 (.leaf 11) (.node 11706 (.leaf 12) (.node 30443404 (.node 3900 (.leaf 8) (.node 3904 (.node 30427800 (.leaf 9) (.leaf 65)) (.leaf 5))) (.leaf 70)))) (.leaf 66)))) (.node 7800 (.node 3984 (.node 6627 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 68)) (.leaf 64))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 23406 (.node 15604 (.node 6 (.leaf 29) (.node 46800 (.node 1 (.node 5850 (.leaf 1) (.node 3901 (.leaf 6) (.node 7800 (.node 2 (.leaf 0) (.node 15221702 (.node 7802 (.node 3902 (.leaf 66) (.node 7804 (.node 11706 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 3901 (.node 7802 (.leaf 20) (.node 2 (.node 15221702 (.leaf 10) (.node 3902 (.node 7804 (.leaf 11) (.node 11706 (.leaf 12) (.node 12 (.node 45641700 (.leaf 18) (.node 30443404 (.node 3900 (.leaf 8) (.node 3904 (.node 30427800 (.leaf 9) (.leaf 65)) (.leaf 5))) (.leaf 70))) (.leaf 2)))) (.leaf 66))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 46800 (.node 4 (.leaf 16) (.node 23406 (.node 15604 (.node 6 (.leaf 29) (.node 93600 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 187200 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 374400 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 748800 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1497600 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 2995200 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 5990400 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 11980800 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 23961600 (.node 3072 (.leaf 64) (.node 4096 (.leaf 68) (.node 1 (.node 5850 (.leaf 1) (.node 3901 (.leaf 6) (.node 7800 (.node 2 (.leaf 0) (.node 15221702 (.node 7802 (.node 3902 (.leaf 66) (.node 7804 (.node 11706 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 71))) (.node 11703 (.node 45653403 (.leaf 71) (.node 23400 (.node 8 (.node 46800 (.leaf 31) (.node 4 (.node 23406 (.leaf 25) (.node 15604 (.leaf 26) (.node 6 (.node 93600 (.leaf 27) (.node 12 (.node 16 (.node 187200 (.leaf 32) (.node 24 (.node 32 (.node 374400 (.leaf 36) (.node 48 (.node 64 (.node 748800 (.leaf 40) (.node 96 (.node 128 (.node 1497600 (.leaf 44) (.node 192 (.node 256 (.node 2995200 (.leaf 48) (.node 384 (.node 512 (.node 5990400 (.leaf 52) (.node 768 (.node 1024 (.node 11980800 (.leaf 56) (.node 1536 (.node 2048 (.node 23961600 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 5850 (.node 3901 (.node 7800 (.leaf 24) (.node 2 (.node 15221702 (.leaf 10) (.node 7802 (.leaf 15) (.node 3902 (.node 7804 (.leaf 11) (.node 11706 (.leaf 12) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 68)) (.leaf 64))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 93600 (.node 4 (.node 23406 (.leaf 25) (.node 15604 (.leaf 26) (.node 6 (.node 46800 (.leaf 23) (.node 1 (.node 3901 (.leaf 6) (.node 7802 (.node 2 (.leaf 15) (.node 15221702 (.node 3902 (.leaf 66) (.node 7804 (.node 11706 (.node 12 (.leaf 2) (.node 45641700 (.node 30443404 (.leaf 70) (.node 3900 (.node 3904 (.leaf 5) (.node 30427800 (.leaf 65) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 5850 (.node 3901 (.node 7800 (.leaf 24) (.node 2 (.node 15221702 (.leaf 10) (.node 7802 (.leaf 15) (.node 3902 (.node 7804 (.leaf 11) (.node 11706 (.leaf 12) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 46800 (.node 15604 (.node 6 (.leaf 28) (.node 23406 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 187200 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 374400 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 748800 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1497600 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 2995200 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 5990400 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 11980800 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 23961600 (.node 3072 (.leaf 64) (.node 4096 (.leaf 68) (.node 1 (.node 1992 (.leaf 3) (.node 3901 (.leaf 6) (.node 45641700 (.node 7770792 (.node 2 (.node 7800 (.leaf 0) (.node 3984 (.leaf 13) (.node 6627 (.leaf 14) (.leaf 19)))) (.node 15221702 (.node 7802 (.node 3902 (.leaf 66) (.node 7804 (.node 11706 (.node 30443404 (.leaf 70) (.node 3900 (.node 3904 (.leaf 5) (.node 30427800 (.leaf 65) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 62)) (.leaf 18)))) (.leaf 4)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 46800 (.leaf 28) (.node 4 (.node 23406 (.leaf 25) (.node 15604 (.leaf 26) (.node 12 (.node 16 (.node 187200 (.leaf 32) (.node 24 (.node 32 (.node 374400 (.leaf 36) (.node 48 (.node 64 (.node 748800 (.leaf 40) (.node 96 (.node 128 (.node 1497600 (.leaf 44) (.node 192 (.node 256 (.node 2995200 (.leaf 48) (.node 384 (.node 512 (.node 5990400 (.leaf 52) (.node 768 (.node 1024 (.node 11980800 (.leaf 56) (.node 1536 (.node 2048 (.node 23961600 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 5850 (.node 3901 (.node 7800 (.leaf 24) (.node 2 (.node 15221702 (.leaf 10) (.node 7802 (.leaf 15) (.node 3902 (.node 7804 (.leaf 11) (.node 11706 (.leaf 12) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 68)) (.leaf 64))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 7802 (.leaf 15) (.node 6 (.node 23406 (.leaf 29) (.node 3901 (.node 1 (.leaf 6) (.node 5850 (.node 15221702 (.leaf 10) (.node 3902 (.node 7804 (.leaf 11) (.node 11706 (.leaf 12) (.leaf 21))) (.leaf 66))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 3901 45653403 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3901) = 45653403 -/
theorem f2 (N : ℕ) : Forces 3901 N ↔ 45653403 ≤ N := by
  have := iff_of_upper 3901 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3901
