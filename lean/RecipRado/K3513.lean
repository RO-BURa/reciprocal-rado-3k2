import RecipRado.Lower

/-! Certificate for k = 3513: every 2-colouring of [1, 37023507] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3513

def cls : List Iden := [
  ⟨1, 7024, [(1, 2), (3512, 7024)]⟩,
  ⟨1, 5268, [(1, 3), (3512, 5268)]⟩,
  ⟨1, 21084, [(7, 12), (1773, 7028), (1733, 10542)]⟩,
  ⟨1, 31617, [(20, 27), (2352, 10539), (1141, 31617)]⟩,
  ⟨1, 63234, [(40, 54), (2362, 10539), (1111, 31617)]⟩,
  ⟨1, 42156, [(879, 1171), (2610, 10539), (24, 14052)]⟩,
  ⟨1, 4096, [(583, 2048), (2930, 4096)]⟩,
  ⟨1, 42156, [(2008, 2342), (1497, 10539), (8, 14052)]⟩,
  ⟨1, 3087048, [(2634, 3512), (879, 3516)]⟩,
  ⟨1, 3513, [(3513, 3513)]⟩,
  ⟨2, 21072, [(1, 3), (3512, 21072)]⟩,
  ⟨2, 42156, [(2, 9), (1177, 10539), (2334, 14052)]⟩,
  ⟨2, 21677261592, [(878, 3512), (878, 3513), (1757, 24689364)]⟩,
  ⟨2, 7229866416, [(878, 3513), (879, 3516), (1756, 24675312)]⟩,
  ⟨2, 12344682, [(1756, 3513), (1757, 12344682)]⟩,
  ⟨2, 7028, [(1, 3514), (3512, 7028)]⟩,
  ⟨2, 10542, [(879, 3514), (2634, 10542)]⟩,
  ⟨2, 42156, [(1406, 4684), (2103, 10539), (4, 14052)]⟩,
  ⟨2, 7026, [(3513, 7026)]⟩,
  ⟨3, 42144, [(1, 4), (3512, 42144)]⟩,
  ⟨3, 21072, [(1, 6), (3512, 21072)]⟩,
  ⟨3, 37012968, [(1, 12), (878, 3513), (2634, 37012968)]⟩,
  ⟨3, 74047014, [(5, 54), (105, 1171), (1061, 7026), (2342, 37023507)]⟩,
  ⟨3, 21078, [(1, 3513), (1754, 7026), (1758, 21078)]⟩,
  ⟨3, 21084, [(2, 7028), (3511, 10542)]⟩,
  ⟨3, 10539, [(3513, 10539)]⟩,
  ⟨4, 42144, [(1, 6), (3512, 42144)]⟩,
  ⟨4, 21072, [(1, 5268), (876, 7024), (2636, 21072)]⟩,
  ⟨4, 74025936, [(1756, 10539), (1756, 21072), (1, 21078)]⟩,
  ⟨4, 14052, [(3513, 14052)]⟩,
  ⟨6, 84288, [(1, 8), (3512, 84288)]⟩,
  ⟨6, 42144, [(3511, 21072), (2, 42144)]⟩,
  ⟨6, 21078, [(3513, 21078)]⟩,
  ⟨8, 84288, [(1, 12), (3512, 84288)]⟩,
  ⟨8, 42144, [(1755, 21072), (1758, 42144)]⟩,
  ⟨9, 31617, [(3513, 31617)]⟩,
  ⟨12, 168576, [(1, 16), (3512, 168576)]⟩,
  ⟨12, 84288, [(3511, 42144), (2, 84288)]⟩,
  ⟨16, 168576, [(1, 24), (3512, 168576)]⟩,
  ⟨16, 84288, [(1755, 42144), (1758, 84288)]⟩,
  ⟨24, 337152, [(1, 32), (3512, 337152)]⟩,
  ⟨24, 168576, [(3511, 84288), (2, 168576)]⟩,
  ⟨27, 94851, [(3513, 94851)]⟩,
  ⟨32, 337152, [(1, 48), (3512, 337152)]⟩,
  ⟨32, 168576, [(1755, 84288), (1758, 168576)]⟩,
  ⟨48, 674304, [(1, 64), (3512, 674304)]⟩,
  ⟨48, 337152, [(3511, 168576), (2, 337152)]⟩,
  ⟨54, 189702, [(3513, 189702)]⟩,
  ⟨64, 674304, [(1, 96), (3512, 674304)]⟩,
  ⟨64, 337152, [(1755, 168576), (1758, 337152)]⟩,
  ⟨96, 1348608, [(1, 128), (3512, 1348608)]⟩,
  ⟨96, 674304, [(3511, 337152), (2, 674304)]⟩,
  ⟨128, 1348608, [(1, 192), (3512, 1348608)]⟩,
  ⟨128, 674304, [(1755, 337152), (1758, 674304)]⟩,
  ⟨192, 2697216, [(1, 256), (3512, 2697216)]⟩,
  ⟨192, 1348608, [(3511, 674304), (2, 1348608)]⟩,
  ⟨256, 2697216, [(1, 384), (3512, 2697216)]⟩,
  ⟨256, 1348608, [(1755, 674304), (1758, 1348608)]⟩,
  ⟨384, 5394432, [(1, 512), (3512, 5394432)]⟩,
  ⟨384, 2697216, [(3511, 1348608), (2, 2697216)]⟩,
  ⟨512, 5394432, [(1, 768), (3512, 5394432)]⟩,
  ⟨512, 2697216, [(1755, 1348608), (1758, 2697216)]⟩,
  ⟨768, 10788864, [(1, 1024), (3512, 10788864)]⟩,
  ⟨768, 5394432, [(3511, 2697216), (2, 5394432)]⟩,
  ⟨1024, 10788864, [(1, 1536), (3512, 10788864)]⟩,
  ⟨1024, 5394432, [(1755, 2697216), (1758, 5394432)]⟩,
  ⟨1171, 4113723, [(3513, 4113723)]⟩,
  ⟨1536, 21577728, [(1, 2048), (3512, 21577728)]⟩,
  ⟨1536, 10788864, [(3511, 5394432), (2, 10788864)]⟩,
  ⟨2048, 10788864, [(1755, 5394432), (1758, 10788864)]⟩,
  ⟨2342, 8227446, [(3513, 8227446)]⟩,
  ⟨3072, 21577728, [(3511, 10788864), (2, 21577728)]⟩,
  ⟨3512, 74025936, [(4, 21072), (8, 24675312), (3501, 37012968)]⟩,
  ⟨3514, 12344682, [(3513, 12344682)]⟩,
  ⟨4096, 21577728, [(1755, 10788864), (1758, 21577728)]⟩,
  ⟨4684, 16454892, [(3513, 16454892)]⟩,
  ⟨7026, 24689364, [(1, 12344682), (3512, 24689364)]⟩,
  ⟨10539, 37023507, [(3513, 37023507)]⟩
]

