import RecipRado.Lower

/-! Certificate for k = 3813: every 2-colouring of [1, 43616907] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3813

def cls : List Iden := [
  ⟨1, 7624, [(1, 2), (3812, 7624)]⟩,
  ⟨1, 5718, [(1, 3), (3812, 5718)]⟩,
  ⟨1, 22884, [(7, 12), (1923, 7628), (1883, 11442)]⟩,
  ⟨1, 4096, [(283, 2048), (3530, 4096)]⟩,
  ⟨1, 3636648, [(2859, 3812), (954, 3816)]⟩,
  ⟨1, 3813, [(3813, 3813)]⟩,
  ⟨2, 22872, [(1, 3), (3812, 22872)]⟩,
  ⟨2, 4392576, [(864, 3456), (2592, 11439), (357, 15252)]⟩,
  ⟨2, 27718542492, [(953, 3812), (953, 3813), (1907, 29085564)]⟩,
  ⟨2, 4622179608, [(953, 3813), (954, 3816), (1906, 29070312)]⟩,
  ⟨2, 14542782, [(1906, 3813), (1907, 14542782)]⟩,
  ⟨2, 7628, [(1, 3814), (3812, 7628)]⟩,
  ⟨2, 11442, [(954, 3814), (2859, 11442)]⟩,
  ⟨2, 8785152, [(3072, 6912), (319, 11439), (422, 15252)]⟩,
  ⟨2, 7626, [(3813, 7626)]⟩,
  ⟨3, 45744, [(1, 4), (3812, 45744)]⟩,
  ⟨3, 22872, [(1, 6), (3812, 22872)]⟩,
  ⟨3, 43605468, [(1, 12), (953, 3813), (2859, 43605468)]⟩,
  ⟨3, 11165928192, [(918, 3456), (141, 3813), (212, 6912), (2542, 43616907)]⟩,
  ⟨3, 22878, [(1, 3813), (1904, 7626), (1908, 22878)]⟩,
  ⟨3, 22884, [(2, 7628), (3811, 11442)]⟩,
  ⟨3, 11439, [(3813, 11439)]⟩,
  ⟨4, 45744, [(1, 6), (3812, 45744)]⟩,
  ⟨4, 22872, [(1, 5718), (951, 7624), (2861, 22872)]⟩,
  ⟨4, 87210936, [(1906, 11439), (1906, 22872), (1, 22878)]⟩,
  ⟨4, 15252, [(3813, 15252)]⟩,
  ⟨6, 91488, [(1, 8), (3812, 91488)]⟩,
  ⟨6, 45744, [(3811, 22872), (2, 45744)]⟩,
  ⟨6, 22878, [(3813, 22878)]⟩,
  ⟨8, 91488, [(1, 12), (3812, 91488)]⟩,
  ⟨8, 45744, [(1905, 22872), (1908, 45744)]⟩,
  ⟨12, 182976, [(1, 16), (3812, 182976)]⟩,
  ⟨12, 91488, [(3811, 45744), (2, 91488)]⟩,
  ⟨16, 182976, [(1, 24), (3812, 182976)]⟩,
  ⟨16, 91488, [(1905, 45744), (1908, 91488)]⟩,
  ⟨24, 365952, [(1, 32), (3812, 365952)]⟩,
  ⟨24, 182976, [(3811, 91488), (2, 182976)]⟩,
  ⟨32, 365952, [(1, 48), (3812, 365952)]⟩,
  ⟨32, 182976, [(1905, 91488), (1908, 182976)]⟩,
  ⟨48, 731904, [(1, 64), (3812, 731904)]⟩,
  ⟨48, 365952, [(3811, 182976), (2, 365952)]⟩,
  ⟨64, 731904, [(1, 96), (3812, 731904)]⟩,
  ⟨64, 365952, [(1905, 182976), (1908, 365952)]⟩,
  ⟨96, 1463808, [(1, 128), (3812, 1463808)]⟩,
  ⟨96, 731904, [(3811, 365952), (2, 731904)]⟩,
  ⟨128, 1463808, [(1, 192), (3812, 1463808)]⟩,
  ⟨128, 731904, [(1905, 365952), (1908, 731904)]⟩,
  ⟨192, 2927616, [(1, 256), (3812, 2927616)]⟩,
  ⟨192, 1463808, [(3811, 731904), (2, 1463808)]⟩,
  ⟨256, 2927616, [(1, 384), (3812, 2927616)]⟩,
  ⟨256, 1463808, [(1905, 731904), (1908, 1463808)]⟩,
  ⟨384, 5855232, [(1, 512), (3812, 5855232)]⟩,
  ⟨384, 2927616, [(3811, 1463808), (2, 2927616)]⟩,
  ⟨512, 5855232, [(1, 768), (3812, 5855232)]⟩,
  ⟨512, 2927616, [(1905, 1463808), (1908, 2927616)]⟩,
  ⟨768, 11710464, [(1, 1024), (3812, 11710464)]⟩,
  ⟨768, 5855232, [(3811, 2927616), (2, 5855232)]⟩,
  ⟨1024, 11710464, [(1, 1536), (3812, 11710464)]⟩,
  ⟨1024, 5855232, [(1905, 2927616), (1908, 5855232)]⟩,
  ⟨1536, 23420928, [(1, 2048), (3812, 23420928)]⟩,
  ⟨1536, 11710464, [(3811, 5855232), (2, 11710464)]⟩,
  ⟨2048, 11710464, [(1905, 5855232), (1908, 11710464)]⟩,
  ⟨3072, 23420928, [(3811, 11710464), (2, 23420928)]⟩,
  ⟨3456, 13177728, [(3813, 13177728)]⟩,
  ⟨3812, 87210936, [(4, 22872), (8, 29070312), (3801, 43605468)]⟩,
  ⟨3814, 14542782, [(3813, 14542782)]⟩,
  ⟨4096, 23420928, [(1905, 11710464), (1908, 23420928)]⟩,
  ⟨6912, 26355456, [(3813, 26355456)]⟩,
  ⟨7626, 29085564, [(1, 14542782), (3812, 29085564)]⟩,
  ⟨11439, 43616907, [(3813, 43616907)]⟩
]

