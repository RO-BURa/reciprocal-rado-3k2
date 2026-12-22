import RecipRado.Lower

/-! Certificate for k = 1145: every 2-colouring of [1, 3933075] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1145

def cls : List Iden := [
  ⟨1, 2288, [(1, 2), (1144, 2288)]⟩,
  ⟨1, 1716, [(1, 3), (1144, 1716)]⟩,
  ⟨1, 6876, [(7, 12), (589, 2292), (549, 3438)]⟩,
  ⟨1, 137400, [(490, 600), (554, 3435), (101, 4580)]⟩,
  ⟨1, 2048, [(903, 1024), (242, 2048)]⟩,
  ⟨1, 328328, [(858, 1144), (287, 1148)]⟩,
  ⟨1, 1145, [(1145, 1145)]⟩,
  ⟨2, 6864, [(1, 3), (1144, 6864)]⟩,
  ⟨2, 750561240, [(286, 1144), (286, 1145), (573, 2624340)]⟩,
  ⟨2, 751871120, [(286, 1145), (287, 1148), (572, 2619760)]⟩,
  ⟨2, 1312170, [(572, 1145), (573, 1312170)]⟩,
  ⟨2, 2292, [(1, 1146), (1144, 2292)]⟩,
  ⟨2, 3438, [(287, 1146), (858, 3438)]⟩,
  ⟨2, 274800, [(320, 1200), (731, 3435), (94, 4580)]⟩,
  ⟨2, 13740, [(382, 1374), (761, 3435), (2, 4580)]⟩,
  ⟨2, 2290, [(1145, 2290)]⟩,
  ⟨3, 13728, [(1, 4), (1144, 13728)]⟩,
  ⟨3, 6864, [(1, 6), (1144, 6864)]⟩,
  ⟨3, 3929640, [(1, 12), (286, 1145), (858, 3929640)]⟩,
  ⟨3, 62929200, [(173, 600), (38, 1200), (18, 1374), (916, 3933075)]⟩,
  ⟨3, 6870, [(1, 1145), (570, 2290), (574, 6870)]⟩,
  ⟨3, 6876, [(2, 2292), (1143, 3438)]⟩,
  ⟨3, 3435, [(1145, 3435)]⟩,
  ⟨4, 13728, [(1, 6), (1144, 13728)]⟩,
  ⟨4, 6864, [(1, 1716), (284, 2288), (860, 6864)]⟩,
  ⟨4, 7859280, [(572, 3435), (572, 6864), (1, 6870)]⟩,
  ⟨4, 4580, [(1145, 4580)]⟩,
  ⟨6, 27456, [(1, 8), (1144, 27456)]⟩,
  ⟨6, 13728, [(1143, 6864), (2, 13728)]⟩,
  ⟨6, 6870, [(1145, 6870)]⟩,
  ⟨8, 27456, [(1, 12), (1144, 27456)]⟩,
  ⟨8, 13728, [(571, 6864), (574, 13728)]⟩,
  ⟨12, 54912, [(1, 16), (1144, 54912)]⟩,
  ⟨12, 27456, [(1143, 13728), (2, 27456)]⟩,
  ⟨16, 54912, [(1, 24), (1144, 54912)]⟩,
  ⟨16, 27456, [(571, 13728), (574, 27456)]⟩,
  ⟨24, 109824, [(1, 32), (1144, 109824)]⟩,
  ⟨24, 54912, [(1143, 27456), (2, 54912)]⟩,
  ⟨32, 109824, [(1, 48), (1144, 109824)]⟩,
  ⟨32, 54912, [(571, 27456), (574, 54912)]⟩,
  ⟨48, 219648, [(1, 64), (1144, 219648)]⟩,
  ⟨48, 109824, [(1143, 54912), (2, 109824)]⟩,
  ⟨64, 219648, [(1, 96), (1144, 219648)]⟩,
  ⟨64, 109824, [(571, 54912), (574, 109824)]⟩,
  ⟨96, 439296, [(1, 128), (1144, 439296)]⟩,
  ⟨96, 219648, [(1143, 109824), (2, 219648)]⟩,
  ⟨128, 439296, [(1, 192), (1144, 439296)]⟩,
  ⟨128, 219648, [(571, 109824), (574, 219648)]⟩,
  ⟨192, 878592, [(1, 256), (1144, 878592)]⟩,
  ⟨192, 439296, [(1143, 219648), (2, 439296)]⟩,
  ⟨256, 878592, [(1, 384), (1144, 878592)]⟩,
  ⟨256, 439296, [(571, 219648), (574, 439296)]⟩,
  ⟨384, 1757184, [(1, 512), (1144, 1757184)]⟩,
  ⟨384, 878592, [(1143, 439296), (2, 878592)]⟩,
  ⟨512, 1757184, [(1, 768), (1144, 1757184)]⟩,
  ⟨512, 878592, [(571, 439296), (574, 878592)]⟩,
  ⟨600, 687000, [(1145, 687000)]⟩,
  ⟨768, 3514368, [(1, 1024), (1144, 3514368)]⟩,
  ⟨768, 1757184, [(1143, 878592), (2, 1757184)]⟩,
  ⟨1024, 1757184, [(571, 878592), (574, 1757184)]⟩,
  ⟨1144, 7859280, [(4, 6864), (8, 2619760), (1133, 3929640)]⟩,
  ⟨1146, 1312170, [(1145, 1312170)]⟩,
  ⟨1200, 1374000, [(1145, 1374000)]⟩,
  ⟨1374, 1573230, [(1145, 1573230)]⟩,
  ⟨1536, 3514368, [(1143, 1757184), (2, 3514368)]⟩,
  ⟨2048, 3514368, [(571, 1757184), (574, 3514368)]⟩,
  ⟨2290, 2624340, [(1, 1312170), (1144, 2624340)]⟩,
  ⟨3435, 3933075, [(1145, 3933075)]⟩
]

