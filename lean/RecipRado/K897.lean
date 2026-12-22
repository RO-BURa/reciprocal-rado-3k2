import RecipRado.Lower

/-! Certificate for k = 897: every 2-colouring of [1, 2413827] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K897

def cls : List Iden := [
  ⟨1, 1792, [(1, 2), (896, 1792)]⟩,
  ⟨1, 1344, [(1, 3), (896, 1344)]⟩,
  ⟨1, 5388, [(7, 12), (465, 1796), (425, 2694)]⟩,
  ⟨1, 1024, [(127, 512), (770, 1024)]⟩,
  ⟨1, 201600, [(672, 896), (225, 900)]⟩,
  ⟨1, 897, [(897, 897)]⟩,
  ⟨2, 5376, [(1, 3), (896, 5376)]⟩,
  ⟨2, 258336, [(216, 864), (648, 2691), (33, 3588)]⟩,
  ⟨2, 360866688, [(224, 896), (224, 897), (449, 1611012)]⟩,
  ⟨2, 120556800, [(224, 897), (225, 900), (448, 1607424)]⟩,
  ⟨2, 805506, [(448, 897), (449, 805506)]⟩,
  ⟨2, 1796, [(1, 898), (896, 1796)]⟩,
  ⟨2, 2694, [(225, 898), (672, 2694)]⟩,
  ⟨2, 516672, [(816, 1728), (56, 2691), (25, 3588)]⟩,
  ⟨2, 1794, [(897, 1794)]⟩,
  ⟨3, 10752, [(1, 4), (896, 10752)]⟩,
  ⟨3, 5376, [(1, 6), (896, 5376)]⟩,
  ⟨3, 2411136, [(1, 12), (224, 897), (672, 2411136)]⟩,
  ⟨3, 154484928, [(246, 864), (33, 897), (20, 1728), (598, 2413827)]⟩,
  ⟨3, 5382, [(1, 897), (446, 1794), (450, 5382)]⟩,
  ⟨3, 5388, [(2, 1796), (895, 2694)]⟩,
  ⟨3, 2691, [(897, 2691)]⟩,
  ⟨4, 10752, [(1, 6), (896, 10752)]⟩,
  ⟨4, 5376, [(1, 1344), (222, 1792), (674, 5376)]⟩,
  ⟨4, 4822272, [(448, 2691), (448, 5376), (1, 5382)]⟩,
  ⟨4, 3588, [(897, 3588)]⟩,
  ⟨6, 21504, [(1, 8), (896, 21504)]⟩,
  ⟨6, 10752, [(895, 5376), (2, 10752)]⟩,
  ⟨6, 5382, [(897, 5382)]⟩,
  ⟨8, 21504, [(1, 12), (896, 21504)]⟩,
  ⟨8, 10752, [(447, 5376), (450, 10752)]⟩,
  ⟨12, 43008, [(1, 16), (896, 43008)]⟩,
  ⟨12, 21504, [(895, 10752), (2, 21504)]⟩,
  ⟨16, 43008, [(1, 24), (896, 43008)]⟩,
  ⟨16, 21504, [(447, 10752), (450, 21504)]⟩,
  ⟨24, 86016, [(1, 32), (896, 86016)]⟩,
  ⟨24, 43008, [(895, 21504), (2, 43008)]⟩,
  ⟨32, 86016, [(1, 48), (896, 86016)]⟩,
  ⟨32, 43008, [(447, 21504), (450, 43008)]⟩,
  ⟨48, 172032, [(1, 64), (896, 172032)]⟩,
  ⟨48, 86016, [(895, 43008), (2, 86016)]⟩,
  ⟨64, 172032, [(1, 96), (896, 172032)]⟩,
  ⟨64, 86016, [(447, 43008), (450, 86016)]⟩,
  ⟨96, 344064, [(1, 128), (896, 344064)]⟩,
  ⟨96, 172032, [(895, 86016), (2, 172032)]⟩,
  ⟨128, 344064, [(1, 192), (896, 344064)]⟩,
  ⟨128, 172032, [(447, 86016), (450, 172032)]⟩,
  ⟨192, 688128, [(1, 256), (896, 688128)]⟩,
  ⟨192, 344064, [(895, 172032), (2, 344064)]⟩,
  ⟨256, 688128, [(1, 384), (896, 688128)]⟩,
  ⟨256, 344064, [(447, 172032), (450, 344064)]⟩,
  ⟨384, 1376256, [(1, 512), (896, 1376256)]⟩,
  ⟨384, 688128, [(895, 344064), (2, 688128)]⟩,
  ⟨512, 688128, [(447, 344064), (450, 688128)]⟩,
  ⟨768, 1376256, [(895, 688128), (2, 1376256)]⟩,
  ⟨864, 775008, [(897, 775008)]⟩,
  ⟨896, 4822272, [(4, 5376), (8, 1607424), (885, 2411136)]⟩,
  ⟨898, 805506, [(897, 805506)]⟩,
  ⟨1024, 1376256, [(447, 688128), (450, 1376256)]⟩,
  ⟨1728, 1550016, [(897, 1550016)]⟩,
  ⟨1794, 1611012, [(1, 805506), (896, 1611012)]⟩,
  ⟨2691, 2413827, [(897, 2413827)]⟩
]