def tree : Tree := (.node 3 (.node 11439 (.leaf 21) (.node 43616907 (.node 22872 (.node 2 (.leaf 6) (.node 7626 (.node 6 (.leaf 16) (.node 22878 (.node 3813 (.leaf 19) (.node 1 (.node 5718 (.leaf 1) (.node 14542782 (.node 3814 (.leaf 65) (.node 7628 (.node 11442 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 91488 (.node 6 (.leaf 26) (.node 45744 (.node 4 (.leaf 15) (.node 22878 (.node 15252 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 182976 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 365952 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 731904 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1463808 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2927616 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5855232 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11710464 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23420928 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5718 (.leaf 1) (.node 3813 (.leaf 5) (.node 7624 (.node 2 (.leaf 0) (.node 14542782 (.node 7626 (.node 3814 (.leaf 65) (.node 7628 (.node 11442 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 45744 (.leaf 15) (.node 15252 (.leaf 25) (.node 6 (.node 22878 (.leaf 28) (.node 12 (.node 16 (.node 182976 (.leaf 31) (.node 24 (.node 32 (.node 365952 (.leaf 35) (.node 48 (.node 64 (.node 731904 (.leaf 39) (.node 96 (.node 128 (.node 1463808 (.leaf 43) (.node 192 (.node 256 (.node 2927616 (.leaf 47) (.node 384 (.node 512 (.node 5855232 (.leaf 51) (.node 768 (.node 1024 (.node 11710464 (.leaf 55) (.node 1536 (.node 2048 (.node 23420928 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3813 (.node 43605468 (.leaf 17) (.node 2 (.node 14542782 (.leaf 10) (.node 7626 (.leaf 14) (.node 3814 (.node 7628 (.leaf 11) (.node 11442 (.leaf 12) (.node 29085564 (.node 3812 (.leaf 8) (.node 3816 (.node 29070312 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7624 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 22878 (.node 15252 (.node 6 (.leaf 28) (.node 45744 (.node 1 (.node 5718 (.leaf 1) (.node 3813 (.leaf 5) (.node 7624 (.node 2 (.leaf 0) (.node 14542782 (.node 7626 (.node 3814 (.leaf 65) (.node 7628 (.node 11442 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3813 (.node 7626 (.leaf 19) (.node 2 (.node 14542782 (.leaf 10) (.node 3814 (.node 7628 (.leaf 11) (.node 11442 (.leaf 12) (.node 12 (.node 43605468 (.leaf 17) (.node 29085564 (.node 3812 (.leaf 8) (.node 3816 (.node 29070312 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 45744 (.node 4 (.leaf 15) (.node 22878 (.node 15252 (.node 6 (.leaf 28) (.node 91488 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 182976 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 365952 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 731904 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1463808 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2927616 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5855232 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11710464 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23420928 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5718 (.leaf 1) (.node 3813 (.leaf 5) (.node 7624 (.node 2 (.leaf 0) (.node 14542782 (.node 7626 (.node 3814 (.leaf 65) (.node 7628 (.node 11442 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11439 (.node 43616907 (.leaf 69) (.node 22872 (.node 8 (.node 45744 (.leaf 30) (.node 4 (.node 22878 (.leaf 24) (.node 15252 (.leaf 25) (.node 6 (.node 91488 (.leaf 26) (.node 12 (.node 16 (.node 182976 (.leaf 31) (.node 24 (.node 32 (.node 365952 (.leaf 35) (.node 48 (.node 64 (.node 731904 (.leaf 39) (.node 96 (.node 128 (.node 1463808 (.leaf 43) (.node 192 (.node 256 (.node 2927616 (.leaf 47) (.node 384 (.node 512 (.node 5855232 (.leaf 51) (.node 768 (.node 1024 (.node 11710464 (.leaf 55) (.node 1536 (.node 2048 (.node 23420928 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5718 (.node 3813 (.node 7624 (.leaf 23) (.node 2 (.node 14542782 (.leaf 10) (.node 7626 (.leaf 14) (.node 3814 (.node 7628 (.leaf 11) (.node 11442 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 91488 (.node 4 (.node 22878 (.leaf 24) (.node 15252 (.leaf 25) (.node 6 (.node 45744 (.leaf 22) (.node 1 (.node 3813 (.leaf 5) (.node 7626 (.node 2 (.leaf 14) (.node 14542782 (.node 3814 (.leaf 65) (.node 7628 (.node 11442 (.node 12 (.leaf 2) (.node 43605468 (.node 29085564 (.leaf 68) (.node 3812 (.node 3816 (.leaf 4) (.node 29070312 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5718 (.node 3813 (.node 7624 (.leaf 23) (.node 2 (.node 14542782 (.leaf 10) (.node 7626 (.leaf 14) (.node 3814 (.node 7628 (.leaf 11) (.node 11442 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 45744 (.node 15252 (.node 6 (.leaf 27) (.node 22878 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 182976 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 365952 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 731904 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1463808 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2927616 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5855232 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11710464 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23420928 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3813 (.leaf 5) (.node 43605468 (.node 2 (.node 7624 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 14542782 (.node 7626 (.node 3814 (.leaf 65) (.node 7628 (.node 11442 (.node 29085564 (.leaf 68) (.node 3812 (.node 3816 (.leaf 4) (.node 29070312 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 45744 (.leaf 27) (.node 4 (.node 22878 (.leaf 24) (.node 15252 (.leaf 25) (.node 12 (.node 16 (.node 182976 (.leaf 31) (.node 24 (.node 32 (.node 365952 (.leaf 35) (.node 48 (.node 64 (.node 731904 (.leaf 39) (.node 96 (.node 128 (.node 1463808 (.leaf 43) (.node 192 (.node 256 (.node 2927616 (.leaf 47) (.node 384 (.node 512 (.node 5855232 (.leaf 51) (.node 768 (.node 1024 (.node 11710464 (.leaf 55) (.node 1536 (.node 2048 (.node 23420928 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5718 (.node 3813 (.node 7624 (.leaf 23) (.node 2 (.node 14542782 (.leaf 10) (.node 7626 (.leaf 14) (.node 3814 (.node 7628 (.leaf 11) (.node 11442 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7626 (.leaf 14) (.node 6 (.node 22878 (.leaf 28) (.node 3813 (.node 1 (.leaf 5) (.node 5718 (.node 14542782 (.leaf 10) (.node 3814 (.node 7628 (.leaf 11) (.node 11442 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3813 43616907 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3813) = 43616907 -/
theorem f2 (N : ℕ) : Forces 3813 N ↔ 43616907 ≤ N := by
  have := iff_of_upper 3813 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3813
