import RecipRado.Lower

/-! Certificate for k = 969: every 2-colouring of [1, 2816883] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K969

def cls : List Iden := [
  ⟨1, 1936, [(1, 2), (968, 1936)]⟩,
  ⟨1, 1452, [(1, 3), (968, 1452)]⟩,
  ⟨1, 5820, [(7, 12), (501, 1940), (461, 2910)]⟩,
  ⟨1, 1024, [(55, 512), (914, 1024)]⟩,
  ⟨1, 235224, [(726, 968), (243, 972)]⟩,
  ⟨1, 969, [(969, 969)]⟩,
  ⟨2, 5808, [(1, 3), (968, 5808)]⟩,
  ⟨2, 279072, [(216, 864), (648, 2907), (105, 3876)]⟩,
  ⟨2, 454926120, [(242, 968), (242, 969), (485, 1879860)]⟩,
  ⟨2, 151954704, [(242, 969), (243, 972), (484, 1875984)]⟩,
  ⟨2, 939930, [(484, 969), (485, 939930)]⟩,
  ⟨2, 1940, [(1, 970), (968, 1940)]⟩,
  ⟨2, 2910, [(243, 970), (726, 2910)]⟩,
  ⟨2, 558144, [(720, 1728), (222, 2907), (27, 3876)]⟩,
  ⟨2, 1938, [(969, 1938)]⟩,
  ⟨3, 11616, [(1, 4), (968, 11616)]⟩,
  ⟨3, 5808, [(1, 6), (968, 5808)]⟩,
  ⟨3, 2813976, [(1, 12), (242, 969), (726, 2813976)]⟩,
  ⟨3, 180280512, [(56, 864), (251, 969), (16, 1728), (646, 2816883)]⟩,
  ⟨3, 5814, [(1, 969), (482, 1938), (486, 5814)]⟩,
  ⟨3, 5820, [(2, 1940), (967, 2910)]⟩,
  ⟨3, 2907, [(969, 2907)]⟩,
  ⟨4, 11616, [(1, 6), (968, 11616)]⟩,
  ⟨4, 5808, [(1, 1452), (240, 1936), (728, 5808)]⟩,
  ⟨4, 5627952, [(484, 2907), (484, 5808), (1, 5814)]⟩,
  ⟨4, 3876, [(969, 3876)]⟩,
  ⟨6, 23232, [(1, 8), (968, 23232)]⟩,
  ⟨6, 11616, [(967, 5808), (2, 11616)]⟩,
  ⟨6, 5814, [(969, 5814)]⟩,
  ⟨8, 23232, [(1, 12), (968, 23232)]⟩,
  ⟨8, 11616, [(483, 5808), (486, 11616)]⟩,
  ⟨12, 46464, [(1, 16), (968, 46464)]⟩,
  ⟨12, 23232, [(967, 11616), (2, 23232)]⟩,
  ⟨16, 46464, [(1, 24), (968, 46464)]⟩,
  ⟨16, 23232, [(483, 11616), (486, 23232)]⟩,
  ⟨24, 92928, [(1, 32), (968, 92928)]⟩,
  ⟨24, 46464, [(967, 23232), (2, 46464)]⟩,
  ⟨32, 92928, [(1, 48), (968, 92928)]⟩,
  ⟨32, 46464, [(483, 23232), (486, 46464)]⟩,
  ⟨48, 185856, [(1, 64), (968, 185856)]⟩,
  ⟨48, 92928, [(967, 46464), (2, 92928)]⟩,
  ⟨64, 185856, [(1, 96), (968, 185856)]⟩,
  ⟨64, 92928, [(483, 46464), (486, 92928)]⟩,
  ⟨96, 371712, [(1, 128), (968, 371712)]⟩,
  ⟨96, 185856, [(967, 92928), (2, 185856)]⟩,
  ⟨128, 371712, [(1, 192), (968, 371712)]⟩,
  ⟨128, 185856, [(483, 92928), (486, 185856)]⟩,
  ⟨192, 743424, [(1, 256), (968, 743424)]⟩,
  ⟨192, 371712, [(967, 185856), (2, 371712)]⟩,
  ⟨256, 743424, [(1, 384), (968, 743424)]⟩,
  ⟨256, 371712, [(483, 185856), (486, 371712)]⟩,
  ⟨384, 1486848, [(1, 512), (968, 1486848)]⟩,
  ⟨384, 743424, [(967, 371712), (2, 743424)]⟩,
  ⟨512, 743424, [(483, 371712), (486, 743424)]⟩,
  ⟨768, 1486848, [(967, 743424), (2, 1486848)]⟩,
  ⟨864, 837216, [(969, 837216)]⟩,
  ⟨968, 5627952, [(4, 5808), (8, 1875984), (957, 2813976)]⟩,
  ⟨970, 939930, [(969, 939930)]⟩,
  ⟨1024, 1486848, [(483, 743424), (486, 1486848)]⟩,
  ⟨1728, 1674432, [(969, 1674432)]⟩,
  ⟨1938, 1879860, [(1, 939930), (968, 1879860)]⟩,
  ⟨2907, 2816883, [(969, 2816883)]⟩
]