def tree : Tree := (.node 3 (.node 2691 (.leaf 21) (.node 2413827 (.node 5376 (.node 2 (.leaf 6) (.node 1794 (.node 6 (.leaf 16) (.node 5382 (.node 897 (.leaf 19) (.node 1 (.node 1344 (.leaf 1) (.node 805506 (.node 898 (.leaf 57) (.node 1796 (.node 2694 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 21504 (.node 6 (.leaf 26) (.node 10752 (.node 4 (.leaf 15) (.node 5382 (.node 3588 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 43008 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 86016 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 172032 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 344064 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 688128 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1376256 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 1344 (.leaf 1) (.node 897 (.leaf 5) (.node 1792 (.node 2 (.leaf 0) (.node 805506 (.node 1794 (.node 898 (.leaf 57) (.node 1796 (.node 2694 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 10752 (.leaf 15) (.node 3588 (.leaf 25) (.node 6 (.node 5382 (.leaf 28) (.node 12 (.node 16 (.node 43008 (.leaf 31) (.node 24 (.node 32 (.node 86016 (.leaf 35) (.node 48 (.node 64 (.node 172032 (.leaf 39) (.node 96 (.node 128 (.node 344064 (.leaf 43) (.node 192 (.node 256 (.node 688128 (.leaf 47) (.node 384 (.node 512 (.node 1376256 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 897 (.node 2411136 (.leaf 17) (.node 2 (.node 805506 (.leaf 10) (.node 1794 (.leaf 14) (.node 898 (.node 1796 (.leaf 11) (.node 2694 (.leaf 12) (.node 1611012 (.node 896 (.leaf 8) (.node 900 (.node 1607424 (.leaf 9) (.leaf 56)) (.leaf 4))) (.leaf 60)))) (.leaf 57)))) (.node 1792 (.node 864 (.node 1728 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 5382 (.node 3588 (.node 6 (.leaf 28) (.node 10752 (.node 1 (.node 1344 (.leaf 1) (.node 897 (.leaf 5) (.node 1792 (.node 2 (.leaf 0) (.node 805506 (.node 1794 (.node 898 (.leaf 57) (.node 1796 (.node 2694 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 897 (.node 1794 (.leaf 19) (.node 2 (.node 805506 (.leaf 10) (.node 898 (.node 1796 (.leaf 11) (.node 2694 (.leaf 12) (.node 12 (.node 2411136 (.leaf 17) (.node 1611012 (.node 896 (.leaf 8) (.node 900 (.node 1607424 (.leaf 9) (.leaf 56)) (.leaf 4))) (.leaf 60))) (.leaf 2)))) (.leaf 57))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 10752 (.node 4 (.leaf 15) (.node 5382 (.node 3588 (.node 6 (.leaf 28) (.node 21504 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 43008 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 86016 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 172032 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 344064 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 688128 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1376256 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 1344 (.leaf 1) (.node 897 (.leaf 5) (.node 1792 (.node 2 (.leaf 0) (.node 805506 (.node 1794 (.node 898 (.leaf 57) (.node 1796 (.node 2694 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 61))) (.node 2691 (.node 2413827 (.leaf 61) (.node 5376 (.node 8 (.node 10752 (.leaf 30) (.node 4 (.node 5382 (.leaf 24) (.node 3588 (.leaf 25) (.node 6 (.node 21504 (.leaf 26) (.node 12 (.node 16 (.node 43008 (.leaf 31) (.node 24 (.node 32 (.node 86016 (.leaf 35) (.node 48 (.node 64 (.node 172032 (.leaf 39) (.node 96 (.node 128 (.node 344064 (.leaf 43) (.node 192 (.node 256 (.node 688128 (.leaf 47) (.node 384 (.node 512 (.node 1376256 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 1344 (.node 897 (.node 1792 (.leaf 23) (.node 2 (.node 805506 (.leaf 10) (.node 1794 (.leaf 14) (.node 898 (.node 1796 (.leaf 11) (.node 2694 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 21504 (.node 4 (.node 5382 (.leaf 24) (.node 3588 (.leaf 25) (.node 6 (.node 10752 (.leaf 22) (.node 1 (.node 897 (.leaf 5) (.node 1794 (.node 2 (.leaf 14) (.node 805506 (.node 898 (.leaf 57) (.node 1796 (.node 2694 (.node 12 (.leaf 2) (.node 2411136 (.node 1611012 (.leaf 60) (.node 896 (.node 900 (.leaf 4) (.node 1607424 (.leaf 56) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 1344 (.node 897 (.node 1792 (.leaf 23) (.node 2 (.node 805506 (.leaf 10) (.node 1794 (.leaf 14) (.node 898 (.node 1796 (.leaf 11) (.node 2694 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 10752 (.node 3588 (.node 6 (.leaf 27) (.node 5382 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 43008 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 86016 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 172032 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 344064 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 688128 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1376256 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 897 (.leaf 5) (.node 2411136 (.node 2 (.node 1792 (.leaf 0) (.node 864 (.leaf 7) (.node 1728 (.leaf 13) (.leaf 18)))) (.node 805506 (.node 1794 (.node 898 (.leaf 57) (.node 1796 (.node 2694 (.node 1611012 (.leaf 60) (.node 896 (.node 900 (.leaf 4) (.node 1607424 (.leaf 56) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 10752 (.leaf 27) (.node 4 (.node 5382 (.leaf 24) (.node 3588 (.leaf 25) (.node 12 (.node 16 (.node 43008 (.leaf 31) (.node 24 (.node 32 (.node 86016 (.leaf 35) (.node 48 (.node 64 (.node 172032 (.leaf 39) (.node 96 (.node 128 (.node 344064 (.leaf 43) (.node 192 (.node 256 (.node 688128 (.leaf 47) (.node 384 (.node 512 (.node 1376256 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 1344 (.node 897 (.node 1792 (.leaf 23) (.node 2 (.node 805506 (.leaf 10) (.node 1794 (.leaf 14) (.node 898 (.node 1796 (.leaf 11) (.node 2694 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 1794 (.leaf 14) (.node 6 (.node 5382 (.leaf 28) (.node 897 (.node 1 (.leaf 5) (.node 1344 (.node 805506 (.leaf 10) (.node 898 (.node 1796 (.leaf 11) (.node 2694 (.leaf 12) (.leaf 20))) (.leaf 57))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 897 2413827 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(897) = 2413827 -/
theorem f2 (N : ℕ) : Forces 897 N ↔ 2413827 ≤ N := by
  have := iff_of_upper 897 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K897
