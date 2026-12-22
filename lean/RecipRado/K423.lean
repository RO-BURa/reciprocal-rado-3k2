import RecipRado.Lower

/-! Certificate for k = 423: every 2-colouring of [1, 536787] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000

namespace RecipRado.K423

def cls : List Iden := [
  ⟨2, 54144, [(1, 3), (187, 1152), (235, 54144)]⟩,
  ⟨2, 60912, [(1, 3), (278, 1692), (144, 60912)]⟩,
  ⟨2, 22842, [(4, 9), (50, 1269), (369, 22842)]⟩,
  ⟨2, 182736, [(13, 27), (104, 20304), (306, 22842)]⟩,
  ⟨1, 9216, [(1, 3), (102, 288), (320, 1024)]⟩,
  ⟨1, 972, [(1, 3), (226, 486), (196, 972)]⟩,
  ⟨1, 1152, [(1, 3), (346, 576), (76, 1152)]⟩,
  ⟨1, 60912, [(6, 12), (93, 188), (324, 60912)]⟩,
  ⟨1, 60912, [(7, 16), (181, 324), (235, 60912)]⟩,
  ⟨1, 60912, [(15, 16), (309, 5076), (99, 60912)]⟩,
  ⟨1, 487296, [(20, 24), (211, 1269), (192, 487296)]⟩,
  ⟨1, 324864, [(26, 36), (13, 47), (384, 324864)]⟩,
  ⟨1, 3072, [(3, 48), (36, 64), (384, 1024)]⟩,
  ⟨1, 9216, [(19, 48), (276, 576), (128, 1024)]⟩,
  ⟨1, 20304, [(117, 141), (210, 1269), (96, 20304)]⟩,
  ⟨1, 3456, [(9, 216), (230, 288), (184, 1152)]⟩,
  ⟨1, 487296, [(203, 216), (76, 1269), (144, 487296)]⟩,
  ⟨1, 60912, [(320, 324), (68, 6768), (35, 15228)]⟩,
  ⟨1, 423, [(423, 423)]⟩,
  ⟨324, 2192832, [(1, 729), (384, 243648), (38, 274104)]⟩,
  ⟨324, 182736, [(1, 1692), (2, 10152), (420, 182736)]⟩,
  ⟨432, 11695104, [(1, 768), (90, 365472), (332, 433152)]⟩,
  ⟨432, 324864, [(1, 1128), (6, 40608), (416, 324864)]⟩,
  ⟨432, 243648, [(1, 2538), (2, 10152), (420, 243648)]⟩,
  ⟨432, 365472, [(4, 7614), (47, 60912), (372, 365472)]⟩,
  ⟨486, 13156992, [(1, 864), (90, 411156), (332, 487296)]⟩,
  ⟨486, 365472, [(1, 1128), (2, 91368), (420, 365472)]⟩,
  ⟨486, 411156, [(1, 45684), (83, 68526), (339, 411156)]⟩,
  ⟨576, 487296, [(1, 1269), (5, 54144), (417, 487296)]⟩,
  ⟨576, 487296, [(1, 1269), (8, 81216), (414, 487296)]⟩,
  ⟨576, 2192832, [(1, 15228), (287, 243648), (135, 274104)]⟩,
  ⟨576, 39470976, [(47, 60912), (162, 308367), (214, 487296)]⟩,
  ⟨729, 26313984, [(9, 60912), (336, 324864), (78, 411156)]⟩,
  ⟨729, 308367, [(423, 308367)]⟩,
  ⟨768, 11695104, [(7, 40608), (396, 365472), (20, 433152)]⟩,
  ⟨768, 324864, [(423, 324864)]⟩,
  ⟨846, 1461888, [(4, 20304), (3, 22842), (416, 487296)]⟩,
  ⟨846, 1299456, [(9, 54144), (6, 81216), (408, 433152)]⟩,
  ⟨846, 730944, [(1, 60912), (8, 243648), (414, 365472)]⟩,
  ⟨846, 1096416, [(1, 60912), (12, 274104), (410, 365472)]⟩,
  ⟨2, 846, [(423, 846)]⟩,
  ⟨864, 13156992, [(16, 91368), (387, 411156), (20, 487296)]⟩,
  ⟨864, 365472, [(423, 365472)]⟩,
  ⟨972, 1461888, [(2, 30456), (5, 45684), (416, 487296)]⟩,
  ⟨972, 11695104, [(5, 45684), (240, 433152), (178, 487296)]⟩,
  ⟨972, 35085312, [(12, 68526), (40, 433152), (371, 487296)]⟩,
  ⟨9, 2147148, [(90, 846), (4, 972), (329, 536787)]⟩,
  ⟨1024, 433152, [(423, 433152)]⟩,
  ⟨1128, 3898368, [(72, 433152), (351, 487296)]⟩,
  ⟨1128, 477144, [(423, 477144)]⟩,
  ⟨1152, 487296, [(423, 487296)]⟩,
  ⟨1269, 536787, [(423, 536787)]⟩,
  ⟨3, 1269, [(423, 1269)]⟩,
  ⟨4, 1692, [(423, 1692)]⟩,
  ⟨3, 477144, [(1, 4), (281, 3384), (141, 477144)]⟩,
  ⟨6, 10152, [(3, 423), (72, 1269), (348, 3384)]⟩,
  ⟨6, 2538, [(423, 2538)]⟩,
  ⟨8, 3384, [(423, 3384)]⟩,
  ⟨6, 243648, [(1, 8), (278, 6768), (144, 243648)]⟩,
  ⟨6, 30456, [(1, 8), (3, 7614), (419, 10152)]⟩,
  ⟨9, 5076, [(47, 1269), (376, 5076)]⟩,
  ⟨12, 5076, [(423, 5076)]⟩,
  ⟨8, 60912, [(1, 9), (212, 20304), (210, 60912)]⟩,
  ⟨9, 60912, [(1, 12), (254, 10152), (168, 60912)]⟩,
  ⟨16, 243648, [(4, 576), (2, 2538), (417, 7614)]⟩,
  ⟨16, 6768, [(423, 6768)]⟩,
  ⟨24, 91368, [(1, 216), (8, 423), (414, 22842)]⟩,
  ⟨24, 20304, [(9, 423), (414, 20304)]⟩,
  ⟨27, 30456, [(1, 141), (14, 846), (408, 30456)]⟩,
  ⟨27, 20304, [(2, 188), (5, 846), (416, 20304)]⟩,
  ⟨27, 91368, [(2, 216), (16, 846), (405, 45684)]⟩,
  ⟨24, 182736, [(1, 27), (212, 60912), (210, 182736)]⟩,
  ⟨36, 60912, [(27, 1269), (396, 60912)]⟩,
  ⟨47, 182736, [(9, 972), (6, 1128), (408, 60912)]⟩,
  ⟨3, 487296, [(6, 216), (129, 423), (288, 487296)]⟩,
  ⟨3, 487296, [(89, 288), (10, 423), (324, 487296)]⟩,
  ⟨48, 433152, [(3, 288), (4, 423), (416, 433152)]⟩,
  ⟨64, 433152, [(4, 423), (3, 576), (416, 433152)]⟩,
  ⟨972, 411156, [(423, 411156)]⟩
]

