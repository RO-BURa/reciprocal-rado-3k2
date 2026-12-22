import RecipRado.Lower

/-! Certificate for k = 1893: every 2-colouring of [1, 10750347] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1893

def cls : List Iden := [
  ⟨1, 3784, [(1, 2), (1892, 3784)]⟩,
  ⟨1, 2838, [(1, 3), (1892, 2838)]⟩,
  ⟨1, 11364, [(7, 12), (963, 3788), (923, 5682)]⟩,
  ⟨1, 2048, [(155, 1024), (1738, 2048)]⟩,
  ⟨1, 896808, [(1419, 1892), (474, 1896)]⟩,
  ⟨1, 1893, [(1893, 1893)]⟩,
  ⟨2, 11352, [(1, 3), (1892, 11352)]⟩,
  ⟨2, 1090368, [(432, 1728), (1296, 5679), (165, 7572)]⟩,
  ⟨2, 3391733532, [(473, 1892), (473, 1893), (947, 7170684)]⟩,
  ⟨2, 565885848, [(473, 1893), (474, 1896), (946, 7163112)]⟩,
  ⟨2, 3585342, [(946, 1893), (947, 3585342)]⟩,
  ⟨2, 3788, [(1, 1894), (1892, 3788)]⟩,
  ⟨2, 5682, [(474, 1894), (1419, 5682)]⟩,
  ⟨2, 2180736, [(1536, 3456), (191, 5679), (166, 7572)]⟩,
  ⟨2, 3786, [(1893, 3786)]⟩,
  ⟨3, 22704, [(1, 4), (1892, 22704)]⟩,
  ⟨3, 11352, [(1, 6), (1892, 11352)]⟩,
  ⟨3, 10744668, [(1, 12), (473, 1893), (1419, 10744668)]⟩,
  ⟨3, 1376044416, [(405, 1728), (140, 1893), (86, 3456), (1262, 10750347)]⟩,
  ⟨3, 11358, [(1, 1893), (944, 3786), (948, 11358)]⟩,
  ⟨3, 11364, [(2, 3788), (1891, 5682)]⟩,
  ⟨3, 5679, [(1893, 5679)]⟩,
  ⟨4, 22704, [(1, 6), (1892, 22704)]⟩,
  ⟨4, 11352, [(1, 2838), (471, 3784), (1421, 11352)]⟩,
  ⟨4, 21489336, [(946, 5679), (946, 11352), (1, 11358)]⟩,
  ⟨4, 7572, [(1893, 7572)]⟩,
  ⟨6, 45408, [(1, 8), (1892, 45408)]⟩,
  ⟨6, 22704, [(1891, 11352), (2, 22704)]⟩,
  ⟨6, 11358, [(1893, 11358)]⟩,
  ⟨8, 45408, [(1, 12), (1892, 45408)]⟩,
  ⟨8, 22704, [(945, 11352), (948, 22704)]⟩,
  ⟨12, 90816, [(1, 16), (1892, 90816)]⟩,
  ⟨12, 45408, [(1891, 22704), (2, 45408)]⟩,
  ⟨16, 90816, [(1, 24), (1892, 90816)]⟩,
  ⟨16, 45408, [(945, 22704), (948, 45408)]⟩,
  ⟨24, 181632, [(1, 32), (1892, 181632)]⟩,
  ⟨24, 90816, [(1891, 45408), (2, 90816)]⟩,
  ⟨32, 181632, [(1, 48), (1892, 181632)]⟩,
  ⟨32, 90816, [(945, 45408), (948, 90816)]⟩,
  ⟨48, 363264, [(1, 64), (1892, 363264)]⟩,
  ⟨48, 181632, [(1891, 90816), (2, 181632)]⟩,
  ⟨64, 363264, [(1, 96), (1892, 363264)]⟩,
  ⟨64, 181632, [(945, 90816), (948, 181632)]⟩,
  ⟨96, 726528, [(1, 128), (1892, 726528)]⟩,
  ⟨96, 363264, [(1891, 181632), (2, 363264)]⟩,
  ⟨128, 726528, [(1, 192), (1892, 726528)]⟩,
  ⟨128, 363264, [(945, 181632), (948, 363264)]⟩,
  ⟨192, 1453056, [(1, 256), (1892, 1453056)]⟩,
  ⟨192, 726528, [(1891, 363264), (2, 726528)]⟩,
  ⟨256, 1453056, [(1, 384), (1892, 1453056)]⟩,
  ⟨256, 726528, [(945, 363264), (948, 726528)]⟩,
  ⟨384, 2906112, [(1, 512), (1892, 2906112)]⟩,
  ⟨384, 1453056, [(1891, 726528), (2, 1453056)]⟩,
  ⟨512, 2906112, [(1, 768), (1892, 2906112)]⟩,
  ⟨512, 1453056, [(945, 726528), (948, 1453056)]⟩,
  ⟨768, 5812224, [(1, 1024), (1892, 5812224)]⟩,
  ⟨768, 2906112, [(1891, 1453056), (2, 2906112)]⟩,
  ⟨1024, 2906112, [(945, 1453056), (948, 2906112)]⟩,
  ⟨1536, 5812224, [(1891, 2906112), (2, 5812224)]⟩,
  ⟨1728, 3271104, [(1893, 3271104)]⟩,
  ⟨1892, 21489336, [(4, 11352), (8, 7163112), (1881, 10744668)]⟩,
  ⟨1894, 3585342, [(1893, 3585342)]⟩,
  ⟨2048, 5812224, [(945, 2906112), (948, 5812224)]⟩,
  ⟨3456, 6542208, [(1893, 6542208)]⟩,
  ⟨3786, 7170684, [(1, 3585342), (1892, 7170684)]⟩,
  ⟨5679, 10750347, [(1893, 10750347)]⟩
]

