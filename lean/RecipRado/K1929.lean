import RecipRado.Lower

/-! Certificate for k = 1929: every 2-colouring of [1, 11163123] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1929

def cls : List Iden := [
  ⟨1, 3856, [(1, 2), (1928, 3856)]⟩,
  ⟨1, 2892, [(1, 3), (1928, 2892)]⟩,
  ⟨1, 11580, [(7, 12), (981, 3860), (941, 5790)]⟩,
  ⟨1, 2048, [(119, 1024), (1810, 2048)]⟩,
  ⟨1, 931224, [(1446, 1928), (483, 1932)]⟩,
  ⟨1, 1929, [(1929, 1929)]⟩,
  ⟨2, 11568, [(1, 3), (1928, 11568)]⟩,
  ⟨2, 1111104, [(432, 1728), (1296, 5787), (201, 7716)]⟩,
  ⟨2, 3588943080, [(482, 1928), (482, 1929), (965, 7445940)]⟩,
  ⟨2, 1197554064, [(482, 1929), (483, 1932), (964, 7438224)]⟩,
  ⟨2, 3722970, [(964, 1929), (965, 3722970)]⟩,
  ⟨2, 3860, [(1, 1930), (1928, 3860)]⟩,
  ⟨2, 5790, [(483, 1930), (1446, 5790)]⟩,
  ⟨2, 2222208, [(1440, 3456), (462, 5787), (27, 7716)]⟩,
  ⟨2, 3858, [(1929, 3858)]⟩,
  ⟨3, 23136, [(1, 4), (1928, 23136)]⟩,
  ⟨3, 11568, [(1, 6), (1928, 11568)]⟩,
  ⟨3, 11157336, [(1, 12), (482, 1929), (1446, 11157336)]⟩,
  ⟨3, 1428879744, [(226, 1728), (357, 1929), (60, 3456), (1286, 11163123)]⟩,
  ⟨3, 11574, [(1, 1929), (962, 3858), (966, 11574)]⟩,
  ⟨3, 11580, [(2, 3860), (1927, 5790)]⟩,
  ⟨3, 5787, [(1929, 5787)]⟩,
  ⟨4, 23136, [(1, 6), (1928, 23136)]⟩,
  ⟨4, 11568, [(1, 2892), (480, 3856), (1448, 11568)]⟩,
  ⟨4, 22314672, [(964, 5787), (964, 11568), (1, 11574)]⟩,
  ⟨4, 7716, [(1929, 7716)]⟩,
  ⟨6, 46272, [(1, 8), (1928, 46272)]⟩,
  ⟨6, 23136, [(1927, 11568), (2, 23136)]⟩,
  ⟨6, 11574, [(1929, 11574)]⟩,
  ⟨8, 46272, [(1, 12), (1928, 46272)]⟩,
  ⟨8, 23136, [(963, 11568), (966, 23136)]⟩,
  ⟨12, 92544, [(1, 16), (1928, 92544)]⟩,
  ⟨12, 46272, [(1927, 23136), (2, 46272)]⟩,
  ⟨16, 92544, [(1, 24), (1928, 92544)]⟩,
  ⟨16, 46272, [(963, 23136), (966, 46272)]⟩,
  ⟨24, 185088, [(1, 32), (1928, 185088)]⟩,
  ⟨24, 92544, [(1927, 46272), (2, 92544)]⟩,
  ⟨32, 185088, [(1, 48), (1928, 185088)]⟩,
  ⟨32, 92544, [(963, 46272), (966, 92544)]⟩,
  ⟨48, 370176, [(1, 64), (1928, 370176)]⟩,
  ⟨48, 185088, [(1927, 92544), (2, 185088)]⟩,
  ⟨64, 370176, [(1, 96), (1928, 370176)]⟩,
  ⟨64, 185088, [(963, 92544), (966, 185088)]⟩,
  ⟨96, 740352, [(1, 128), (1928, 740352)]⟩,
  ⟨96, 370176, [(1927, 185088), (2, 370176)]⟩,
  ⟨128, 740352, [(1, 192), (1928, 740352)]⟩,
  ⟨128, 370176, [(963, 185088), (966, 370176)]⟩,
  ⟨192, 1480704, [(1, 256), (1928, 1480704)]⟩,
  ⟨192, 740352, [(1927, 370176), (2, 740352)]⟩,
  ⟨256, 1480704, [(1, 384), (1928, 1480704)]⟩,
  ⟨256, 740352, [(963, 370176), (966, 740352)]⟩,
  ⟨384, 2961408, [(1, 512), (1928, 2961408)]⟩,
  ⟨384, 1480704, [(1927, 740352), (2, 1480704)]⟩,
  ⟨512, 2961408, [(1, 768), (1928, 2961408)]⟩,
  ⟨512, 1480704, [(963, 740352), (966, 1480704)]⟩,
  ⟨768, 5922816, [(1, 1024), (1928, 5922816)]⟩,
  ⟨768, 2961408, [(1927, 1480704), (2, 2961408)]⟩,
  ⟨1024, 2961408, [(963, 1480704), (966, 2961408)]⟩,
  ⟨1536, 5922816, [(1927, 2961408), (2, 5922816)]⟩,
  ⟨1728, 3333312, [(1929, 3333312)]⟩,
  ⟨1928, 22314672, [(4, 11568), (8, 7438224), (1917, 11157336)]⟩,
  ⟨1930, 3722970, [(1929, 3722970)]⟩,
  ⟨2048, 5922816, [(963, 2961408), (966, 5922816)]⟩,
  ⟨3456, 6666624, [(1929, 6666624)]⟩,
  ⟨3858, 7445940, [(1, 3722970), (1928, 7445940)]⟩,
  ⟨5787, 11163123, [(1929, 11163123)]⟩
]

