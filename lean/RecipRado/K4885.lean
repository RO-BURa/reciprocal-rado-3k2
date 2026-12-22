import RecipRado.Lower

/-! Certificate for k = 4885: every 2-colouring of [1, 71589675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K4885

def cls : List Iden := [
  ⟨1, 9768, [(1, 2), (4884, 9768)]⟩,
  ⟨1, 7326, [(1, 3), (4884, 7326)]⟩,
  ⟨1, 29316, [(7, 12), (2459, 9772), (2419, 14658)]⟩,
  ⟨1, 2344800, [(1920, 2400), (2829, 14655), (136, 19540)]⟩,
  ⟨1, 8192, [(3307, 4096), (1578, 8192)]⟩,
  ⟨1, 5968248, [(3663, 4884), (1222, 4888)]⟩,
  ⟨1, 4885, [(4885, 4885)]⟩,
  ⟨2, 29304, [(1, 3), (4884, 29304)]⟩,
  ⟨2, 4689600, [(1200, 4800), (3600, 14655), (85, 19540)]⟩,
  ⟨2, 58285924620, [(1221, 4884), (1221, 4885), (2443, 47736220)]⟩,
  ⟨2, 29154891480, [(1221, 4885), (1222, 4888), (2442, 47716680)]⟩,
  ⟨2, 23868110, [(2442, 4885), (2443, 23868110)]⟩,
  ⟨2, 9772, [(1, 4886), (4884, 9772)]⟩,
  ⟨2, 14658, [(1222, 4886), (3663, 14658)]⟩,
  ⟨2, 58620, [(1629, 5862), (3252, 14655), (4, 19540)]⟩,
  ⟨2, 9770, [(4885, 9770)]⟩,
  ⟨3, 58608, [(1, 4), (4884, 58608)]⟩,
  ⟨3, 29304, [(1, 6), (4884, 29304)]⟩,
  ⟨3, 71575020, [(1, 12), (1221, 4885), (3663, 71575020)]⟩,
  ⟨3, 4581739200, [(651, 2400), (170, 4800), (156, 5862), (3908, 71589675)]⟩,
  ⟨3, 29310, [(1, 4885), (2440, 9770), (2444, 29310)]⟩,
  ⟨3, 29316, [(2, 9772), (4883, 14658)]⟩,
  ⟨3, 14655, [(4885, 14655)]⟩,
  ⟨4, 58608, [(1, 6), (4884, 58608)]⟩,
  ⟨4, 29304, [(1, 7326), (1219, 9768), (3665, 29304)]⟩,
  ⟨4, 143150040, [(2442, 14655), (2442, 29304), (1, 29310)]⟩,
  ⟨4, 19540, [(4885, 19540)]⟩,
  ⟨6, 117216, [(1, 8), (4884, 117216)]⟩,
  ⟨6, 58608, [(4883, 29304), (2, 58608)]⟩,
  ⟨6, 29310, [(4885, 29310)]⟩,
  ⟨8, 117216, [(1, 12), (4884, 117216)]⟩,
  ⟨8, 58608, [(2441, 29304), (2444, 58608)]⟩,
  ⟨12, 234432, [(1, 16), (4884, 234432)]⟩,
  ⟨12, 117216, [(4883, 58608), (2, 117216)]⟩,
  ⟨16, 234432, [(1, 24), (4884, 234432)]⟩,
  ⟨16, 117216, [(2441, 58608), (2444, 117216)]⟩,
  ⟨24, 468864, [(1, 32), (4884, 468864)]⟩,
  ⟨24, 234432, [(4883, 117216), (2, 234432)]⟩,
  ⟨32, 468864, [(1, 48), (4884, 468864)]⟩,
  ⟨32, 234432, [(2441, 117216), (2444, 234432)]⟩,
  ⟨48, 937728, [(1, 64), (4884, 937728)]⟩,
  ⟨48, 468864, [(4883, 234432), (2, 468864)]⟩,
  ⟨64, 937728, [(1, 96), (4884, 937728)]⟩,
  ⟨64, 468864, [(2441, 234432), (2444, 468864)]⟩,
  ⟨96, 1875456, [(1, 128), (4884, 1875456)]⟩,
  ⟨96, 937728, [(4883, 468864), (2, 937728)]⟩,
  ⟨128, 1875456, [(1, 192), (4884, 1875456)]⟩,
  ⟨128, 937728, [(2441, 468864), (2444, 937728)]⟩,
  ⟨192, 3750912, [(1, 256), (4884, 3750912)]⟩,
  ⟨192, 1875456, [(4883, 937728), (2, 1875456)]⟩,
  ⟨256, 3750912, [(1, 384), (4884, 3750912)]⟩,
  ⟨256, 1875456, [(2441, 937728), (2444, 1875456)]⟩,
  ⟨384, 7501824, [(1, 512), (4884, 7501824)]⟩,
  ⟨384, 3750912, [(4883, 1875456), (2, 3750912)]⟩,
  ⟨512, 7501824, [(1, 768), (4884, 7501824)]⟩,
  ⟨512, 3750912, [(2441, 1875456), (2444, 3750912)]⟩,
  ⟨768, 15003648, [(1, 1024), (4884, 15003648)]⟩,
  ⟨768, 7501824, [(4883, 3750912), (2, 7501824)]⟩,
  ⟨1024, 15003648, [(1, 1536), (4884, 15003648)]⟩,
  ⟨1024, 7501824, [(2441, 3750912), (2444, 7501824)]⟩,
  ⟨1536, 30007296, [(1, 2048), (4884, 30007296)]⟩,
  ⟨1536, 15003648, [(4883, 7501824), (2, 15003648)]⟩,
  ⟨2048, 30007296, [(1, 3072), (4884, 30007296)]⟩,
  ⟨2048, 15003648, [(2441, 7501824), (2444, 15003648)]⟩,
  ⟨2400, 11724000, [(4885, 11724000)]⟩,
  ⟨3072, 60014592, [(1, 4096), (4884, 60014592)]⟩,
  ⟨3072, 30007296, [(4883, 15003648), (2, 30007296)]⟩,
  ⟨4096, 30007296, [(2441, 15003648), (2444, 30007296)]⟩,
  ⟨4800, 23448000, [(4885, 23448000)]⟩,
  ⟨4884, 143150040, [(4, 29304), (8, 47716680), (4873, 71575020)]⟩,
  ⟨4886, 23868110, [(4885, 23868110)]⟩,
  ⟨5862, 28635870, [(4885, 28635870)]⟩,
  ⟨6144, 60014592, [(4883, 30007296), (2, 60014592)]⟩,
  ⟨8192, 60014592, [(2441, 30007296), (2444, 60014592)]⟩,
  ⟨9770, 47736220, [(1, 23868110), (4884, 47736220)]⟩,
  ⟨14655, 71589675, [(4885, 71589675)]⟩
]

def tree : Tree := (.node 3 (.node 14655 (.leaf 22) (.node 71589675 (.node 29304 (.node 2 (.leaf 7) (.node 9770 (.node 6 (.leaf 17) (.node 29310 (.node 4885 (.leaf 20) (.node 1 (.node 7326 (.leaf 1) (.node 23868110 (.node 4886 (.leaf 70) (.node 9772 (.node 14658 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 11))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 117216 (.node 6 (.leaf 27) (.node 58608 (.node 4 (.leaf 16) (.node 29310 (.node 19540 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 234432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 468864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 937728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1875456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3750912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 7501824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 15003648 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 30007296 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 60014592 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 7326 (.leaf 1) (.node 4885 (.leaf 6) (.node 9768 (.node 2 (.leaf 0) (.node 23868110 (.node 9770 (.node 4886 (.leaf 70) (.node 9772 (.node 14658 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 24)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 58608 (.leaf 16) (.node 19540 (.leaf 26) (.node 6 (.node 29310 (.leaf 29) (.node 12 (.node 16 (.node 234432 (.leaf 32) (.node 24 (.node 32 (.node 468864 (.leaf 36) (.node 48 (.node 64 (.node 937728 (.leaf 40) (.node 96 (.node 128 (.node 1875456 (.leaf 44) (.node 192 (.node 256 (.node 3750912 (.leaf 48) (.node 384 (.node 512 (.node 7501824 (.leaf 52) (.node 768 (.node 1024 (.node 15003648 (.leaf 56) (.node 1536 (.node 2048 (.node 30007296 (.leaf 60) (.node 3072 (.node 4096 (.node 60014592 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 2400 (.node 4885 (.node 71575020 (.leaf 18) (.node 11724000 (.leaf 64) (.node 2 (.node 23868110 (.leaf 11) (.node 9770 (.leaf 15) (.node 4886 (.node 9772 (.leaf 12) (.node 14658 (.leaf 13) (.node 47736220 (.node 4884 (.leaf 9) (.node 4888 (.node 47716680 (.leaf 10) (.leaf 69)) (.leaf 5))) (.leaf 74)))) (.leaf 70)))) (.node 9768 (.node 4800 (.node 5862 (.leaf 19) (.leaf 14)) (.leaf 8)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 29310 (.node 19540 (.node 6 (.leaf 29) (.node 58608 (.node 1 (.node 7326 (.leaf 1) (.node 4885 (.leaf 6) (.node 9768 (.node 2 (.leaf 0) (.node 23868110 (.node 9770 (.node 4886 (.leaf 70) (.node 9772 (.node 14658 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 24)))) (.node 4885 (.node 9770 (.leaf 20) (.node 2 (.node 23868110 (.leaf 11) (.node 4886 (.node 9772 (.leaf 12) (.node 14658 (.leaf 13) (.node 12 (.node 71575020 (.leaf 18) (.node 47736220 (.node 4884 (.leaf 9) (.node 4888 (.node 47716680 (.leaf 10) (.leaf 69)) (.leaf 5))) (.leaf 74))) (.leaf 2)))) (.leaf 70))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 58608 (.node 4 (.leaf 16) (.node 29310 (.node 19540 (.node 6 (.leaf 29) (.node 117216 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 234432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 468864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 937728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1875456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3750912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 7501824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 15003648 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 30007296 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 60014592 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 7326 (.leaf 1) (.node 4885 (.leaf 6) (.node 9768 (.node 2 (.leaf 0) (.node 23868110 (.node 9770 (.node 4886 (.leaf 70) (.node 9772 (.node 14658 (.leaf 21) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 24)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 75))) (.node 14655 (.node 71589675 (.leaf 75) (.node 29304 (.node 8 (.node 58608 (.leaf 31) (.node 4 (.node 29310 (.leaf 25) (.node 19540 (.leaf 26) (.node 6 (.node 117216 (.leaf 27) (.node 12 (.node 16 (.node 234432 (.leaf 32) (.node 24 (.node 32 (.node 468864 (.leaf 36) (.node 48 (.node 64 (.node 937728 (.leaf 40) (.node 96 (.node 128 (.node 1875456 (.leaf 44) (.node 192 (.node 256 (.node 3750912 (.leaf 48) (.node 384 (.node 512 (.node 7501824 (.leaf 52) (.node 768 (.node 1024 (.node 15003648 (.leaf 56) (.node 1536 (.node 2048 (.node 30007296 (.leaf 60) (.node 3072 (.node 4096 (.node 60014592 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 7326 (.node 4885 (.node 9768 (.leaf 24) (.node 2 (.node 23868110 (.leaf 11) (.node 9770 (.leaf 15) (.node 4886 (.node 9772 (.leaf 12) (.node 14658 (.leaf 13) (.leaf 21))) (.leaf 70)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 117216 (.node 4 (.node 29310 (.leaf 25) (.node 19540 (.leaf 26) (.node 6 (.node 58608 (.leaf 23) (.node 1 (.node 4885 (.leaf 6) (.node 9770 (.node 2 (.leaf 15) (.node 23868110 (.node 4886 (.leaf 70) (.node 9772 (.node 14658 (.node 12 (.leaf 2) (.node 71575020 (.node 47736220 (.leaf 74) (.node 4884 (.node 4888 (.leaf 5) (.node 47716680 (.leaf 69) (.leaf 10))) (.leaf 9))) (.leaf 18))) (.leaf 13)) (.leaf 12))) (.leaf 11))) (.leaf 20))) (.node 7326 (.node 4885 (.node 9768 (.leaf 24) (.node 2 (.node 23868110 (.leaf 11) (.node 9770 (.leaf 15) (.node 4886 (.node 9772 (.leaf 12) (.node 14658 (.leaf 13) (.leaf 21))) (.leaf 70)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 58608 (.node 19540 (.node 6 (.leaf 28) (.node 29310 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 234432 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 468864 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 937728 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1875456 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3750912 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 7501824 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 15003648 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 30007296 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 60014592 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 2400 (.leaf 3) (.node 4885 (.leaf 6) (.node 71575020 (.node 11724000 (.node 2 (.node 9768 (.leaf 0) (.node 4800 (.leaf 8) (.node 5862 (.leaf 14) (.leaf 19)))) (.node 23868110 (.node 9770 (.node 4886 (.leaf 70) (.node 9772 (.node 14658 (.node 47736220 (.leaf 74) (.node 4884 (.node 4888 (.leaf 5) (.node 47716680 (.leaf 69) (.leaf 10))) (.leaf 9))) (.leaf 13)) (.leaf 12))) (.leaf 15)) (.leaf 11))) (.leaf 64)) (.leaf 18)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 58608 (.leaf 28) (.node 4 (.node 29310 (.leaf 25) (.node 19540 (.leaf 26) (.node 12 (.node 16 (.node 234432 (.leaf 32) (.node 24 (.node 32 (.node 468864 (.leaf 36) (.node 48 (.node 64 (.node 937728 (.leaf 40) (.node 96 (.node 128 (.node 1875456 (.leaf 44) (.node 192 (.node 256 (.node 3750912 (.leaf 48) (.node 384 (.node 512 (.node 7501824 (.leaf 52) (.node 768 (.node 1024 (.node 15003648 (.leaf 56) (.node 1536 (.node 2048 (.node 30007296 (.leaf 60) (.node 3072 (.node 4096 (.node 60014592 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 7326 (.node 4885 (.node 9768 (.leaf 24) (.node 2 (.node 23868110 (.leaf 11) (.node 9770 (.leaf 15) (.node 4886 (.node 9772 (.leaf 12) (.node 14658 (.leaf 13) (.leaf 21))) (.leaf 70)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 9770 (.leaf 15) (.node 6 (.node 29310 (.leaf 29) (.node 4885 (.node 1 (.leaf 6) (.node 7326 (.node 23868110 (.leaf 11) (.node 4886 (.node 9772 (.leaf 12) (.node 14658 (.leaf 13) (.leaf 21))) (.leaf 70))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 4885 71589675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(4885) = 71589675 -/
theorem f2 (N : ℕ) : Forces 4885 N ↔ 71589675 ≤ N := by
  have := iff_of_upper 4885 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K4885