def tree : Tree := (.node 3 (.node 5679 (.leaf 21) (.node 10750347 (.node 11352 (.node 2 (.leaf 6) (.node 3786 (.node 6 (.leaf 16) (.node 11358 (.node 1893 (.leaf 19) (.node 1 (.node 2838 (.leaf 1) (.node 3585342 (.node 1894 (.leaf 61) (.node 3788 (.node 5682 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 45408 (.node 6 (.leaf 26) (.node 22704 (.node 4 (.leaf 15) (.node 11358 (.node 7572 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 90816 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 181632 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 363264 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 726528 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1453056 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2906112 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5812224 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2838 (.leaf 1) (.node 1893 (.leaf 5) (.node 3784 (.node 2 (.leaf 0) (.node 3585342 (.node 3786 (.node 1894 (.leaf 61) (.node 3788 (.node 5682 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 22704 (.leaf 15) (.node 7572 (.leaf 25) (.node 6 (.node 11358 (.leaf 28) (.node 12 (.node 16 (.node 90816 (.leaf 31) (.node 24 (.node 32 (.node 181632 (.leaf 35) (.node 48 (.node 64 (.node 363264 (.leaf 39) (.node 96 (.node 128 (.node 726528 (.leaf 43) (.node 192 (.node 256 (.node 1453056 (.leaf 47) (.node 384 (.node 512 (.node 2906112 (.leaf 51) (.node 768 (.node 1024 (.node 5812224 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1893 (.node 10744668 (.leaf 17) (.node 2 (.node 3585342 (.leaf 10) (.node 3786 (.leaf 14) (.node 1894 (.node 3788 (.leaf 11) (.node 5682 (.leaf 12) (.node 7170684 (.node 1892 (.leaf 8) (.node 1896 (.node 7163112 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3784 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 11358 (.node 7572 (.node 6 (.leaf 28) (.node 22704 (.node 1 (.node 2838 (.leaf 1) (.node 1893 (.leaf 5) (.node 3784 (.node 2 (.leaf 0) (.node 3585342 (.node 3786 (.node 1894 (.leaf 61) (.node 3788 (.node 5682 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1893 (.node 3786 (.leaf 19) (.node 2 (.node 3585342 (.leaf 10) (.node 1894 (.node 3788 (.leaf 11) (.node 5682 (.leaf 12) (.node 12 (.node 10744668 (.leaf 17) (.node 7170684 (.node 1892 (.leaf 8) (.node 1896 (.node 7163112 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 22704 (.node 4 (.leaf 15) (.node 11358 (.node 7572 (.node 6 (.leaf 28) (.node 45408 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 90816 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 181632 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 363264 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 726528 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1453056 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2906112 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5812224 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2838 (.leaf 1) (.node 1893 (.leaf 5) (.node 3784 (.node 2 (.leaf 0) (.node 3585342 (.node 3786 (.node 1894 (.leaf 61) (.node 3788 (.node 5682 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5679 (.node 10750347 (.leaf 65) (.node 11352 (.node 8 (.node 22704 (.leaf 30) (.node 4 (.node 11358 (.leaf 24) (.node 7572 (.leaf 25) (.node 6 (.node 45408 (.leaf 26) (.node 12 (.node 16 (.node 90816 (.leaf 31) (.node 24 (.node 32 (.node 181632 (.leaf 35) (.node 48 (.node 64 (.node 363264 (.leaf 39) (.node 96 (.node 128 (.node 726528 (.leaf 43) (.node 192 (.node 256 (.node 1453056 (.leaf 47) (.node 384 (.node 512 (.node 2906112 (.leaf 51) (.node 768 (.node 1024 (.node 5812224 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2838 (.node 1893 (.node 3784 (.leaf 23) (.node 2 (.node 3585342 (.leaf 10) (.node 3786 (.leaf 14) (.node 1894 (.node 3788 (.leaf 11) (.node 5682 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 45408 (.node 4 (.node 11358 (.leaf 24) (.node 7572 (.leaf 25) (.node 6 (.node 22704 (.leaf 22) (.node 1 (.node 1893 (.leaf 5) (.node 3786 (.node 2 (.leaf 14) (.node 3585342 (.node 1894 (.leaf 61) (.node 3788 (.node 5682 (.node 12 (.leaf 2) (.node 10744668 (.node 7170684 (.leaf 64) (.node 1892 (.node 1896 (.leaf 4) (.node 7163112 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2838 (.node 1893 (.node 3784 (.leaf 23) (.node 2 (.node 3585342 (.leaf 10) (.node 3786 (.leaf 14) (.node 1894 (.node 3788 (.leaf 11) (.node 5682 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 22704 (.node 7572 (.node 6 (.leaf 27) (.node 11358 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 90816 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 181632 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 363264 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 726528 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1453056 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2906112 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5812224 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1893 (.leaf 5) (.node 10744668 (.node 2 (.node 3784 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3585342 (.node 3786 (.node 1894 (.leaf 61) (.node 3788 (.node 5682 (.node 7170684 (.leaf 64) (.node 1892 (.node 1896 (.leaf 4) (.node 7163112 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 22704 (.leaf 27) (.node 4 (.node 11358 (.leaf 24) (.node 7572 (.leaf 25) (.node 12 (.node 16 (.node 90816 (.leaf 31) (.node 24 (.node 32 (.node 181632 (.leaf 35) (.node 48 (.node 64 (.node 363264 (.leaf 39) (.node 96 (.node 128 (.node 726528 (.leaf 43) (.node 192 (.node 256 (.node 1453056 (.leaf 47) (.node 384 (.node 512 (.node 2906112 (.leaf 51) (.node 768 (.node 1024 (.node 5812224 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2838 (.node 1893 (.node 3784 (.leaf 23) (.node 2 (.node 3585342 (.leaf 10) (.node 3786 (.leaf 14) (.node 1894 (.node 3788 (.leaf 11) (.node 5682 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3786 (.leaf 14) (.node 6 (.node 11358 (.leaf 28) (.node 1893 (.node 1 (.leaf 5) (.node 2838 (.node 3585342 (.leaf 10) (.node 1894 (.node 3788 (.leaf 11) (.node 5682 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1893 10750347 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1893) = 10750347 -/
theorem f2 (N : ℕ) : Forces 1893 N ↔ 10750347 ≤ N := by
  have := iff_of_upper 1893 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1893
