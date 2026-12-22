import RecipRado.Lower

/-! Certificate for k = 3837: every 2-colouring of [1, 44167707] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3837

def cls : List Iden := [
  ⟨1, 7672, [(1, 2), (3836, 7672)]⟩,
  ⟨1, 5754, [(1, 3), (3836, 5754)]⟩,
  ⟨1, 23028, [(7, 12), (1935, 7676), (1895, 11514)]⟩,
  ⟨1, 4096, [(259, 2048), (3578, 4096)]⟩,
  ⟨1, 3682560, [(2877, 3836), (960, 3840)]⟩,
  ⟨1, 3837, [(3837, 3837)]⟩,
  ⟨2, 23016, [(1, 3), (3836, 23016)]⟩,
  ⟨2, 4420224, [(864, 3456), (2592, 11511), (381, 15348)]⟩,
  ⟨2, 28245246708, [(959, 3836), (959, 3837), (1919, 29452812)]⟩,
  ⟨2, 4709994240, [(959, 3837), (960, 3840), (1918, 29437464)]⟩,
  ⟨2, 14726406, [(1918, 3837), (1919, 14726406)]⟩,
  ⟨2, 7676, [(1, 3838), (3836, 7676)]⟩,
  ⟨2, 11514, [(960, 3838), (2877, 11514)]⟩,
  ⟨2, 8840448, [(3072, 6912), (263, 11511), (502, 15348)]⟩,
  ⟨2, 7674, [(3837, 7674)]⟩,
  ⟨3, 46032, [(1, 4), (3836, 46032)]⟩,
  ⟨3, 23016, [(1, 6), (3836, 23016)]⟩,
  ⟨3, 44156196, [(1, 12), (959, 3837), (2877, 44156196)]⟩,
  ⟨3, 11306932992, [(797, 3456), (284, 3837), (198, 6912), (2558, 44167707)]⟩,
  ⟨3, 23022, [(1, 3837), (1916, 7674), (1920, 23022)]⟩,
  ⟨3, 23028, [(2, 7676), (3835, 11514)]⟩,
  ⟨3, 11511, [(3837, 11511)]⟩,
  ⟨4, 46032, [(1, 6), (3836, 46032)]⟩,
  ⟨4, 23016, [(1, 5754), (957, 7672), (2879, 23016)]⟩,
  ⟨4, 88312392, [(1918, 11511), (1918, 23016), (1, 23022)]⟩,
  ⟨4, 15348, [(3837, 15348)]⟩,
  ⟨6, 92064, [(1, 8), (3836, 92064)]⟩,
  ⟨6, 46032, [(3835, 23016), (2, 46032)]⟩,
  ⟨6, 23022, [(3837, 23022)]⟩,
  ⟨8, 92064, [(1, 12), (3836, 92064)]⟩,
  ⟨8, 46032, [(1917, 23016), (1920, 46032)]⟩,
  ⟨12, 184128, [(1, 16), (3836, 184128)]⟩,
  ⟨12, 92064, [(3835, 46032), (2, 92064)]⟩,
  ⟨16, 184128, [(1, 24), (3836, 184128)]⟩,
  ⟨16, 92064, [(1917, 46032), (1920, 92064)]⟩,
  ⟨24, 368256, [(1, 32), (3836, 368256)]⟩,
  ⟨24, 184128, [(3835, 92064), (2, 184128)]⟩,
  ⟨32, 368256, [(1, 48), (3836, 368256)]⟩,
  ⟨32, 184128, [(1917, 92064), (1920, 184128)]⟩,
  ⟨48, 736512, [(1, 64), (3836, 736512)]⟩,
  ⟨48, 368256, [(3835, 184128), (2, 368256)]⟩,
  ⟨64, 736512, [(1, 96), (3836, 736512)]⟩,
  ⟨64, 368256, [(1917, 184128), (1920, 368256)]⟩,
  ⟨96, 1473024, [(1, 128), (3836, 1473024)]⟩,
  ⟨96, 736512, [(3835, 368256), (2, 736512)]⟩,
  ⟨128, 1473024, [(1, 192), (3836, 1473024)]⟩,
  ⟨128, 736512, [(1917, 368256), (1920, 736512)]⟩,
  ⟨192, 2946048, [(1, 256), (3836, 2946048)]⟩,
  ⟨192, 1473024, [(3835, 736512), (2, 1473024)]⟩,
  ⟨256, 2946048, [(1, 384), (3836, 2946048)]⟩,
  ⟨256, 1473024, [(1917, 736512), (1920, 1473024)]⟩,
  ⟨384, 5892096, [(1, 512), (3836, 5892096)]⟩,
  ⟨384, 2946048, [(3835, 1473024), (2, 2946048)]⟩,
  ⟨512, 5892096, [(1, 768), (3836, 5892096)]⟩,
  ⟨512, 2946048, [(1917, 1473024), (1920, 2946048)]⟩,
  ⟨768, 11784192, [(1, 1024), (3836, 11784192)]⟩,
  ⟨768, 5892096, [(3835, 2946048), (2, 5892096)]⟩,
  ⟨1024, 11784192, [(1, 1536), (3836, 11784192)]⟩,
  ⟨1024, 5892096, [(1917, 2946048), (1920, 5892096)]⟩,
  ⟨1536, 23568384, [(1, 2048), (3836, 23568384)]⟩,
  ⟨1536, 11784192, [(3835, 5892096), (2, 11784192)]⟩,
  ⟨2048, 11784192, [(1917, 5892096), (1920, 11784192)]⟩,
  ⟨3072, 23568384, [(3835, 11784192), (2, 23568384)]⟩,
  ⟨3456, 13260672, [(3837, 13260672)]⟩,
  ⟨3836, 88312392, [(4, 23016), (8, 29437464), (3825, 44156196)]⟩,
  ⟨3838, 14726406, [(3837, 14726406)]⟩,
  ⟨4096, 23568384, [(1917, 11784192), (1920, 23568384)]⟩,
  ⟨6912, 26521344, [(3837, 26521344)]⟩,
  ⟨7674, 29452812, [(1, 14726406), (3836, 29452812)]⟩,
  ⟨11511, 44167707, [(3837, 44167707)]⟩
]

