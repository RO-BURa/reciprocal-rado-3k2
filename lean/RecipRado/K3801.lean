import RecipRado.Lower

/-! Certificate for k = 3801: every 2-colouring of [1, 43342803] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3801

def cls : List Iden := [
  ⟨1, 7600, [(1, 2), (3800, 7600)]⟩,
  ⟨1, 5700, [(1, 3), (3800, 5700)]⟩,
  ⟨1, 22812, [(7, 12), (1917, 7604), (1877, 11406)]⟩,
  ⟨1, 4096, [(295, 2048), (3506, 4096)]⟩,
  ⟨1, 3613800, [(2850, 3800), (951, 3804)]⟩,
  ⟨1, 3801, [(3801, 3801)]⟩,
  ⟨2, 22800, [(1, 3), (3800, 22800)]⟩,
  ⟨2, 4378752, [(864, 3456), (2592, 11403), (345, 15204)]⟩,
  ⟨2, 27457663800, [(950, 3800), (950, 3801), (1901, 28902804)]⟩,
  ⟨2, 9157369200, [(950, 3801), (951, 3804), (1900, 28887600)]⟩,
  ⟨2, 14451402, [(1900, 3801), (1901, 14451402)]⟩,
  ⟨2, 7604, [(1, 3802), (3800, 7604)]⟩,
  ⟨2, 11406, [(951, 3802), (2850, 11406)]⟩,
  ⟨2, 8757504, [(3072, 6912), (347, 11403), (382, 15204)]⟩,
  ⟨2, 7602, [(3801, 7602)]⟩,
  ⟨3, 45600, [(1, 4), (3800, 45600)]⟩,
  ⟨3, 22800, [(1, 6), (3800, 22800)]⟩,
  ⟨3, 43331400, [(1, 12), (950, 3801), (2850, 43331400)]⟩,
  ⟨3, 11095757568, [(115, 3456), (1126, 3801), (26, 6912), (2534, 43342803)]⟩,
  ⟨3, 22806, [(1, 3801), (1898, 7602), (1902, 22806)]⟩,
  ⟨3, 22812, [(2, 7604), (3799, 11406)]⟩,
  ⟨3, 11403, [(3801, 11403)]⟩,
  ⟨4, 45600, [(1, 6), (3800, 45600)]⟩,
  ⟨4, 22800, [(1, 5700), (948, 7600), (2852, 22800)]⟩,
  ⟨4, 86662800, [(1900, 11403), (1900, 22800), (1, 22806)]⟩,
  ⟨4, 15204, [(3801, 15204)]⟩,
  ⟨6, 91200, [(1, 8), (3800, 91200)]⟩,
  ⟨6, 45600, [(3799, 22800), (2, 45600)]⟩,
  ⟨6, 22806, [(3801, 22806)]⟩,
  ⟨8, 91200, [(1, 12), (3800, 91200)]⟩,
  ⟨8, 45600, [(1899, 22800), (1902, 45600)]⟩,
  ⟨12, 182400, [(1, 16), (3800, 182400)]⟩,
  ⟨12, 91200, [(3799, 45600), (2, 91200)]⟩,
  ⟨16, 182400, [(1, 24), (3800, 182400)]⟩,
  ⟨16, 91200, [(1899, 45600), (1902, 91200)]⟩,
  ⟨24, 364800, [(1, 32), (3800, 364800)]⟩,
  ⟨24, 182400, [(3799, 91200), (2, 182400)]⟩,
  ⟨32, 364800, [(1, 48), (3800, 364800)]⟩,
  ⟨32, 182400, [(1899, 91200), (1902, 182400)]⟩,
  ⟨48, 729600, [(1, 64), (3800, 729600)]⟩,
  ⟨48, 364800, [(3799, 182400), (2, 364800)]⟩,
  ⟨64, 729600, [(1, 96), (3800, 729600)]⟩,
  ⟨64, 364800, [(1899, 182400), (1902, 364800)]⟩,
  ⟨96, 1459200, [(1, 128), (3800, 1459200)]⟩,
  ⟨96, 729600, [(3799, 364800), (2, 729600)]⟩,
  ⟨128, 1459200, [(1, 192), (3800, 1459200)]⟩,
  ⟨128, 729600, [(1899, 364800), (1902, 729600)]⟩,
  ⟨192, 2918400, [(1, 256), (3800, 2918400)]⟩,
  ⟨192, 1459200, [(3799, 729600), (2, 1459200)]⟩,
  ⟨256, 2918400, [(1, 384), (3800, 2918400)]⟩,
  ⟨256, 1459200, [(1899, 729600), (1902, 1459200)]⟩,
  ⟨384, 5836800, [(1, 512), (3800, 5836800)]⟩,
  ⟨384, 2918400, [(3799, 1459200), (2, 2918400)]⟩,
  ⟨512, 5836800, [(1, 768), (3800, 5836800)]⟩,
  ⟨512, 2918400, [(1899, 1459200), (1902, 2918400)]⟩,
  ⟨768, 11673600, [(1, 1024), (3800, 11673600)]⟩,
  ⟨768, 5836800, [(3799, 2918400), (2, 5836800)]⟩,
  ⟨1024, 11673600, [(1, 1536), (3800, 11673600)]⟩,
  ⟨1024, 5836800, [(1899, 2918400), (1902, 5836800)]⟩,
  ⟨1536, 23347200, [(1, 2048), (3800, 23347200)]⟩,
  ⟨1536, 11673600, [(3799, 5836800), (2, 11673600)]⟩,
  ⟨2048, 11673600, [(1899, 5836800), (1902, 11673600)]⟩,
  ⟨3072, 23347200, [(3799, 11673600), (2, 23347200)]⟩,
  ⟨3456, 13136256, [(3801, 13136256)]⟩,
  ⟨3800, 86662800, [(4, 22800), (8, 28887600), (3789, 43331400)]⟩,
  ⟨3802, 14451402, [(3801, 14451402)]⟩,
  ⟨4096, 23347200, [(1899, 11673600), (1902, 23347200)]⟩,
  ⟨6912, 26272512, [(3801, 26272512)]⟩,
  ⟨7602, 28902804, [(1, 14451402), (3800, 28902804)]⟩,
  ⟨11403, 43342803, [(3801, 43342803)]⟩
]

