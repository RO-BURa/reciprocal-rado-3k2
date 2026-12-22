import RecipRado.Lower

/-! Certificate for k = 2465: every 2-colouring of [1, 18228675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K2465

def cls : List Iden := [
  ⟨1, 4928, [(1, 2), (2464, 4928)]⟩,
  ⟨1, 3696, [(1, 3), (2464, 3696)]⟩,
  ⟨1, 14796, [(7, 12), (1249, 4932), (1209, 7398)]⟩,
  ⟨1, 591600, [(960, 1200), (1401, 7395), (104, 9860)]⟩,
  ⟨1, 4096, [(1631, 2048), (834, 4096)]⟩,
  ⟨1, 1520288, [(1848, 2464), (617, 2468)]⟩,
  ⟨1, 2465, [(2465, 2465)]⟩,
  ⟨2, 14784, [(1, 3), (2464, 14784)]⟩,
  ⟨2, 1183200, [(600, 2400), (1800, 7395), (65, 9860)]⟩,
  ⟨2, 7488946080, [(616, 2464), (616, 2465), (1233, 12157380)]⟩,
  ⟨2, 7495019840, [(616, 2465), (617, 2468), (1232, 12147520)]⟩,
  ⟨2, 6078690, [(1232, 2465), (1233, 6078690)]⟩,
  ⟨2, 4932, [(1, 2466), (2464, 4932)]⟩,
  ⟨2, 7398, [(617, 2466), (1848, 7398)]⟩,
  ⟨2, 29580, [(822, 2958), (1641, 7395), (2, 9860)]⟩,
  ⟨2, 4930, [(2465, 4930)]⟩,
  ⟨3, 29568, [(1, 4), (2464, 29568)]⟩,
  ⟨3, 14784, [(1, 6), (2464, 14784)]⟩,
  ⟨3, 18221280, [(1, 12), (616, 2465), (1848, 18221280)]⟩,
  ⟨3, 583317600, [(329, 1200), (46, 2400), (118, 2958), (1972, 18228675)]⟩,
  ⟨3, 14790, [(1, 2465), (1230, 4930), (1234, 14790)]⟩,
  ⟨3, 14796, [(2, 4932), (2463, 7398)]⟩,
  ⟨3, 7395, [(2465, 7395)]⟩,
  ⟨4, 29568, [(1, 6), (2464, 29568)]⟩,
  ⟨4, 14784, [(1, 3696), (614, 4928), (1850, 14784)]⟩,
  ⟨4, 36442560, [(1232, 7395), (1232, 14784), (1, 14790)]⟩,
  ⟨4, 9860, [(2465, 9860)]⟩,
  ⟨6, 59136, [(1, 8), (2464, 59136)]⟩,
  ⟨6, 29568, [(2463, 14784), (2, 29568)]⟩,
  ⟨6, 14790, [(2465, 14790)]⟩,
  ⟨8, 59136, [(1, 12), (2464, 59136)]⟩,
  ⟨8, 29568, [(1231, 14784), (1234, 29568)]⟩,
  ⟨12, 118272, [(1, 16), (2464, 118272)]⟩,
  ⟨12, 59136, [(2463, 29568), (2, 59136)]⟩,
  ⟨16, 118272, [(1, 24), (2464, 118272)]⟩,
  ⟨16, 59136, [(1231, 29568), (1234, 59136)]⟩,
  ⟨24, 236544, [(1, 32), (2464, 236544)]⟩,
  ⟨24, 118272, [(2463, 59136), (2, 118272)]⟩,
  ⟨32, 236544, [(1, 48), (2464, 236544)]⟩,
  ⟨32, 118272, [(1231, 59136), (1234, 118272)]⟩,
  ⟨48, 473088, [(1, 64), (2464, 473088)]⟩,
  ⟨48, 236544, [(2463, 118272), (2, 236544)]⟩,
  ⟨64, 473088, [(1, 96), (2464, 473088)]⟩,
  ⟨64, 236544, [(1231, 118272), (1234, 236544)]⟩,
  ⟨96, 946176, [(1, 128), (2464, 946176)]⟩,
  ⟨96, 473088, [(2463, 236544), (2, 473088)]⟩,
  ⟨128, 946176, [(1, 192), (2464, 946176)]⟩,
  ⟨128, 473088, [(1231, 236544), (1234, 473088)]⟩,
  ⟨192, 1892352, [(1, 256), (2464, 1892352)]⟩,
  ⟨192, 946176, [(2463, 473088), (2, 946176)]⟩,
  ⟨256, 1892352, [(1, 384), (2464, 1892352)]⟩,
  ⟨256, 946176, [(1231, 473088), (1234, 946176)]⟩,
  ⟨384, 3784704, [(1, 512), (2464, 3784704)]⟩,
  ⟨384, 1892352, [(2463, 946176), (2, 1892352)]⟩,
  ⟨512, 3784704, [(1, 768), (2464, 3784704)]⟩,
  ⟨512, 1892352, [(1231, 946176), (1234, 1892352)]⟩,
  ⟨768, 7569408, [(1, 1024), (2464, 7569408)]⟩,
  ⟨768, 3784704, [(2463, 1892352), (2, 3784704)]⟩,
  ⟨1024, 7569408, [(1, 1536), (2464, 7569408)]⟩,
  ⟨1024, 3784704, [(1231, 1892352), (1234, 3784704)]⟩,
  ⟨1200, 2958000, [(2465, 2958000)]⟩,
  ⟨1536, 15138816, [(1, 2048), (2464, 15138816)]⟩,
  ⟨1536, 7569408, [(2463, 3784704), (2, 7569408)]⟩,
  ⟨2048, 7569408, [(1231, 3784704), (1234, 7569408)]⟩,
  ⟨2400, 5916000, [(2465, 5916000)]⟩,
  ⟨2464, 36442560, [(4, 14784), (8, 12147520), (2453, 18221280)]⟩,
  ⟨2466, 6078690, [(2465, 6078690)]⟩,
  ⟨2958, 7291470, [(2465, 7291470)]⟩,
  ⟨3072, 15138816, [(2463, 7569408), (2, 15138816)]⟩,
  ⟨4096, 15138816, [(1231, 7569408), (1234, 15138816)]⟩,
  ⟨4930, 12157380, [(1, 6078690), (2464, 12157380)]⟩,
  ⟨7395, 18228675, [(2465, 18228675)]⟩
]

def tree : Tree := (.node 3 (.node 7395 (.leaf 22) (.node 18228675 (.node 14784 (.node 2 (.leaf 7) (.node 4930 (.node 6 (.leaf 17) (.node 14790 (.node 2465 (.leaf 20) (.node 1 (.node 3696 (.leaf 1) (.node 6078690 (.node 2466 (.leaf 66) (.node 4932 (.node 7398 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 11))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 59136 (.node 6 (.leaf 27) (.node 29568 (.node 4 (.leaf 16) (.node 14790 (.node 9860 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 118272 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 236544 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 473088 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 946176 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1892352 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3784704 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 7569408 (.node 1536 (.leaf 62) (.node 2048 (.leaf 63) (.node 15138816 (.node 3072 (.leaf 68) (.node 4096 (.leaf 69) (.node 1 (.node 3696 (.leaf 1) (.node 2465 (.leaf 6) (.node 4928 (.node 2 (.leaf 0) (.node 6078690 (.node 4930 (.node 2466 (.leaf 66) (.node 4932 (.node 7398 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 24)))) (.leaf 4)))) (.leaf 61)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 29568 (.leaf 16) (.node 9860 (.leaf 26) (.node 6 (.node 14790 (.leaf 29) (.node 12 (.node 16 (.node 118272 (.leaf 32) (.node 24 (.node 32 (.node 236544 (.leaf 36) (.node 48 (.node 64 (.node 473088 (.leaf 40) (.node 96 (.node 128 (.node 946176 (.leaf 44) (.node 192 (.node 256 (.node 1892352 (.leaf 48) (.node 384 (.node 512 (.node 3784704 (.leaf 52) (.node 768 (.node 1024 (.node 7569408 (.leaf 56) (.node 1536 (.node 2048 (.node 15138816 (.leaf 61) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 1200 (.node 2465 (.node 18221280 (.leaf 18) (.node 2958000 (.leaf 60) (.node 2 (.node 6078690 (.leaf 11) (.node 4930 (.leaf 15) (.node 2466 (.node 4932 (.leaf 12) (.node 7398 (.leaf 13) (.node 12157380 (.node 2464 (.leaf 9) (.node 2468 (.node 12147520 (.leaf 10) (.leaf 65)) (.leaf 5))) (.leaf 70)))) (.leaf 66)))) (.node 4928 (.node 2400 (.node 2958 (.leaf 19) (.leaf 14)) (.leaf 8)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 69)) (.leaf 68))) (.leaf 63)) (.leaf 62))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 14790 (.node 9860 (.node 6 (.leaf 29) (.node 29568 (.node 1 (.node 3696 (.leaf 1) (.node 2465 (.leaf 6) (.node 4928 (.node 2 (.leaf 0) (.node 6078690 (.node 4930 (.node 2466 (.leaf 66) (.node 4932 (.node 7398 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 24)))) (.node 2465 (.node 4930 (.leaf 20) (.node 2 (.node 6078690 (.leaf 11) (.node 2466 (.node 4932 (.leaf 12) (.node 7398 (.leaf 13) (.node 12 (.node 18221280 (.leaf 18) (.node 12157380 (.node 2464 (.leaf 9) (.node 2468 (.node 12147520 (.leaf 10) (.leaf 65)) (.leaf 5))) (.leaf 70))) (.leaf 2)))) (.leaf 66))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 29568 (.node 4 (.leaf 16) (.node 14790 (.node 9860 (.node 6 (.leaf 29) (.node 59136 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 118272 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 236544 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 473088 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 946176 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1892352 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3784704 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 7569408 (.node 1536 (.leaf 62) (.node 2048 (.leaf 63) (.node 15138816 (.node 3072 (.leaf 68) (.node 4096 (.leaf 69) (.node 1 (.node 3696 (.leaf 1) (.node 2465 (.leaf 6) (.node 4928 (.node 2 (.leaf 0) (.node 6078690 (.node 4930 (.node 2466 (.leaf 66) (.node 4932 (.node 7398 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 24)))) (.leaf 4)))) (.leaf 61)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 71))) (.node 7395 (.node 18228675 (.leaf 71) (.node 14784 (.node 8 (.node 29568 (.leaf 31) (.node 4 (.node 14790 (.leaf 25) (.node 9860 (.leaf 26) (.node 6 (.node 59136 (.leaf 27) (.node 12 (.node 16 (.node 118272 (.leaf 32) (.node 24 (.node 32 (.node 236544 (.leaf 36) (.node 48 (.node 64 (.node 473088 (.leaf 40) (.node 96 (.node 128 (.node 946176 (.leaf 44) (.node 192 (.node 256 (.node 1892352 (.leaf 48) (.node 384 (.node 512 (.node 3784704 (.leaf 52) (.node 768 (.node 1024 (.node 7569408 (.leaf 56) (.node 1536 (.node 2048 (.node 15138816 (.leaf 61) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 3696 (.node 2465 (.node 4928 (.leaf 24) (.node 2 (.node 6078690 (.leaf 11) (.node 4930 (.leaf 15) (.node 2466 (.node 4932 (.leaf 12) (.node 7398 (.leaf 13) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 69)) (.leaf 68))) (.leaf 63)) (.leaf 62))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 59136 (.node 4 (.node 14790 (.leaf 25) (.node 9860 (.leaf 26) (.node 6 (.node 29568 (.leaf 23) (.node 1 (.node 2465 (.leaf 6) (.node 4930 (.node 2 (.leaf 15) (.node 6078690 (.node 2466 (.leaf 66) (.node 4932 (.node 7398 (.node 12 (.leaf 2) (.node 18221280 (.node 12157380 (.leaf 70) (.node 2464 (.node 2468 (.leaf 5) (.node 12147520 (.leaf 65) (.leaf 10))) (.leaf 9))) (.leaf 18))) (.leaf 13)) (.leaf 12))) (.leaf 11))) (.leaf 20))) (.node 3696 (.node 2465 (.node 4928 (.leaf 24) (.node 2 (.node 6078690 (.leaf 11) (.node 4930 (.leaf 15) (.node 2466 (.node 4932 (.leaf 12) (.node 7398 (.leaf 13) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 29568 (.node 9860 (.node 6 (.leaf 28) (.node 14790 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 118272 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 236544 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 473088 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 946176 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 1892352 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 3784704 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 7569408 (.node 1536 (.leaf 62) (.node 2048 (.leaf 63) (.node 15138816 (.node 3072 (.leaf 68) (.node 4096 (.leaf 69) (.node 1 (.node 1200 (.leaf 3) (.node 2465 (.leaf 6) (.node 18221280 (.node 2958000 (.node 2 (.node 4928 (.leaf 0) (.node 2400 (.leaf 8) (.node 2958 (.leaf 14) (.leaf 19)))) (.node 6078690 (.node 4930 (.node 2466 (.leaf 66) (.node 4932 (.node 7398 (.node 12157380 (.leaf 70) (.node 2464 (.node 2468 (.leaf 5) (.node 12147520 (.leaf 65) (.leaf 10))) (.leaf 9))) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 60)) (.leaf 18)))) (.leaf 4)))) (.leaf 61)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 29568 (.leaf 28) (.node 4 (.node 14790 (.leaf 25) (.node 9860 (.leaf 26) (.node 12 (.node 16 (.node 118272 (.leaf 32) (.node 24 (.node 32 (.node 236544 (.leaf 36) (.node 48 (.node 64 (.node 473088 (.leaf 40) (.node 96 (.node 128 (.node 946176 (.leaf 44) (.node 192 (.node 256 (.node 1892352 (.leaf 48) (.node 384 (.node 512 (.node 3784704 (.leaf 52) (.node 768 (.node 1024 (.node 7569408 (.leaf 56) (.node 1536 (.node 2048 (.node 15138816 (.leaf 61) (.node 3072 (.node 4096 (.node 1 (.leaf 4) (.node 3696 (.node 2465 (.node 4928 (.leaf 24) (.node 2 (.node 6078690 (.leaf 11) (.node 4930 (.leaf 15) (.node 2466 (.node 4932 (.leaf 12) (.node 7398 (.leaf 13) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 69)) (.leaf 68))) (.leaf 63)) (.leaf 62))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 4930 (.leaf 15) (.node 6 (.node 14790 (.leaf 29) (.node 2465 (.node 1 (.leaf 6) (.node 3696 (.node 6078690 (.leaf 11) (.node 2466 (.node 4932 (.leaf 12) (.node 7398 (.leaf 13) (.leaf 21))) (.leaf 66))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 2465 18228675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(2465) = 18228675 -/
theorem f2 (N : ℕ) : Forces 2465 N ↔ 18228675 ≤ N := by
  have := iff_of_upper 2465 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K2465