def tree : Tree := (.node 3 (.node 10539 (.leaf 25) (.node 37023507 (.node 21072 (.node 2 (.leaf 10) (.node 7026 (.node 6 (.leaf 20) (.node 21078 (.node 3513 (.leaf 23) (.node 1 (.node 5268 (.leaf 1) (.node 12344682 (.node 3514 (.leaf 73) (.node 7028 (.node 10542 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 9))) (.leaf 32))) (.leaf 18))) (.node 8 (.node 84288 (.node 6 (.leaf 30) (.node 42144 (.node 4 (.leaf 19) (.node 21078 (.node 14052 (.node 12 (.leaf 33) (.node 16 (.leaf 39) (.node 168576 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 337152 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 674304 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 1348608 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 2697216 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 5394432 (.node 768 (.leaf 63) (.node 1024 (.leaf 65) (.node 10788864 (.node 1536 (.leaf 68) (.node 2048 (.leaf 69) (.node 21577728 (.node 3072 (.leaf 71) (.node 4096 (.leaf 74) (.node 1 (.node 5268 (.leaf 1) (.node 3513 (.leaf 9) (.node 7024 (.node 2 (.leaf 0) (.node 12344682 (.node 7026 (.node 3514 (.leaf 73) (.node 7028 (.node 10542 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 67)))) (.leaf 62)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 29)) (.leaf 28))) (.leaf 31))) (.node 4 (.node 42144 (.leaf 19) (.node 14052 (.leaf 29) (.node 6 (.node 21078 (.leaf 32) (.node 12 (.node 16 (.node 168576 (.leaf 36) (.node 24 (.node 32 (.node 337152 (.leaf 40) (.node 48 (.node 64 (.node 674304 (.leaf 45) (.node 96 (.node 128 (.node 1348608 (.leaf 50) (.node 192 (.node 256 (.node 2697216 (.leaf 54) (.node 384 (.node 512 (.node 5394432 (.leaf 58) (.node 768 (.node 1024 (.node 10788864 (.leaf 62) (.node 1536 (.node 2048 (.node 21577728 (.leaf 67) (.node 3072 (.node 4096 (.node 1 (.leaf 6) (.node 1171 (.node 2342 (.node 3513 (.node 37012968 (.leaf 21) (.node 4113723 (.leaf 66) (.node 8227446 (.leaf 70) (.node 2 (.node 12344682 (.leaf 14) (.node 7026 (.leaf 18) (.node 3514 (.node 7028 (.leaf 15) (.node 10542 (.leaf 16) (.node 24689364 (.node 3512 (.leaf 12) (.node 3516 (.node 24675312 (.leaf 13) (.leaf 72)) (.leaf 8))) (.leaf 76)))) (.leaf 73)))) (.node 7024 (.node 9 (.node 4684 (.node 7026 (.node 54 (.leaf 22) (.node 31617 (.leaf 35) (.leaf 4))) (.leaf 18)) (.leaf 17)) (.leaf 11)) (.leaf 0)))))) (.leaf 9)) (.leaf 7)) (.leaf 5))) (.leaf 74)) (.leaf 71))) (.leaf 69)) (.leaf 68))) (.leaf 65)) (.leaf 63))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 31)))) (.node 21078 (.node 14052 (.node 6 (.leaf 32) (.node 42144 (.node 1 (.node 5268 (.leaf 1) (.node 3513 (.leaf 9) (.node 7024 (.node 2 (.leaf 0) (.node 12344682 (.node 7026 (.node 3514 (.leaf 73) (.node 7028 (.node 10542 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.node 3513 (.node 7026 (.leaf 23) (.node 2 (.node 12344682 (.leaf 14) (.node 3514 (.node 7028 (.leaf 15) (.node 10542 (.leaf 16) (.node 12 (.node 37012968 (.leaf 21) (.node 24689364 (.node 3512 (.leaf 12) (.node 3516 (.node 24675312 (.leaf 13) (.leaf 72)) (.leaf 8))) (.leaf 76))) (.leaf 2)))) (.leaf 73))) (.leaf 18))) (.leaf 9))) (.leaf 26))) (.leaf 29)) (.leaf 28)))) (.node 42144 (.node 4 (.leaf 19) (.node 21078 (.node 14052 (.node 6 (.leaf 32) (.node 84288 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 168576 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 337152 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 674304 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 1348608 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 2697216 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 5394432 (.node 768 (.leaf 63) (.node 1024 (.leaf 65) (.node 10788864 (.node 1536 (.leaf 68) (.node 2048 (.leaf 69) (.node 21577728 (.node 3072 (.leaf 71) (.node 4096 (.leaf 74) (.node 1 (.node 5268 (.leaf 1) (.node 3513 (.leaf 9) (.node 7024 (.node 2 (.leaf 0) (.node 12344682 (.node 7026 (.node 3514 (.leaf 73) (.node 7028 (.node 10542 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 67)))) (.leaf 62)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 30))) (.leaf 29)) (.leaf 28))) (.leaf 34)))) (.leaf 77))) (.node 10539 (.node 37023507 (.leaf 77) (.node 21072 (.node 8 (.node 42144 (.leaf 34) (.node 4 (.node 21078 (.leaf 28) (.node 14052 (.leaf 29) (.node 6 (.node 84288 (.leaf 30) (.node 12 (.node 16 (.node 168576 (.leaf 36) (.node 24 (.node 32 (.node 337152 (.leaf 40) (.node 48 (.node 64 (.node 674304 (.leaf 45) (.node 96 (.node 128 (.node 1348608 (.leaf 50) (.node 192 (.node 256 (.node 2697216 (.leaf 54) (.node 384 (.node 512 (.node 5394432 (.leaf 58) (.node 768 (.node 1024 (.node 10788864 (.leaf 62) (.node 1536 (.node 2048 (.node 21577728 (.leaf 67) (.node 3072 (.node 4096 (.node 1 (.leaf 6) (.node 5268 (.node 3513 (.node 7024 (.leaf 27) (.node 2 (.node 12344682 (.leaf 14) (.node 7026 (.leaf 18) (.node 3514 (.node 7028 (.leaf 15) (.node 10542 (.leaf 16) (.leaf 24))) (.leaf 73)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 74)) (.leaf 71))) (.leaf 69)) (.leaf 68))) (.leaf 65)) (.leaf 63))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 32)))) (.leaf 19))) (.node 84288 (.node 4 (.node 21078 (.leaf 28) (.node 14052 (.leaf 29) (.node 6 (.node 42144 (.leaf 26) (.node 1 (.node 3513 (.leaf 9) (.node 7026 (.node 2 (.leaf 18) (.node 12344682 (.node 3514 (.leaf 73) (.node 7028 (.node 10542 (.node 12 (.leaf 2) (.node 37012968 (.node 24689364 (.leaf 76) (.node 3512 (.node 3516 (.leaf 8) (.node 24675312 (.leaf 72) (.leaf 13))) (.leaf 12))) (.leaf 21))) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 23))) (.node 5268 (.node 3513 (.node 7024 (.leaf 27) (.node 2 (.node 12344682 (.leaf 14) (.node 7026 (.leaf 18) (.node 3514 (.node 7028 (.leaf 15) (.node 10542 (.leaf 16) (.leaf 24))) (.leaf 73)))) (.leaf 0))) (.leaf 9)) (.leaf 1)))) (.leaf 32)))) (.node 42144 (.node 14052 (.node 6 (.leaf 31) (.node 21078 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 168576 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 337152 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 674304 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 1348608 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 2697216 (.node 384 (.leaf 59) (.node 512 (.leaf 61) (.node 5394432 (.node 768 (.leaf 63) (.node 1024 (.leaf 65) (.node 10788864 (.node 1536 (.leaf 68) (.node 2048 (.leaf 69) (.node 21577728 (.node 3072 (.leaf 71) (.node 4096 (.leaf 74) (.node 1 (.node 1171 (.leaf 5) (.node 2342 (.leaf 7) (.node 3513 (.leaf 9) (.node 37012968 (.node 4113723 (.node 8227446 (.node 2 (.node 7024 (.leaf 0) (.node 9 (.leaf 11) (.node 4684 (.leaf 17) (.node 7026 (.leaf 18) (.node 54 (.node 31617 (.leaf 4) (.leaf 35)) (.leaf 22)))))) (.node 12344682 (.node 7026 (.node 3514 (.leaf 73) (.node 7028 (.node 10542 (.node 24689364 (.leaf 76) (.node 3512 (.node 3516 (.leaf 8) (.node 24675312 (.leaf 72) (.leaf 13))) (.leaf 12))) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 70)) (.leaf 66)) (.leaf 21))))) (.leaf 6)))) (.leaf 67)))) (.leaf 62)))) (.leaf 58)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32))) (.leaf 29)) (.leaf 19))) (.node 6 (.node 42144 (.leaf 31) (.node 4 (.node 21078 (.leaf 28) (.node 14052 (.leaf 29) (.node 12 (.node 16 (.node 168576 (.leaf 36) (.node 24 (.node 32 (.node 337152 (.leaf 40) (.node 48 (.node 64 (.node 674304 (.leaf 45) (.node 96 (.node 128 (.node 1348608 (.leaf 50) (.node 192 (.node 256 (.node 2697216 (.leaf 54) (.node 384 (.node 512 (.node 5394432 (.leaf 58) (.node 768 (.node 1024 (.node 10788864 (.leaf 62) (.node 1536 (.node 2048 (.node 21577728 (.leaf 67) (.node 3072 (.node 4096 (.node 1 (.leaf 6) (.node 5268 (.node 3513 (.node 7024 (.leaf 27) (.node 2 (.node 12344682 (.leaf 14) (.node 7026 (.leaf 18) (.node 3514 (.node 7028 (.leaf 15) (.node 10542 (.leaf 16) (.leaf 24))) (.leaf 73)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 74)) (.leaf 71))) (.leaf 69)) (.leaf 68))) (.leaf 65)) (.leaf 63))) (.leaf 61)) (.leaf 59))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 33)))) (.leaf 19))) (.leaf 30)))) (.node 2 (.node 7026 (.leaf 18) (.node 6 (.node 21078 (.leaf 32) (.node 3513 (.node 1 (.leaf 9) (.node 5268 (.node 12344682 (.leaf 14) (.node 3514 (.node 7028 (.leaf 15) (.node 10542 (.leaf 16) (.leaf 24))) (.leaf 73))) (.leaf 1))) (.leaf 23))) (.leaf 20))) (.leaf 10)))) (.leaf 25)))

theorem upper : Forces 3513 37023507 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3513) = 37023507 -/
theorem f2 (N : ℕ) : Forces 3513 N ↔ 37023507 ≤ N := by
  have := iff_of_upper 3513 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3513