def tree : Tree := (.node 3 (.node 11403 (.leaf 21) (.node 43342803 (.node 22800 (.node 2 (.leaf 6) (.node 7602 (.node 6 (.leaf 16) (.node 22806 (.node 3801 (.leaf 19) (.node 1 (.node 5700 (.leaf 1) (.node 14451402 (.node 3802 (.leaf 65) (.node 7604 (.node 11406 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 91200 (.node 6 (.leaf 26) (.node 45600 (.node 4 (.leaf 15) (.node 22806 (.node 15204 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 182400 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 364800 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 729600 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1459200 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2918400 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5836800 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11673600 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23347200 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5700 (.leaf 1) (.node 3801 (.leaf 5) (.node 7600 (.node 2 (.leaf 0) (.node 14451402 (.node 7602 (.node 3802 (.leaf 65) (.node 7604 (.node 11406 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 45600 (.leaf 15) (.node 15204 (.leaf 25) (.node 6 (.node 22806 (.leaf 28) (.node 12 (.node 16 (.node 182400 (.leaf 31) (.node 24 (.node 32 (.node 364800 (.leaf 35) (.node 48 (.node 64 (.node 729600 (.leaf 39) (.node 96 (.node 128 (.node 1459200 (.leaf 43) (.node 192 (.node 256 (.node 2918400 (.leaf 47) (.node 384 (.node 512 (.node 5836800 (.leaf 51) (.node 768 (.node 1024 (.node 11673600 (.leaf 55) (.node 1536 (.node 2048 (.node 23347200 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3801 (.node 43331400 (.leaf 17) (.node 2 (.node 14451402 (.leaf 10) (.node 7602 (.leaf 14) (.node 3802 (.node 7604 (.leaf 11) (.node 11406 (.leaf 12) (.node 28902804 (.node 3800 (.leaf 8) (.node 3804 (.node 28887600 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7600 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 22806 (.node 15204 (.node 6 (.leaf 28) (.node 45600 (.node 1 (.node 5700 (.leaf 1) (.node 3801 (.leaf 5) (.node 7600 (.node 2 (.leaf 0) (.node 14451402 (.node 7602 (.node 3802 (.leaf 65) (.node 7604 (.node 11406 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3801 (.node 7602 (.leaf 19) (.node 2 (.node 14451402 (.leaf 10) (.node 3802 (.node 7604 (.leaf 11) (.node 11406 (.leaf 12) (.node 12 (.node 43331400 (.leaf 17) (.node 28902804 (.node 3800 (.leaf 8) (.node 3804 (.node 28887600 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 45600 (.node 4 (.leaf 15) (.node 22806 (.node 15204 (.node 6 (.leaf 28) (.node 91200 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 182400 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 364800 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 729600 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1459200 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2918400 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5836800 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11673600 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23347200 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5700 (.leaf 1) (.node 3801 (.leaf 5) (.node 7600 (.node 2 (.leaf 0) (.node 14451402 (.node 7602 (.node 3802 (.leaf 65) (.node 7604 (.node 11406 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11403 (.node 43342803 (.leaf 69) (.node 22800 (.node 8 (.node 45600 (.leaf 30) (.node 4 (.node 22806 (.leaf 24) (.node 15204 (.leaf 25) (.node 6 (.node 91200 (.leaf 26) (.node 12 (.node 16 (.node 182400 (.leaf 31) (.node 24 (.node 32 (.node 364800 (.leaf 35) (.node 48 (.node 64 (.node 729600 (.leaf 39) (.node 96 (.node 128 (.node 1459200 (.leaf 43) (.node 192 (.node 256 (.node 2918400 (.leaf 47) (.node 384 (.node 512 (.node 5836800 (.leaf 51) (.node 768 (.node 1024 (.node 11673600 (.leaf 55) (.node 1536 (.node 2048 (.node 23347200 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5700 (.node 3801 (.node 7600 (.leaf 23) (.node 2 (.node 14451402 (.leaf 10) (.node 7602 (.leaf 14) (.node 3802 (.node 7604 (.leaf 11) (.node 11406 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 91200 (.node 4 (.node 22806 (.leaf 24) (.node 15204 (.leaf 25) (.node 6 (.node 45600 (.leaf 22) (.node 1 (.node 3801 (.leaf 5) (.node 7602 (.node 2 (.leaf 14) (.node 14451402 (.node 3802 (.leaf 65) (.node 7604 (.node 11406 (.node 12 (.leaf 2) (.node 43331400 (.node 28902804 (.leaf 68) (.node 3800 (.node 3804 (.leaf 4) (.node 28887600 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5700 (.node 3801 (.node 7600 (.leaf 23) (.node 2 (.node 14451402 (.leaf 10) (.node 7602 (.leaf 14) (.node 3802 (.node 7604 (.leaf 11) (.node 11406 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 45600 (.node 15204 (.node 6 (.leaf 27) (.node 22806 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 182400 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 364800 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 729600 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1459200 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2918400 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5836800 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11673600 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23347200 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3801 (.leaf 5) (.node 43331400 (.node 2 (.node 7600 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 14451402 (.node 7602 (.node 3802 (.leaf 65) (.node 7604 (.node 11406 (.node 28902804 (.leaf 68) (.node 3800 (.node 3804 (.leaf 4) (.node 28887600 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 45600 (.leaf 27) (.node 4 (.node 22806 (.leaf 24) (.node 15204 (.leaf 25) (.node 12 (.node 16 (.node 182400 (.leaf 31) (.node 24 (.node 32 (.node 364800 (.leaf 35) (.node 48 (.node 64 (.node 729600 (.leaf 39) (.node 96 (.node 128 (.node 1459200 (.leaf 43) (.node 192 (.node 256 (.node 2918400 (.leaf 47) (.node 384 (.node 512 (.node 5836800 (.leaf 51) (.node 768 (.node 1024 (.node 11673600 (.leaf 55) (.node 1536 (.node 2048 (.node 23347200 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5700 (.node 3801 (.node 7600 (.leaf 23) (.node 2 (.node 14451402 (.leaf 10) (.node 7602 (.leaf 14) (.node 3802 (.node 7604 (.leaf 11) (.node 11406 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7602 (.leaf 14) (.node 6 (.node 22806 (.leaf 28) (.node 3801 (.node 1 (.leaf 5) (.node 5700 (.node 14451402 (.leaf 10) (.node 3802 (.node 7604 (.leaf 11) (.node 11406 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3801 43342803 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3801) = 43342803 -/
theorem f2 (N : ℕ) : Forces 3801 N ↔ 43342803 ≤ N := by
  have := iff_of_upper 3801 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3801
