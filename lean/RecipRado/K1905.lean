import RecipRado.Lower

/-! Certificate for k = 1905: every 2-colouring of [1, 10887075] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1905

def cls : List Iden := [
  ⟨1, 3808, [(1, 2), (1904, 3808)]⟩,
  ⟨1, 2856, [(1, 3), (1904, 2856)]⟩,
  ⟨1, 11436, [(7, 12), (969, 3812), (929, 5718)]⟩,
  ⟨1, 2048, [(143, 1024), (1762, 2048)]⟩,
  ⟨1, 908208, [(1428, 1904), (477, 1908)]⟩,
  ⟨1, 1905, [(1905, 1905)]⟩,
  ⟨2, 11424, [(1, 3), (1904, 11424)]⟩,
  ⟨2, 1097280, [(432, 1728), (1296, 5715), (177, 7620)]⟩,
  ⟨2, 3456645360, [(476, 1904), (476, 1905), (953, 7261860)]⟩,
  ⟨2, 1153424160, [(476, 1905), (477, 1908), (952, 7254240)]⟩,
  ⟨2, 3630930, [(952, 1905), (953, 3630930)]⟩,
  ⟨2, 3812, [(1, 1906), (1904, 3812)]⟩,
  ⟨2, 5718, [(477, 1906), (1428, 5718)]⟩,
  ⟨2, 2194560, [(1536, 3456), (163, 5715), (206, 7620)]⟩,
  ⟨2, 3810, [(1905, 3810)]⟩,
  ⟨3, 22848, [(1, 4), (1904, 22848)]⟩,
  ⟨3, 11424, [(1, 6), (1904, 11424)]⟩,
  ⟨3, 10881360, [(1, 12), (476, 1905), (1428, 10881360)]⟩,
  ⟨3, 1393545600, [(287, 1728), (282, 1905), (66, 3456), (1270, 10887075)]⟩,
  ⟨3, 11430, [(1, 1905), (950, 3810), (954, 11430)]⟩,
  ⟨3, 11436, [(2, 3812), (1903, 5718)]⟩,
  ⟨3, 5715, [(1905, 5715)]⟩,
  ⟨4, 22848, [(1, 6), (1904, 22848)]⟩,
  ⟨4, 11424, [(1, 2856), (474, 3808), (1430, 11424)]⟩,
  ⟨4, 21762720, [(952, 5715), (952, 11424), (1, 11430)]⟩,
  ⟨4, 7620, [(1905, 7620)]⟩,
  ⟨6, 45696, [(1, 8), (1904, 45696)]⟩,
  ⟨6, 22848, [(1903, 11424), (2, 22848)]⟩,
  ⟨6, 11430, [(1905, 11430)]⟩,
  ⟨8, 45696, [(1, 12), (1904, 45696)]⟩,
  ⟨8, 22848, [(951, 11424), (954, 22848)]⟩,
  ⟨12, 91392, [(1, 16), (1904, 91392)]⟩,
  ⟨12, 45696, [(1903, 22848), (2, 45696)]⟩,
  ⟨16, 91392, [(1, 24), (1904, 91392)]⟩,
  ⟨16, 45696, [(951, 22848), (954, 45696)]⟩,
  ⟨24, 182784, [(1, 32), (1904, 182784)]⟩,
  ⟨24, 91392, [(1903, 45696), (2, 91392)]⟩,
  ⟨32, 182784, [(1, 48), (1904, 182784)]⟩,
  ⟨32, 91392, [(951, 45696), (954, 91392)]⟩,
  ⟨48, 365568, [(1, 64), (1904, 365568)]⟩,
  ⟨48, 182784, [(1903, 91392), (2, 182784)]⟩,
  ⟨64, 365568, [(1, 96), (1904, 365568)]⟩,
  ⟨64, 182784, [(951, 91392), (954, 182784)]⟩,
  ⟨96, 731136, [(1, 128), (1904, 731136)]⟩,
  ⟨96, 365568, [(1903, 182784), (2, 365568)]⟩,
  ⟨128, 731136, [(1, 192), (1904, 731136)]⟩,
  ⟨128, 365568, [(951, 182784), (954, 365568)]⟩,
  ⟨192, 1462272, [(1, 256), (1904, 1462272)]⟩,
  ⟨192, 731136, [(1903, 365568), (2, 731136)]⟩,
  ⟨256, 1462272, [(1, 384), (1904, 1462272)]⟩,
  ⟨256, 731136, [(951, 365568), (954, 731136)]⟩,
  ⟨384, 2924544, [(1, 512), (1904, 2924544)]⟩,
  ⟨384, 1462272, [(1903, 731136), (2, 1462272)]⟩,
  ⟨512, 2924544, [(1, 768), (1904, 2924544)]⟩,
  ⟨512, 1462272, [(951, 731136), (954, 1462272)]⟩,
  ⟨768, 5849088, [(1, 1024), (1904, 5849088)]⟩,
  ⟨768, 2924544, [(1903, 1462272), (2, 2924544)]⟩,
  ⟨1024, 2924544, [(951, 1462272), (954, 2924544)]⟩,
  ⟨1536, 5849088, [(1903, 2924544), (2, 5849088)]⟩,
  ⟨1728, 3291840, [(1905, 3291840)]⟩,
  ⟨1904, 21762720, [(4, 11424), (8, 7254240), (1893, 10881360)]⟩,
  ⟨1906, 3630930, [(1905, 3630930)]⟩,
  ⟨2048, 5849088, [(951, 2924544), (954, 5849088)]⟩,
  ⟨3456, 6583680, [(1905, 6583680)]⟩,
  ⟨3810, 7261860, [(1, 3630930), (1904, 7261860)]⟩,
  ⟨5715, 10887075, [(1905, 10887075)]⟩
]