def tree : Tree := (.node 3 (.node 5787 (.leaf 21) (.node 11163123 (.node 11568 (.node 2 (.leaf 6) (.node 3858 (.node 6 (.leaf 16) (.node 11574 (.node 1929 (.leaf 19) (.node 1 (.node 2892 (.leaf 1) (.node 3722970 (.node 1930 (.leaf 61) (.node 3860 (.node 5790 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 46272 (.node 6 (.leaf 26) (.node 23136 (.node 4 (.leaf 15) (.node 11574 (.node 7716 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 92544 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 185088 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 370176 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 740352 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1480704 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2961408 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5922816 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2892 (.leaf 1) (.node 1929 (.leaf 5) (.node 3856 (.node 2 (.leaf 0) (.node 3722970 (.node 3858 (.node 1930 (.leaf 61) (.node 3860 (.node 5790 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 23136 (.leaf 15) (.node 7716 (.leaf 25) (.node 6 (.node 11574 (.leaf 28) (.node 12 (.node 16 (.node 92544 (.leaf 31) (.node 24 (.node 32 (.node 185088 (.leaf 35) (.node 48 (.node 64 (.node 370176 (.leaf 39) (.node 96 (.node 128 (.node 740352 (.leaf 43) (.node 192 (.node 256 (.node 1480704 (.leaf 47) (.node 384 (.node 512 (.node 2961408 (.leaf 51) (.node 768 (.node 1024 (.node 5922816 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1929 (.node 11157336 (.leaf 17) (.node 2 (.node 3722970 (.leaf 10) (.node 3858 (.leaf 14) (.node 1930 (.node 3860 (.leaf 11) (.node 5790 (.leaf 12) (.node 7445940 (.node 1928 (.leaf 8) (.node 1932 (.node 7438224 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3856 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 11574 (.node 7716 (.node 6 (.leaf 28) (.node 23136 (.node 1 (.node 2892 (.leaf 1) (.node 1929 (.leaf 5) (.node 3856 (.node 2 (.leaf 0) (.node 3722970 (.node 3858 (.node 1930 (.leaf 61) (.node 3860 (.node 5790 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1929 (.node 3858 (.leaf 19) (.node 2 (.node 3722970 (.leaf 10) (.node 1930 (.node 3860 (.leaf 11) (.node 5790 (.leaf 12) (.node 12 (.node 11157336 (.leaf 17) (.node 7445940 (.node 1928 (.leaf 8) (.node 1932 (.node 7438224 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 23136 (.node 4 (.leaf 15) (.node 11574 (.node 7716 (.node 6 (.leaf 28) (.node 46272 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 92544 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 185088 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 370176 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 740352 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1480704 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2961408 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5922816 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2892 (.leaf 1) (.node 1929 (.leaf 5) (.node 3856 (.node 2 (.leaf 0) (.node 3722970 (.node 3858 (.node 1930 (.leaf 61) (.node 3860 (.node 5790 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5787 (.node 11163123 (.leaf 65) (.node 11568 (.node 8 (.node 23136 (.leaf 30) (.node 4 (.node 11574 (.leaf 24) (.node 7716 (.leaf 25) (.node 6 (.node 46272 (.leaf 26) (.node 12 (.node 16 (.node 92544 (.leaf 31) (.node 24 (.node 32 (.node 185088 (.leaf 35) (.node 48 (.node 64 (.node 370176 (.leaf 39) (.node 96 (.node 128 (.node 740352 (.leaf 43) (.node 192 (.node 256 (.node 1480704 (.leaf 47) (.node 384 (.node 512 (.node 2961408 (.leaf 51) (.node 768 (.node 1024 (.node 5922816 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2892 (.node 1929 (.node 3856 (.leaf 23) (.node 2 (.node 3722970 (.leaf 10) (.node 3858 (.leaf 14) (.node 1930 (.node 3860 (.leaf 11) (.node 5790 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 46272 (.node 4 (.node 11574 (.leaf 24) (.node 7716 (.leaf 25) (.node 6 (.node 23136 (.leaf 22) (.node 1 (.node 1929 (.leaf 5) (.node 3858 (.node 2 (.leaf 14) (.node 3722970 (.node 1930 (.leaf 61) (.node 3860 (.node 5790 (.node 12 (.leaf 2) (.node 11157336 (.node 7445940 (.leaf 64) (.node 1928 (.node 1932 (.leaf 4) (.node 7438224 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2892 (.node 1929 (.node 3856 (.leaf 23) (.node 2 (.node 3722970 (.leaf 10) (.node 3858 (.leaf 14) (.node 1930 (.node 3860 (.leaf 11) (.node 5790 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 23136 (.node 7716 (.node 6 (.leaf 27) (.node 11574 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 92544 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 185088 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 370176 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 740352 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1480704 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2961408 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5922816 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1929 (.leaf 5) (.node 11157336 (.node 2 (.node 3856 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3722970 (.node 3858 (.node 1930 (.leaf 61) (.node 3860 (.node 5790 (.node 7445940 (.leaf 64) (.node 1928 (.node 1932 (.leaf 4) (.node 7438224 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 23136 (.leaf 27) (.node 4 (.node 11574 (.leaf 24) (.node 7716 (.leaf 25) (.node 12 (.node 16 (.node 92544 (.leaf 31) (.node 24 (.node 32 (.node 185088 (.leaf 35) (.node 48 (.node 64 (.node 370176 (.leaf 39) (.node 96 (.node 128 (.node 740352 (.leaf 43) (.node 192 (.node 256 (.node 1480704 (.leaf 47) (.node 384 (.node 512 (.node 2961408 (.leaf 51) (.node 768 (.node 1024 (.node 5922816 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2892 (.node 1929 (.node 3856 (.leaf 23) (.node 2 (.node 3722970 (.leaf 10) (.node 3858 (.leaf 14) (.node 1930 (.node 3860 (.leaf 11) (.node 5790 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3858 (.leaf 14) (.node 6 (.node 11574 (.leaf 28) (.node 1929 (.node 1 (.leaf 5) (.node 2892 (.node 3722970 (.leaf 10) (.node 1930 (.node 3860 (.leaf 11) (.node 5790 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1929 11163123 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1929) = 11163123 -/
theorem f2 (N : ℕ) : Forces 1929 N ↔ 11163123 ≤ N := by
  have := iff_of_upper 1929 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1929