def tree : Tree := (.node 3 (.node 1269 (.leaf 52) (.node 536787 (.node 12 (.node 5076 (.leaf 61) (.node 9 (.node 2 (.node 846 (.leaf 40) (.node 1152 (.node 54144 (.leaf 0) (.node 487296 (.leaf 50) (.node 576 (.node 1 (.leaf 6) (.node 24 (.node 216 (.node 423 (.node 22842 (.leaf 66) (.node 20304 (.leaf 67) (.leaf 36))) (.leaf 18)) (.leaf 16)) (.leaf 10))) (.leaf 28)))) (.node 487296 (.node 1 (.node 423 (.leaf 18) (.node 1024 (.node 288 (.leaf 4) (.node 433152 (.leaf 47) (.node 48 (.node 64 (.leaf 12) (.node 576 (.leaf 13) (.leaf 77))) (.leaf 76)))) (.node 433152 (.node 1128 (.leaf 48) (.node 477144 (.node 972 (.node 486 (.leaf 5) (.node 45684 (.leaf 44) (.node 68526 (.leaf 45) (.node 411156 (.leaf 78) (.leaf 27))))) (.node 411156 (.node 864 (.node 486 (.leaf 25) (.node 91368 (.leaf 41) (.node 365472 (.leaf 42) (.leaf 26)))) (.node 365472 (.node 60912 (.node 1692 (.leaf 1) (.node 188 (.leaf 7) (.node 4 (.node 3384 (.leaf 54) (.node 6 (.node 2538 (.leaf 56) (.node 8 (.node 20304 (.leaf 62) (.node 10152 (.leaf 63) (.node 24 (.node 27 (.node 182736 (.leaf 71) (.node 324 (.node 16 (.leaf 8) (.node 6768 (.node 15228 (.leaf 17) (.node 243648 (.leaf 58) (.node 432 (.node 768 (.leaf 21) (.node 7614 (.leaf 24) (.node 324864 (.node 729 (.leaf 32) (.node 308367 (.node 576 (.leaf 31) (.leaf 64)) (.leaf 33))) (.leaf 35)))) (.leaf 23)))) (.leaf 65))) (.leaf 20))) (.leaf 69)) (.leaf 67)))) (.leaf 57))) (.leaf 55))) (.leaf 53)))) (.node 36 (.node 47 (.node 324864 (.leaf 11) (.node 768 (.node 432 (.leaf 21) (.node 40608 (.leaf 34) (.leaf 22))) (.leaf 35))) (.leaf 73)) (.leaf 72))) (.leaf 42))) (.leaf 78))) (.leaf 49))) (.leaf 47)))) (.node 423 (.node 216 (.leaf 74) (.node 288 (.leaf 75) (.leaf 15))) (.leaf 18))) (.leaf 50)))) (.node 846 (.node 972 (.leaf 46) (.node 411156 (.node 1 (.node 423 (.leaf 18) (.node 1024 (.node 288 (.leaf 4) (.node 433152 (.leaf 47) (.node 48 (.node 64 (.leaf 12) (.node 576 (.leaf 13) (.leaf 77))) (.leaf 76)))) (.node 433152 (.node 1152 (.node 576 (.leaf 6) (.node 487296 (.leaf 50) (.node 54144 (.node 81216 (.leaf 37) (.leaf 29)) (.leaf 28)))) (.node 487296 (.node 1128 (.leaf 48) (.node 477144 (.node 864 (.node 486 (.leaf 25) (.node 91368 (.leaf 41) (.node 365472 (.leaf 42) (.leaf 26)))) (.node 365472 (.node 60912 (.node 188 (.leaf 7) (.node 243648 (.leaf 38) (.node 274104 (.leaf 39) (.node 10152 (.leaf 63) (.node 324 (.node 16 (.leaf 8) (.node 6768 (.node 15228 (.leaf 17) (.node 576 (.node 308367 (.leaf 31) (.node 729 (.node 324864 (.leaf 32) (.node 768 (.node 432 (.leaf 21) (.node 40608 (.leaf 34) (.leaf 22))) (.leaf 35))) (.leaf 33))) (.leaf 30))) (.leaf 65))) (.node 729 (.node 324864 (.leaf 32) (.node 308367 (.leaf 33) (.node 768 (.node 432 (.leaf 21) (.node 40608 (.leaf 34) (.leaf 22))) (.leaf 35)))) (.leaf 19))))))) (.node 36 (.node 47 (.node 324864 (.leaf 11) (.node 768 (.node 432 (.leaf 21) (.node 40608 (.leaf 34) (.leaf 22))) (.leaf 35))) (.leaf 73)) (.leaf 72))) (.leaf 42))) (.leaf 49))) (.leaf 50))) (.leaf 47)))) (.node 423 (.node 216 (.node 487296 (.leaf 74) (.node 24 (.node 1152 (.node 22842 (.leaf 66) (.node 20304 (.leaf 67) (.node 27 (.node 141 (.node 30456 (.leaf 68) (.node 45684 (.leaf 70) (.leaf 43))) (.leaf 14)) (.leaf 3)))) (.leaf 50)) (.leaf 10))) (.node 487296 (.node 1152 (.leaf 50) (.node 288 (.leaf 75) (.leaf 15))) (.leaf 16))) (.leaf 18))) (.leaf 78))) (.leaf 40))) (.leaf 60))) (.node 5076 (.node 1 (.node 423 (.leaf 18) (.node 1024 (.node 288 (.leaf 4) (.node 433152 (.leaf 47) (.node 48 (.node 64 (.leaf 12) (.node 576 (.leaf 13) (.leaf 77))) (.leaf 76)))) (.node 433152 (.node 1152 (.node 576 (.leaf 6) (.node 487296 (.leaf 50) (.node 54144 (.node 2 (.leaf 0) (.node 81216 (.node 846 (.leaf 37) (.leaf 40)) (.leaf 29))) (.leaf 28)))) (.node 487296 (.node 1128 (.leaf 48) (.node 477144 (.node 972 (.node 486 (.leaf 5) (.node 45684 (.leaf 44) (.node 68526 (.leaf 45) (.node 411156 (.leaf 78) (.leaf 27))))) (.node 411156 (.node 864 (.node 486 (.leaf 25) (.node 91368 (.leaf 41) (.node 365472 (.leaf 42) (.leaf 26)))) (.node 365472 (.node 60912 (.node 16 (.leaf 9) (.node 6768 (.node 768 (.node 432 (.leaf 21) (.node 40608 (.leaf 34) (.node 324864 (.leaf 35) (.leaf 22)))) (.node 324864 (.node 729 (.leaf 32) (.node 308367 (.node 576 (.leaf 31) (.node 2 (.node 1692 (.leaf 1) (.node 846 (.leaf 40) (.node 4 (.node 3384 (.leaf 54) (.node 6 (.node 2538 (.leaf 56) (.node 8 (.node 243648 (.leaf 58) (.node 7614 (.node 432 (.leaf 24) (.node 10152 (.leaf 59) (.leaf 23))) (.leaf 64))) (.leaf 57))) (.leaf 55))) (.leaf 53)))) (.node 846 (.node 243648 (.leaf 38) (.node 274104 (.leaf 39) (.node 324 (.node 15228 (.leaf 17) (.leaf 30)) (.leaf 19)))) (.leaf 40)))) (.leaf 33))) (.leaf 35))) (.leaf 65))) (.node 36 (.node 47 (.node 324864 (.leaf 11) (.node 768 (.node 432 (.leaf 21) (.node 40608 (.leaf 34) (.leaf 22))) (.leaf 35))) (.leaf 73)) (.leaf 72))) (.leaf 42))) (.leaf 78))) (.leaf 49))) (.leaf 50))) (.leaf 47)))) (.node 423 (.node 216 (.node 487296 (.leaf 74) (.node 24 (.node 1152 (.node 22842 (.leaf 66) (.node 20304 (.leaf 67) (.node 141 (.node 846 (.node 2 (.leaf 40) (.node 9 (.node 27 (.node 972 (.leaf 46) (.node 30456 (.leaf 68) (.node 45684 (.leaf 70) (.leaf 43)))) (.leaf 3)) (.leaf 2))) (.leaf 36)) (.leaf 14)))) (.leaf 50)) (.leaf 10))) (.node 487296 (.node 1152 (.leaf 50) (.node 288 (.leaf 75) (.leaf 15))) (.leaf 16))) (.leaf 18))) (.leaf 61))) (.leaf 51))) (.node 1269 (.node 536787 (.leaf 51) (.node 12 (.node 5076 (.leaf 61) (.node 1 (.node 423 (.leaf 18) (.node 216 (.node 487296 (.leaf 16) (.node 1152 (.node 288 (.leaf 15) (.leaf 75)) (.leaf 50))) (.node 487296 (.node 24 (.leaf 10) (.node 1152 (.leaf 50) (.node 22842 (.node 20304 (.node 141 (.leaf 14) (.node 846 (.leaf 36) (.node 2 (.node 9 (.leaf 2) (.node 27 (.leaf 3) (.node 972 (.node 30456 (.node 45684 (.leaf 43) (.leaf 70)) (.leaf 68)) (.leaf 46)))) (.leaf 40)))) (.leaf 67)) (.leaf 66)))) (.leaf 74)))) (.node 423 (.node 1024 (.node 433152 (.leaf 47) (.node 1152 (.node 487296 (.leaf 50) (.node 1128 (.node 477144 (.leaf 49) (.node 972 (.node 411156 (.leaf 78) (.node 864 (.node 365472 (.leaf 42) (.node 60912 (.node 36 (.leaf 72) (.node 47 (.leaf 73) (.node 324864 (.node 768 (.leaf 35) (.node 432 (.node 40608 (.leaf 22) (.leaf 34)) (.leaf 21))) (.leaf 11)))) (.node 16 (.node 6768 (.leaf 65) (.node 768 (.node 324864 (.leaf 35) (.node 729 (.node 308367 (.leaf 33) (.node 576 (.node 2 (.node 846 (.leaf 40) (.node 243648 (.node 274104 (.node 324 (.leaf 19) (.node 15228 (.leaf 30) (.leaf 17))) (.leaf 39)) (.leaf 38))) (.node 1692 (.node 846 (.node 4 (.leaf 53) (.node 3384 (.node 6 (.leaf 55) (.node 2538 (.node 8 (.leaf 57) (.node 243648 (.node 7614 (.leaf 64) (.node 432 (.node 10152 (.leaf 23) (.leaf 59)) (.leaf 24))) (.leaf 58))) (.leaf 56))) (.leaf 54))) (.leaf 40)) (.leaf 1))) (.leaf 31))) (.leaf 32))) (.node 432 (.node 40608 (.node 324864 (.leaf 22) (.leaf 35)) (.leaf 34)) (.leaf 21)))) (.leaf 9)))) (.node 486 (.node 91368 (.node 365472 (.leaf 26) (.leaf 42)) (.leaf 41)) (.leaf 25)))) (.node 486 (.node 45684 (.node 68526 (.node 411156 (.leaf 27) (.leaf 78)) (.leaf 45)) (.leaf 44)) (.leaf 5)))) (.leaf 48))) (.node 576 (.node 487296 (.node 54144 (.leaf 28) (.node 2 (.node 81216 (.leaf 29) (.node 846 (.leaf 40) (.leaf 37))) (.leaf 0))) (.leaf 50)) (.leaf 6)))) (.node 288 (.node 433152 (.node 48 (.leaf 76) (.node 64 (.node 576 (.leaf 77) (.leaf 13)) (.leaf 12))) (.leaf 47)) (.leaf 4))) (.leaf 18)))) (.node 5076 (.node 9 (.leaf 60) (.node 2 (.node 846 (.leaf 40) (.node 972 (.node 411156 (.leaf 78) (.node 1 (.node 423 (.leaf 18) (.node 216 (.node 487296 (.leaf 16) (.node 1152 (.node 288 (.leaf 15) (.leaf 75)) (.leaf 50))) (.node 487296 (.node 24 (.leaf 10) (.node 1152 (.leaf 50) (.node 22842 (.node 20304 (.node 27 (.leaf 3) (.node 141 (.leaf 14) (.node 30456 (.node 45684 (.leaf 43) (.leaf 70)) (.leaf 68)))) (.leaf 67)) (.leaf 66)))) (.leaf 74)))) (.node 423 (.node 1024 (.node 433152 (.leaf 47) (.node 1152 (.node 487296 (.leaf 50) (.node 1128 (.node 477144 (.leaf 49) (.node 864 (.node 365472 (.leaf 42) (.node 60912 (.node 36 (.leaf 72) (.node 47 (.leaf 73) (.node 324864 (.node 768 (.leaf 35) (.node 432 (.node 40608 (.leaf 22) (.leaf 34)) (.leaf 21))) (.leaf 11)))) (.node 188 (.node 243648 (.node 274104 (.node 10152 (.node 324 (.node 729 (.leaf 19) (.node 324864 (.node 308367 (.node 768 (.leaf 35) (.node 432 (.node 40608 (.leaf 22) (.leaf 34)) (.leaf 21))) (.leaf 33)) (.leaf 32))) (.node 16 (.node 6768 (.leaf 65) (.node 15228 (.node 576 (.leaf 30) (.node 308367 (.node 729 (.leaf 33) (.node 324864 (.node 768 (.leaf 35) (.node 432 (.node 40608 (.leaf 22) (.leaf 34)) (.leaf 21))) (.leaf 32))) (.leaf 31))) (.leaf 17))) (.leaf 8))) (.leaf 63)) (.leaf 39)) (.leaf 38)) (.leaf 7)))) (.node 486 (.node 91368 (.node 365472 (.leaf 26) (.leaf 42)) (.leaf 41)) (.leaf 25)))) (.leaf 48))) (.node 576 (.node 487296 (.node 54144 (.leaf 28) (.node 81216 (.leaf 29) (.leaf 37))) (.leaf 50)) (.leaf 6)))) (.node 288 (.node 433152 (.node 48 (.leaf 76) (.node 64 (.node 576 (.leaf 77) (.leaf 13)) (.leaf 12))) (.leaf 47)) (.leaf 4))) (.leaf 18)))) (.leaf 46))) (.node 846 (.node 1152 (.node 487296 (.leaf 50) (.node 1 (.node 423 (.leaf 18) (.node 216 (.node 288 (.leaf 15) (.leaf 75)) (.leaf 74))) (.node 423 (.node 1024 (.node 433152 (.leaf 47) (.node 1128 (.node 477144 (.leaf 49) (.node 972 (.node 411156 (.leaf 78) (.node 864 (.node 365472 (.leaf 42) (.node 60912 (.node 36 (.leaf 72) (.node 47 (.leaf 73) (.node 324864 (.node 768 (.leaf 35) (.node 432 (.node 40608 (.leaf 22) (.leaf 34)) (.leaf 21))) (.leaf 11)))) (.node 1692 (.node 188 (.node 4 (.leaf 53) (.node 3384 (.node 6 (.leaf 55) (.node 2538 (.node 8 (.leaf 57) (.node 20304 (.node 10152 (.node 24 (.leaf 67) (.node 27 (.leaf 69) (.node 182736 (.node 324 (.leaf 20) (.node 16 (.node 6768 (.leaf 65) (.node 15228 (.node 243648 (.node 432 (.leaf 23) (.node 768 (.node 7614 (.node 324864 (.leaf 35) (.node 729 (.node 308367 (.leaf 33) (.node 576 (.leaf 64) (.leaf 31))) (.leaf 32))) (.leaf 24)) (.leaf 21))) (.leaf 58)) (.leaf 17))) (.leaf 8))) (.leaf 71)))) (.leaf 63)) (.leaf 62))) (.leaf 56))) (.leaf 54))) (.leaf 7)) (.leaf 1)))) (.node 486 (.node 91368 (.node 365472 (.leaf 26) (.leaf 42)) (.leaf 41)) (.leaf 25)))) (.node 486 (.node 45684 (.node 68526 (.node 411156 (.leaf 27) (.leaf 78)) (.leaf 45)) (.leaf 44)) (.leaf 5)))) (.leaf 48))) (.node 288 (.node 433152 (.node 48 (.leaf 76) (.node 64 (.node 576 (.leaf 77) (.leaf 13)) (.leaf 12))) (.leaf 47)) (.leaf 4))) (.leaf 18)))) (.node 54144 (.node 487296 (.node 576 (.leaf 28) (.node 1 (.node 24 (.leaf 10) (.node 216 (.leaf 16) (.node 423 (.leaf 18) (.node 22842 (.node 20304 (.leaf 36) (.leaf 67)) (.leaf 66))))) (.leaf 6))) (.leaf 50)) (.leaf 0))) (.leaf 40)))) (.leaf 61)))) (.leaf 52)))

theorem upper : Forces 423 536787 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(423) = 536787 -/
theorem f2 (N : ℕ) : Forces 423 N ↔ 536787 ≤ N := by
  have := iff_of_upper 423 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K423