def tree : Tree := (.node 3 (.node 2907 (.leaf 21) (.node 2816883 (.node 5808 (.node 2 (.leaf 6) (.node 1938 (.node 6 (.leaf 16) (.node 5814 (.node 969 (.leaf 19) (.node 1 (.node 1452 (.leaf 1) (.node 939930 (.node 970 (.leaf 57) (.node 1940 (.node 2910 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 23232 (.node 6 (.leaf 26) (.node 11616 (.node 4 (.leaf 15) (.node 5814 (.node 3876 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 46464 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 92928 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 185856 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 371712 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 743424 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1486848 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 1452 (.leaf 1) (.node 969 (.leaf 5) (.node 1936 (.node 2 (.leaf 0) (.node 939930 (.node 1938 (.node 970 (.leaf 57) (.node 1940 (.node 2910 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 11616 (.leaf 15) (.node 3876 (.leaf 25) (.node 6 (.node 5814 (.leaf 28) (.node 12 (.node 16 (.node 46464 (.leaf 31) (.node 24 (.node 32 (.node 92928 (.leaf 35) (.node 48 (.node 64 (.node 185856 (.leaf 39) (.node 96 (.node 128 (.node 371712 (.leaf 43) (.node 192 (.node 256 (.node 743424 (.leaf 47) (.node 384 (.node 512 (.node 1486848 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 969 (.node 2813976 (.leaf 17) (.node 2 (.node 939930 (.leaf 10) (.node 1938 (.leaf 14) (.node 970 (.node 1940 (.leaf 11) (.node 2910 (.leaf 12) (.node 1879860 (.node 968 (.leaf 8) (.node 972 (.node 1875984 (.leaf 9) (.leaf 56)) (.leaf 4))) (.leaf 60)))) (.leaf 57)))) (.node 1936 (.node 864 (.node 1728 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 5814 (.node 3876 (.node 6 (.leaf 28) (.node 11616 (.node 1 (.node 1452 (.leaf 1) (.node 969 (.leaf 5) (.node 1936 (.node 2 (.leaf 0) (.node 939930 (.node 1938 (.node 970 (.leaf 57) (.node 1940 (.node 2910 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 969 (.node 1938 (.leaf 19) (.node 2 (.node 939930 (.leaf 10) (.node 970 (.node 1940 (.leaf 11) (.node 2910 (.leaf 12) (.node 12 (.node 2813976 (.leaf 17) (.node 1879860 (.node 968 (.leaf 8) (.node 972 (.node 1875984 (.leaf 9) (.leaf 56)) (.leaf 4))) (.leaf 60))) (.leaf 2)))) (.leaf 57))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 11616 (.node 4 (.leaf 15) (.node 5814 (.node 3876 (.node 6 (.leaf 28) (.node 23232 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 46464 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 92928 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 185856 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 371712 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 743424 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1486848 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 1452 (.leaf 1) (.node 969 (.leaf 5) (.node 1936 (.node 2 (.leaf 0) (.node 939930 (.node 1938 (.node 970 (.leaf 57) (.node 1940 (.node 2910 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 61))) (.node 2907 (.node 2816883 (.leaf 61) (.node 5808 (.node 8 (.node 11616 (.leaf 30) (.node 4 (.node 5814 (.leaf 24) (.node 3876 (.leaf 25) (.node 6 (.node 23232 (.leaf 26) (.node 12 (.node 16 (.node 46464 (.leaf 31) (.node 24 (.node 32 (.node 92928 (.leaf 35) (.node 48 (.node 64 (.node 185856 (.leaf 39) (.node 96 (.node 128 (.node 371712 (.leaf 43) (.node 192 (.node 256 (.node 743424 (.leaf 47) (.node 384 (.node 512 (.node 1486848 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 1452 (.node 969 (.node 1936 (.leaf 23) (.node 2 (.node 939930 (.leaf 10) (.node 1938 (.leaf 14) (.node 970 (.node 1940 (.leaf 11) (.node 2910 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 23232 (.node 4 (.node 5814 (.leaf 24) (.node 3876 (.leaf 25) (.node 6 (.node 11616 (.leaf 22) (.node 1 (.node 969 (.leaf 5) (.node 1938 (.node 2 (.leaf 14) (.node 939930 (.node 970 (.leaf 57) (.node 1940 (.node 2910 (.node 12 (.leaf 2) (.node 2813976 (.node 1879860 (.leaf 60) (.node 968 (.node 972 (.leaf 4) (.node 1875984 (.leaf 56) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 1452 (.node 969 (.node 1936 (.leaf 23) (.node 2 (.node 939930 (.leaf 10) (.node 1938 (.leaf 14) (.node 970 (.node 1940 (.leaf 11) (.node 2910 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 11616 (.node 3876 (.node 6 (.leaf 27) (.node 5814 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 46464 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 92928 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 185856 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 371712 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 743424 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1486848 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 969 (.leaf 5) (.node 2813976 (.node 2 (.node 1936 (.leaf 0) (.node 864 (.leaf 7) (.node 1728 (.leaf 13) (.leaf 18)))) (.node 939930 (.node 1938 (.node 970 (.leaf 57) (.node 1940 (.node 2910 (.node 1879860 (.leaf 60) (.node 968 (.node 972 (.leaf 4) (.node 1875984 (.leaf 56) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 11616 (.leaf 27) (.node 4 (.node 5814 (.leaf 24) (.node 3876 (.leaf 25) (.node 12 (.node 16 (.node 46464 (.leaf 31) (.node 24 (.node 32 (.node 92928 (.leaf 35) (.node 48 (.node 64 (.node 185856 (.leaf 39) (.node 96 (.node 128 (.node 371712 (.leaf 43) (.node 192 (.node 256 (.node 743424 (.leaf 47) (.node 384 (.node 512 (.node 1486848 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 1452 (.node 969 (.node 1936 (.leaf 23) (.node 2 (.node 939930 (.leaf 10) (.node 1938 (.leaf 14) (.node 970 (.node 1940 (.leaf 11) (.node 2910 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 1938 (.leaf 14) (.node 6 (.node 5814 (.leaf 28) (.node 969 (.node 1 (.leaf 5) (.node 1452 (.node 939930 (.leaf 10) (.node 970 (.node 1940 (.leaf 11) (.node 2910 (.leaf 12) (.leaf 20))) (.leaf 57))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 969 2816883 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(969) = 2816883 -/
theorem f2 (N : ℕ) : Forces 969 N ↔ 2816883 ≤ N := by
  have := iff_of_upper 969 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K969