def tree : Tree := (.node 3 (.node 11511 (.leaf 21) (.node 44167707 (.node 23016 (.node 2 (.leaf 6) (.node 7674 (.node 6 (.leaf 16) (.node 23022 (.node 3837 (.leaf 19) (.node 1 (.node 5754 (.leaf 1) (.node 14726406 (.node 3838 (.leaf 65) (.node 7676 (.node 11514 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 92064 (.node 6 (.leaf 26) (.node 46032 (.node 4 (.leaf 15) (.node 23022 (.node 15348 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 184128 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 368256 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 736512 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1473024 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2946048 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5892096 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11784192 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23568384 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5754 (.leaf 1) (.node 3837 (.leaf 5) (.node 7672 (.node 2 (.leaf 0) (.node 14726406 (.node 7674 (.node 3838 (.leaf 65) (.node 7676 (.node 11514 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 46032 (.leaf 15) (.node 15348 (.leaf 25) (.node 6 (.node 23022 (.leaf 28) (.node 12 (.node 16 (.node 184128 (.leaf 31) (.node 24 (.node 32 (.node 368256 (.leaf 35) (.node 48 (.node 64 (.node 736512 (.leaf 39) (.node 96 (.node 128 (.node 1473024 (.leaf 43) (.node 192 (.node 256 (.node 2946048 (.leaf 47) (.node 384 (.node 512 (.node 5892096 (.leaf 51) (.node 768 (.node 1024 (.node 11784192 (.leaf 55) (.node 1536 (.node 2048 (.node 23568384 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3837 (.node 44156196 (.leaf 17) (.node 2 (.node 14726406 (.leaf 10) (.node 7674 (.leaf 14) (.node 3838 (.node 7676 (.leaf 11) (.node 11514 (.leaf 12) (.node 29452812 (.node 3836 (.leaf 8) (.node 3840 (.node 29437464 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7672 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 23022 (.node 15348 (.node 6 (.leaf 28) (.node 46032 (.node 1 (.node 5754 (.leaf 1) (.node 3837 (.leaf 5) (.node 7672 (.node 2 (.leaf 0) (.node 14726406 (.node 7674 (.node 3838 (.leaf 65) (.node 7676 (.node 11514 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3837 (.node 7674 (.leaf 19) (.node 2 (.node 14726406 (.leaf 10) (.node 3838 (.node 7676 (.leaf 11) (.node 11514 (.leaf 12) (.node 12 (.node 44156196 (.leaf 17) (.node 29452812 (.node 3836 (.leaf 8) (.node 3840 (.node 29437464 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 46032 (.node 4 (.leaf 15) (.node 23022 (.node 15348 (.node 6 (.leaf 28) (.node 92064 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 184128 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 368256 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 736512 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1473024 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2946048 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5892096 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11784192 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23568384 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5754 (.leaf 1) (.node 3837 (.leaf 5) (.node 7672 (.node 2 (.leaf 0) (.node 14726406 (.node 7674 (.node 3838 (.leaf 65) (.node 7676 (.node 11514 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11511 (.node 44167707 (.leaf 69) (.node 23016 (.node 8 (.node 46032 (.leaf 30) (.node 4 (.node 23022 (.leaf 24) (.node 15348 (.leaf 25) (.node 6 (.node 92064 (.leaf 26) (.node 12 (.node 16 (.node 184128 (.leaf 31) (.node 24 (.node 32 (.node 368256 (.leaf 35) (.node 48 (.node 64 (.node 736512 (.leaf 39) (.node 96 (.node 128 (.node 1473024 (.leaf 43) (.node 192 (.node 256 (.node 2946048 (.leaf 47) (.node 384 (.node 512 (.node 5892096 (.leaf 51) (.node 768 (.node 1024 (.node 11784192 (.leaf 55) (.node 1536 (.node 2048 (.node 23568384 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5754 (.node 3837 (.node 7672 (.leaf 23) (.node 2 (.node 14726406 (.leaf 10) (.node 7674 (.leaf 14) (.node 3838 (.node 7676 (.leaf 11) (.node 11514 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 92064 (.node 4 (.node 23022 (.leaf 24) (.node 15348 (.leaf 25) (.node 6 (.node 46032 (.leaf 22) (.node 1 (.node 3837 (.leaf 5) (.node 7674 (.node 2 (.leaf 14) (.node 14726406 (.node 3838 (.leaf 65) (.node 7676 (.node 11514 (.node 12 (.leaf 2) (.node 44156196 (.node 29452812 (.leaf 68) (.node 3836 (.node 3840 (.leaf 4) (.node 29437464 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5754 (.node 3837 (.node 7672 (.leaf 23) (.node 2 (.node 14726406 (.leaf 10) (.node 7674 (.leaf 14) (.node 3838 (.node 7676 (.leaf 11) (.node 11514 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 46032 (.node 15348 (.node 6 (.leaf 27) (.node 23022 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 184128 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 368256 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 736512 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1473024 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2946048 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5892096 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11784192 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23568384 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3837 (.leaf 5) (.node 44156196 (.node 2 (.node 7672 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 14726406 (.node 7674 (.node 3838 (.leaf 65) (.node 7676 (.node 11514 (.node 29452812 (.leaf 68) (.node 3836 (.node 3840 (.leaf 4) (.node 29437464 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 46032 (.leaf 27) (.node 4 (.node 23022 (.leaf 24) (.node 15348 (.leaf 25) (.node 12 (.node 16 (.node 184128 (.leaf 31) (.node 24 (.node 32 (.node 368256 (.leaf 35) (.node 48 (.node 64 (.node 736512 (.leaf 39) (.node 96 (.node 128 (.node 1473024 (.leaf 43) (.node 192 (.node 256 (.node 2946048 (.leaf 47) (.node 384 (.node 512 (.node 5892096 (.leaf 51) (.node 768 (.node 1024 (.node 11784192 (.leaf 55) (.node 1536 (.node 2048 (.node 23568384 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5754 (.node 3837 (.node 7672 (.leaf 23) (.node 2 (.node 14726406 (.leaf 10) (.node 7674 (.leaf 14) (.node 3838 (.node 7676 (.leaf 11) (.node 11514 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7674 (.leaf 14) (.node 6 (.node 23022 (.leaf 28) (.node 3837 (.node 1 (.leaf 5) (.node 5754 (.node 14726406 (.leaf 10) (.node 3838 (.node 7676 (.leaf 11) (.node 11514 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3837 44167707 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3837) = 44167707 -/
theorem f2 (N : ℕ) : Forces 3837 N ↔ 44167707 ≤ N := by
  have := iff_of_upper 3837 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3837