def tree : Tree := (.node 3 (.node 3435 (.leaf 22) (.node 3933075 (.node 6864 (.node 2 (.leaf 7) (.node 2290 (.node 6 (.leaf 17) (.node 6870 (.node 1145 (.leaf 20) (.node 1 (.node 1716 (.leaf 1) (.node 1312170 (.node 1146 (.leaf 61) (.node 2292 (.node 3438 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 27456 (.node 6 (.leaf 27) (.node 13728 (.node 4 (.leaf 16) (.node 6870 (.node 4580 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 54912 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 109824 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 219648 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 439296 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 878592 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 1757184 (.node 768 (.leaf 58) (.node 1024 (.leaf 59) (.node 3514368 (.node 1536 (.leaf 64) (.node 2048 (.leaf 65) (.node 1 (.node 1716 (.leaf 1) (.node 1145 (.leaf 6) (.node 2288 (.node 2 (.leaf 0) (.node 1312170 (.node 2290 (.node 1146 (.leaf 61) (.node 2292 (.node 3438 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 57)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 13728 (.leaf 16) (.node 4580 (.leaf 26) (.node 6 (.node 6870 (.leaf 29) (.node 12 (.node 16 (.node 54912 (.leaf 32) (.node 24 (.node 32 (.node 109824 (.leaf 36) (.node 48 (.node 64 (.node 219648 (.leaf 40) (.node 96 (.node 128 (.node 439296 (.leaf 44) (.node 192 (.node 256 (.node 878592 (.leaf 48) (.node 384 (.node 512 (.node 1757184 (.leaf 52) (.node 768 (.node 1024 (.node 3514368 (.leaf 57) (.node 1536 (.node 2048 (.node 1 (.leaf 4) (.node 600 (.node 1145 (.node 3929640 (.leaf 18) (.node 687000 (.leaf 56) (.node 2 (.node 1312170 (.leaf 10) (.node 2290 (.leaf 15) (.node 1146 (.node 2292 (.leaf 11) (.node 3438 (.leaf 12) (.node 2624340 (.node 1144 (.leaf 8) (.node 1148 (.node 2619760 (.leaf 9) (.leaf 60)) (.leaf 5))) (.leaf 66)))) (.leaf 61)))) (.node 2288 (.node 1200 (.node 1374 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 65)) (.leaf 64))) (.leaf 59)) (.leaf 58))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 6870 (.node 4580 (.node 6 (.leaf 29) (.node 13728 (.node 1 (.node 1716 (.leaf 1) (.node 1145 (.leaf 6) (.node 2288 (.node 2 (.leaf 0) (.node 1312170 (.node 2290 (.node 1146 (.leaf 61) (.node 2292 (.node 3438 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 1145 (.node 2290 (.leaf 20) (.node 2 (.node 1312170 (.leaf 10) (.node 1146 (.node 2292 (.leaf 11) (.node 3438 (.leaf 12) (.node 12 (.node 3929640 (.leaf 18) (.node 2624340 (.node 1144 (.leaf 8) (.node 1148 (.node 2619760 (.leaf 9) (.leaf 60)) (.leaf 5))) (.leaf 66))) (.leaf 2)))) (.leaf 61))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 13728 (.node 4 (.leaf 16) (.node 6870 (.node 4580 (.node 6 (.leaf 29) (.node 27456 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 54912 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 109824 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 219648 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 439296 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 878592 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 1757184 (.node 768 (.leaf 58) (.node 1024 (.leaf 59) (.node 3514368 (.node 1536 (.leaf 64) (.node 2048 (.leaf 65) (.node 1 (.node 1716 (.leaf 1) (.node 1145 (.leaf 6) (.node 2288 (.node 2 (.leaf 0) (.node 1312170 (.node 2290 (.node 1146 (.leaf 61) (.node 2292 (.node 3438 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 57)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 67))) (.node 3435 (.node 3933075 (.leaf 67) (.node 6864 (.node 8 (.node 13728 (.leaf 31) (.node 4 (.node 6870 (.leaf 25) (.node 4580 (.leaf 26) (.node 6 (.node 27456 (.leaf 27) (.node 12 (.node 16 (.node 54912 (.leaf 32) (.node 24 (.node 32 (.node 109824 (.leaf 36) (.node 48 (.node 64 (.node 219648 (.leaf 40) (.node 96 (.node 128 (.node 439296 (.leaf 44) (.node 192 (.node 256 (.node 878592 (.leaf 48) (.node 384 (.node 512 (.node 1757184 (.leaf 52) (.node 768 (.node 1024 (.node 3514368 (.leaf 57) (.node 1536 (.node 2048 (.node 1 (.leaf 4) (.node 1716 (.node 1145 (.node 2288 (.leaf 24) (.node 2 (.node 1312170 (.leaf 10) (.node 2290 (.leaf 15) (.node 1146 (.node 2292 (.leaf 11) (.node 3438 (.leaf 12) (.leaf 21))) (.leaf 61)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 65)) (.leaf 64))) (.leaf 59)) (.leaf 58))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 27456 (.node 4 (.node 6870 (.leaf 25) (.node 4580 (.leaf 26) (.node 6 (.node 13728 (.leaf 23) (.node 1 (.node 1145 (.leaf 6) (.node 2290 (.node 2 (.leaf 15) (.node 1312170 (.node 1146 (.leaf 61) (.node 2292 (.node 3438 (.node 12 (.leaf 2) (.node 3929640 (.node 2624340 (.leaf 66) (.node 1144 (.node 1148 (.leaf 5) (.node 2619760 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 1716 (.node 1145 (.node 2288 (.leaf 24) (.node 2 (.node 1312170 (.leaf 10) (.node 2290 (.leaf 15) (.node 1146 (.node 2292 (.leaf 11) (.node 3438 (.leaf 12) (.leaf 21))) (.leaf 61)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 13728 (.node 4580 (.node 6 (.leaf 28) (.node 6870 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 54912 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 109824 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 219648 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 439296 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 878592 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 1757184 (.node 768 (.leaf 58) (.node 1024 (.leaf 59) (.node 3514368 (.node 1536 (.leaf 64) (.node 2048 (.leaf 65) (.node 1 (.node 600 (.leaf 3) (.node 1145 (.leaf 6) (.node 3929640 (.node 687000 (.node 2 (.node 2288 (.leaf 0) (.node 1200 (.leaf 13) (.node 1374 (.leaf 14) (.leaf 19)))) (.node 1312170 (.node 2290 (.node 1146 (.leaf 61) (.node 2292 (.node 3438 (.node 2624340 (.leaf 66) (.node 1144 (.node 1148 (.leaf 5) (.node 2619760 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 56)) (.leaf 18)))) (.leaf 4)))) (.leaf 57)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 13728 (.leaf 28) (.node 4 (.node 6870 (.leaf 25) (.node 4580 (.leaf 26) (.node 12 (.node 16 (.node 54912 (.leaf 32) (.node 24 (.node 32 (.node 109824 (.leaf 36) (.node 48 (.node 64 (.node 219648 (.leaf 40) (.node 96 (.node 128 (.node 439296 (.leaf 44) (.node 192 (.node 256 (.node 878592 (.leaf 48) (.node 384 (.node 512 (.node 1757184 (.leaf 52) (.node 768 (.node 1024 (.node 3514368 (.leaf 57) (.node 1536 (.node 2048 (.node 1 (.leaf 4) (.node 1716 (.node 1145 (.node 2288 (.leaf 24) (.node 2 (.node 1312170 (.leaf 10) (.node 2290 (.leaf 15) (.node 1146 (.node 2292 (.leaf 11) (.node 3438 (.leaf 12) (.leaf 21))) (.leaf 61)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 65)) (.leaf 64))) (.leaf 59)) (.leaf 58))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 2290 (.leaf 15) (.node 6 (.node 6870 (.leaf 29) (.node 1145 (.node 1 (.leaf 6) (.node 1716 (.node 1312170 (.leaf 10) (.node 1146 (.node 2292 (.leaf 11) (.node 3438 (.leaf 12) (.leaf 21))) (.leaf 61))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 1145 3933075 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1145) = 3933075 -/
theorem f2 (N : ℕ) : Forces 1145 N ↔ 3933075 ≤ N := by
  have := iff_of_upper 1145 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1145