def tree : Tree := (.node 3 (.node 5715 (.leaf 21) (.node 10887075 (.node 11424 (.node 2 (.leaf 6) (.node 3810 (.node 6 (.leaf 16) (.node 11430 (.node 1905 (.leaf 19) (.node 1 (.node 2856 (.leaf 1) (.node 3630930 (.node 1906 (.leaf 61) (.node 3812 (.node 5718 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 45696 (.node 6 (.leaf 26) (.node 22848 (.node 4 (.leaf 15) (.node 11430 (.node 7620 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 91392 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 182784 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 365568 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 731136 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1462272 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2924544 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5849088 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2856 (.leaf 1) (.node 1905 (.leaf 5) (.node 3808 (.node 2 (.leaf 0) (.node 3630930 (.node 3810 (.node 1906 (.leaf 61) (.node 3812 (.node 5718 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 22848 (.leaf 15) (.node 7620 (.leaf 25) (.node 6 (.node 11430 (.leaf 28) (.node 12 (.node 16 (.node 91392 (.leaf 31) (.node 24 (.node 32 (.node 182784 (.leaf 35) (.node 48 (.node 64 (.node 365568 (.leaf 39) (.node 96 (.node 128 (.node 731136 (.leaf 43) (.node 192 (.node 256 (.node 1462272 (.leaf 47) (.node 384 (.node 512 (.node 2924544 (.leaf 51) (.node 768 (.node 1024 (.node 5849088 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1905 (.node 10881360 (.leaf 17) (.node 2 (.node 3630930 (.leaf 10) (.node 3810 (.leaf 14) (.node 1906 (.node 3812 (.leaf 11) (.node 5718 (.leaf 12) (.node 7261860 (.node 1904 (.leaf 8) (.node 1908 (.node 7254240 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3808 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 11430 (.node 7620 (.node 6 (.leaf 28) (.node 22848 (.node 1 (.node 2856 (.leaf 1) (.node 1905 (.leaf 5) (.node 3808 (.node 2 (.leaf 0) (.node 3630930 (.node 3810 (.node 1906 (.leaf 61) (.node 3812 (.node 5718 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1905 (.node 3810 (.leaf 19) (.node 2 (.node 3630930 (.leaf 10) (.node 1906 (.node 3812 (.leaf 11) (.node 5718 (.leaf 12) (.node 12 (.node 10881360 (.leaf 17) (.node 7261860 (.node 1904 (.leaf 8) (.node 1908 (.node 7254240 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 22848 (.node 4 (.leaf 15) (.node 11430 (.node 7620 (.node 6 (.leaf 28) (.node 45696 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 91392 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 182784 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 365568 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 731136 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1462272 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2924544 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5849088 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2856 (.leaf 1) (.node 1905 (.leaf 5) (.node 3808 (.node 2 (.leaf 0) (.node 3630930 (.node 3810 (.node 1906 (.leaf 61) (.node 3812 (.node 5718 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5715 (.node 10887075 (.leaf 65) (.node 11424 (.node 8 (.node 22848 (.leaf 30) (.node 4 (.node 11430 (.leaf 24) (.node 7620 (.leaf 25) (.node 6 (.node 45696 (.leaf 26) (.node 12 (.node 16 (.node 91392 (.leaf 31) (.node 24 (.node 32 (.node 182784 (.leaf 35) (.node 48 (.node 64 (.node 365568 (.leaf 39) (.node 96 (.node 128 (.node 731136 (.leaf 43) (.node 192 (.node 256 (.node 1462272 (.leaf 47) (.node 384 (.node 512 (.node 2924544 (.leaf 51) (.node 768 (.node 1024 (.node 5849088 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2856 (.node 1905 (.node 3808 (.leaf 23) (.node 2 (.node 3630930 (.leaf 10) (.node 3810 (.leaf 14) (.node 1906 (.node 3812 (.leaf 11) (.node 5718 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 45696 (.node 4 (.node 11430 (.leaf 24) (.node 7620 (.leaf 25) (.node 6 (.node 22848 (.leaf 22) (.node 1 (.node 1905 (.leaf 5) (.node 3810 (.node 2 (.leaf 14) (.node 3630930 (.node 1906 (.leaf 61) (.node 3812 (.node 5718 (.node 12 (.leaf 2) (.node 10881360 (.node 7261860 (.leaf 64) (.node 1904 (.node 1908 (.leaf 4) (.node 7254240 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2856 (.node 1905 (.node 3808 (.leaf 23) (.node 2 (.node 3630930 (.leaf 10) (.node 3810 (.leaf 14) (.node 1906 (.node 3812 (.leaf 11) (.node 5718 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 22848 (.node 7620 (.node 6 (.leaf 27) (.node 11430 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 91392 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 182784 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 365568 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 731136 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1462272 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2924544 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5849088 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1905 (.leaf 5) (.node 10881360 (.node 2 (.node 3808 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3630930 (.node 3810 (.node 1906 (.leaf 61) (.node 3812 (.node 5718 (.node 7261860 (.leaf 64) (.node 1904 (.node 1908 (.leaf 4) (.node 7254240 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 22848 (.leaf 27) (.node 4 (.node 11430 (.leaf 24) (.node 7620 (.leaf 25) (.node 12 (.node 16 (.node 91392 (.leaf 31) (.node 24 (.node 32 (.node 182784 (.leaf 35) (.node 48 (.node 64 (.node 365568 (.leaf 39) (.node 96 (.node 128 (.node 731136 (.leaf 43) (.node 192 (.node 256 (.node 1462272 (.leaf 47) (.node 384 (.node 512 (.node 2924544 (.leaf 51) (.node 768 (.node 1024 (.node 5849088 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2856 (.node 1905 (.node 3808 (.leaf 23) (.node 2 (.node 3630930 (.leaf 10) (.node 3810 (.leaf 14) (.node 1906 (.node 3812 (.leaf 11) (.node 5718 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3810 (.leaf 14) (.node 6 (.node 11430 (.leaf 28) (.node 1905 (.node 1 (.leaf 5) (.node 2856 (.node 3630930 (.leaf 10) (.node 1906 (.node 3812 (.leaf 11) (.node 5718 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1905 10887075 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1905) = 10887075 -/
theorem f2 (N : ℕ) : Forces 1905 N ↔ 10887075 ≤ N := by
  have := iff_of_upper 1905 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1905
