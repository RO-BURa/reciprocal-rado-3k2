import RecipRado.Lower

/-! Certificate for k = 469: every 2-colouring of [1, 659883] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000

namespace RecipRado.K469

def cls : List Iden := [
  ⟨2, 5628, [(1, 3), (235, 1876), (233, 5628)]⟩,
  ⟨2, 607824, [(2, 6), (89, 536), (378, 607824)]⟩,
  ⟨2, 118188, [(10, 21), (60, 16884), (399, 19698)]⟩,
  ⟨2, 3402, [(2, 27), (12, 486), (455, 1134)]⟩,
  ⟨1, 1458, [(1, 3), (36, 486), (432, 729)]⟩,
  ⟨1, 1608, [(1, 3), (136, 536), (332, 804)]⟩,
  ⟨1, 2352, [(1, 3), (164, 588), (304, 784)]⟩,
  ⟨1, 1296, [(1, 3), (396, 648), (72, 1296)]⟩,
  ⟨1, 5628, [(2, 4), (376, 804), (91, 2814)]⟩,
  ⟨1, 177282, [(4, 6), (63, 1323), (402, 1407)]⟩,
  ⟨1, 16884, [(6, 9), (8, 804), (455, 1407)]⟩,
  ⟨1, 33768, [(11, 12), (288, 4221), (170, 11256)]⟩,
  ⟨1, 270144, [(20, 21), (65, 1407), (384, 270144)]⟩,
  ⟨1, 1240974, [(2, 27), (124, 134), (343, 620487)]⟩,
  ⟨1, 729, [(10, 27), (459, 729)]⟩,
  ⟨1, 2393307, [(24, 27), (364, 3283), (81, 341901)]⟩,
  ⟨1, 2735208, [(26, 27), (416, 11256), (27, 341901)]⟩,
  ⟨1, 1323, [(427, 441), (42, 1323)]⟩,
  ⟨1, 469, [(469, 469)]⟩,
  ⟨441, 1891008, [(1, 1407), (385, 270144), (83, 630336)]⟩,
  ⟨441, 4254768, [(2, 1407), (331, 531846), (136, 607824)]⟩,
  ⟨486, 12764304, [(1, 938), (20, 455868), (448, 472752)]⟩,
  ⟨486, 9573228, [(1, 1407), (258, 341901), (210, 354564)]⟩,
  ⟨536, 4254768, [(1, 938), (126, 531846), (342, 607824)]⟩,
  ⟨536, 405216, [(1, 1407), (468, 405216)]⟩,
  ⟨536, 29783376, [(11, 9849), (318, 607824), (140, 620487)]⟩,
  ⟨567, 8509536, [(8, 9849), (144, 405216), (317, 531846)]⟩,
  ⟨567, 3722922, [(20, 19698), (1, 37989), (448, 620487)]⟩,
  ⟨567, 29783376, [(24, 22981), (64, 607824), (381, 620487)]⟩,
  ⟨588, 472752, [(1, 1407), (468, 472752)]⟩,
  ⟨588, 29783376, [(4, 4221), (108, 607824), (357, 620487)]⟩,
  ⟨588, 29783376, [(19, 19698), (324, 607824), (126, 620487)]⟩,
  ⟨648, 4254768, [(1, 1407), (266, 531846), (202, 607824)]⟩,
  ⟨729, 341901, [(469, 341901)]⟩,
  ⟨784, 472752, [(1, 4221), (1, 19698), (467, 472752)]⟩,
  ⟨804, 4254768, [(2, 4221), (7, 531846), (460, 607824)]⟩,
  ⟨804, 405216, [(1, 11256), (468, 405216)]⟩,
  ⟨804, 7445844, [(3, 13132), (123, 265923), (343, 620487)]⟩,
  ⟨804, 59566752, [(7, 22981), (120, 405216), (342, 531846)]⟩,
  ⟨3, 7918596, [(81, 441), (120, 804), (268, 659883)]⟩,
  ⟨2, 938, [(469, 938)]⟩,
  ⟨972, 76585824, [(21, 341901), (56, 405216), (392, 472752)]⟩,
  ⟨972, 455868, [(469, 455868)]⟩,
  ⟨1134, 10940832, [(9, 341901), (120, 405216), (340, 607824)]⟩,
  ⟨1134, 8509536, [(7, 354564), (124, 405216), (338, 607824)]⟩,
  ⟨1296, 1140277824, [(20, 270144), (47, 531846), (402, 659883)]⟩,
  ⟨1296, 59566752, [(14, 405216), (14, 531846), (441, 620487)]⟩,
  ⟨1296, 1140277824, [(110, 531846), (292, 630336), (67, 659883)]⟩,
  ⟨1296, 607824, [(469, 607824)]⟩,
  ⟨1323, 35633682, [(11, 265923), (56, 531846), (402, 659883)]⟩,
  ⟨1323, 570138912, [(2, 405216), (333, 607824), (134, 659883)]⟩,
  ⟨1323, 285069456, [(7, 531846), (328, 607824), (134, 659883)]⟩,
  ⟨1323, 17019072, [(201, 607824), (268, 630336)]⟩,
  ⟨1323, 620487, [(469, 620487)]⟩,
  ⟨1407, 659883, [(469, 659883)]⟩,
  ⟨3, 1407, [(469, 1407)]⟩,
  ⟨4, 1876, [(469, 1876)]⟩,
  ⟨3, 33768, [(1, 4), (282, 4221), (186, 11256)]⟩,
  ⟨6, 2814, [(469, 2814)]⟩,
  ⟨7, 4221, [(67, 1407), (402, 4221)]⟩,
  ⟨9, 4221, [(469, 4221)]⟩,
  ⟨7, 33768, [(1, 9), (136, 11256), (332, 16884)]⟩,
  ⟨12, 5628, [(469, 5628)]⟩,
  ⟨21, 354564, [(1, 27), (238, 39396), (230, 50652)]⟩,
  ⟨21, 39396, [(5, 469), (1, 588), (463, 13132)]⟩,
  ⟨21, 11256, [(2, 469), (3, 1407), (464, 11256)]⟩,
  ⟨4, 190046304, [(110, 441), (24, 405216), (335, 659883)]⟩,
  ⟨27, 151956, [(2, 469), (3, 567), (464, 16884)]⟩,
  ⟨27, 177282, [(5, 469), (4, 1323), (460, 19698)]⟩,
  ⟨27, 37989, [(1, 469), (33, 1407), (435, 37989)]⟩,
  ⟨28, 39396, [(2, 134), (32, 3283), (435, 39396)]⟩,
  ⟨28, 50652, [(5, 469), (23, 1407), (441, 50652)]⟩,
  ⟨27, 1367604, [(1, 28), (405, 341901), (63, 455868)]⟩
]

def tree : Tree := (.node 3 (.node 1407 (.leaf 55) (.node 659883 (.node 9 (.node 4221 (.leaf 60) (.node 7 (.node 1 (.node 469 (.leaf 18) (.node 1296 (.node 648 (.leaf 7) (.node 607824 (.leaf 48) (.node 531846 (.node 270144 (.leaf 45) (.node 630336 (.leaf 47) (.node 441 (.node 1323 (.leaf 17) (.leaf 52)) (.leaf 19)))) (.leaf 32)))) (.node 607824 (.node 1323 (.node 441 (.leaf 17) (.node 405216 (.leaf 50) (.node 536 (.node 804 (.leaf 5) (.node 11256 (.node 531846 (.leaf 51) (.node 22981 (.node 620487 (.leaf 53) (.leaf 46)) (.leaf 38))) (.leaf 36))) (.leaf 24)))) (.node 620487 (.node 729 (.node 486 (.leaf 4) (.node 27 (.leaf 14) (.node 341901 (.leaf 33) (.node 354564 (.node 19698 (.node 588 (.leaf 31) (.node 472752 (.node 37989 (.node 567 (.leaf 27) (.node 16884 (.node 11256 (.leaf 61) (.node 21 (.node 2 (.leaf 2) (.node 1134 (.node 938 (.node 405216 (.leaf 44) (.node 536 (.node 804 (.leaf 5) (.leaf 36)) (.leaf 24))) (.leaf 40)) (.leaf 3))) (.leaf 65))) (.leaf 67))) (.leaf 69)) (.leaf 29))) (.leaf 68)) (.leaf 22))))) (.node 341901 (.node 11256 (.node 27 (.leaf 16) (.node 16884 (.leaf 61) (.node 567 (.node 22981 (.leaf 28) (.node 19698 (.node 37989 (.leaf 27) (.leaf 69)) (.leaf 68))) (.leaf 67)))) (.node 21 (.node 405216 (.node 1134 (.leaf 43) (.node 588 (.node 784 (.leaf 6) (.node 19698 (.leaf 31) (.node 472752 (.node 972 (.leaf 41) (.node 455868 (.node 27 (.node 134 (.leaf 13) (.node 3283 (.leaf 15) (.node 28 (.leaf 72) (.node 39396 (.node 50652 (.leaf 63) (.leaf 71)) (.leaf 70))))) (.leaf 68)) (.leaf 42))) (.leaf 34)))) (.node 472752 (.node 972 (.leaf 41) (.node 455868 (.node 27 (.node 134 (.leaf 13) (.node 3283 (.leaf 15) (.node 28 (.leaf 72) (.node 39396 (.node 50652 (.leaf 63) (.leaf 71)) (.leaf 70))))) (.node 19698 (.node 37989 (.node 567 (.leaf 27) (.node 16884 (.node 2 (.leaf 2) (.node 486 (.node 938 (.leaf 21) (.leaf 40)) (.leaf 3))) (.leaf 67))) (.leaf 69)) (.leaf 68))) (.leaf 42))) (.leaf 29)))) (.node 536 (.node 804 (.leaf 5) (.leaf 36)) (.leaf 24))) (.leaf 65))) (.leaf 33))) (.leaf 53))) (.leaf 48)))) (.node 469 (.node 1323 (.node 620487 (.leaf 53) (.node 1296 (.node 607824 (.leaf 48) (.node 588 (.node 441 (.node 804 (.leaf 39) (.node 531846 (.node 270144 (.leaf 45) (.node 21 (.node 630336 (.leaf 47) (.node 265923 (.leaf 49) (.node 13132 (.leaf 64) (.leaf 37)))) (.leaf 12))) (.leaf 35))) (.node 531846 (.node 270144 (.leaf 45) (.node 21 (.node 630336 (.leaf 47) (.leaf 19)) (.leaf 12))) (.leaf 20))) (.leaf 30))) (.node 607824 (.node 405216 (.leaf 50) (.node 536 (.node 531846 (.leaf 51) (.leaf 46)) (.leaf 24))) (.leaf 48)))) (.node 6 (.node 441 (.node 804 (.leaf 39) (.node 620487 (.node 2814 (.leaf 58) (.node 4 (.node 1876 (.leaf 56) (.node 405216 (.leaf 66) (.node 536 (.node 11256 (.node 16884 (.leaf 61) (.node 1296 (.node 607824 (.leaf 48) (.node 531846 (.node 270144 (.leaf 45) (.node 21 (.node 630336 (.leaf 47) (.leaf 52)) (.leaf 12))) (.leaf 35))) (.node 607824 (.node 2 (.leaf 1) (.node 9849 (.leaf 25) (.node 938 (.node 531846 (.leaf 23) (.node 567 (.node 22981 (.leaf 28) (.leaf 38)) (.leaf 26))) (.leaf 40)))) (.leaf 48)))) (.leaf 36)) (.leaf 24)))) (.leaf 8))) (.leaf 53))) (.leaf 17)) (.leaf 9))) (.leaf 18))) (.leaf 59))) (.node 4221 (.node 1 (.node 469 (.leaf 18) (.node 1296 (.node 648 (.leaf 7) (.node 607824 (.leaf 48) (.node 531846 (.node 270144 (.leaf 45) (.node 630336 (.leaf 47) (.node 441 (.node 1323 (.leaf 17) (.leaf 52)) (.leaf 19)))) (.leaf 32)))) (.node 607824 (.node 405216 (.node 1323 (.leaf 50) (.node 620487 (.node 588 (.leaf 30) (.node 472752 (.node 27 (.node 134 (.leaf 13) (.node 729 (.leaf 14) (.node 341901 (.node 3283 (.leaf 15) (.node 11256 (.leaf 16) (.node 972 (.leaf 41) (.node 455868 (.node 1134 (.leaf 43) (.node 21 (.node 28 (.leaf 72) (.node 39396 (.node 50652 (.leaf 63) (.leaf 71)) (.leaf 70))) (.leaf 65))) (.leaf 42))))) (.leaf 33)))) (.node 19698 (.node 784 (.leaf 34) (.node 37989 (.node 567 (.leaf 27) (.node 16884 (.node 729 (.node 486 (.leaf 4) (.node 341901 (.leaf 33) (.node 354564 (.node 1134 (.leaf 44) (.node 2 (.node 21 (.leaf 2) (.node 938 (.leaf 40) (.node 13132 (.node 11256 (.node 12 (.leaf 11) (.node 804 (.leaf 36) (.node 4 (.leaf 57) (.node 1876 (.node 5628 (.leaf 0) (.leaf 62)) (.leaf 56))))) (.leaf 65)) (.leaf 64)))) (.leaf 3))) (.leaf 22)))) (.node 341901 (.node 972 (.leaf 41) (.node 455868 (.node 1134 (.leaf 43) (.node 2 (.node 21 (.leaf 2) (.node 938 (.leaf 40) (.node 13132 (.node 11256 (.node 12 (.leaf 11) (.node 804 (.leaf 36) (.node 4 (.leaf 57) (.node 1876 (.node 5628 (.leaf 0) (.leaf 62)) (.leaf 56))))) (.leaf 65)) (.leaf 64)))) (.node 486 (.node 938 (.leaf 21) (.leaf 40)) (.leaf 3)))) (.leaf 42))) (.leaf 33))) (.leaf 67))) (.leaf 69))) (.leaf 68))) (.leaf 29))) (.leaf 53))) (.node 536 (.node 804 (.leaf 5) (.node 11256 (.node 12 (.leaf 11) (.node 4 (.leaf 57) (.node 1876 (.node 5628 (.node 2 (.leaf 0) (.node 938 (.node 531846 (.leaf 23) (.node 22981 (.node 620487 (.node 9849 (.leaf 25) (.node 567 (.leaf 28) (.leaf 26))) (.leaf 46)) (.leaf 38))) (.leaf 40))) (.leaf 62)) (.leaf 56)))) (.leaf 36))) (.leaf 24))) (.leaf 48)))) (.node 804 (.node 469 (.node 441 (.leaf 39) (.node 1323 (.node 620487 (.leaf 53) (.node 1296 (.node 607824 (.leaf 48) (.node 531846 (.node 270144 (.leaf 45) (.node 21 (.node 630336 (.leaf 47) (.leaf 19)) (.leaf 12))) (.leaf 20))) (.node 607824 (.node 531846 (.leaf 35) (.node 405216 (.leaf 50) (.leaf 46))) (.leaf 48)))) (.leaf 17))) (.leaf 18)) (.leaf 10))) (.leaf 60))) (.leaf 54))) (.node 1407 (.node 659883 (.leaf 54) (.node 9 (.node 4221 (.leaf 60) (.node 1 (.node 804 (.leaf 10) (.node 469 (.leaf 18) (.node 441 (.node 1323 (.leaf 17) (.node 620487 (.node 1296 (.node 607824 (.leaf 48) (.node 531846 (.node 405216 (.leaf 46) (.leaf 50)) (.leaf 35))) (.node 607824 (.node 531846 (.leaf 20) (.node 270144 (.node 21 (.leaf 12) (.node 630336 (.leaf 19) (.leaf 47))) (.leaf 45))) (.leaf 48))) (.leaf 53))) (.leaf 39)))) (.node 469 (.node 1296 (.node 607824 (.leaf 48) (.node 405216 (.node 536 (.leaf 24) (.node 804 (.node 11256 (.leaf 36) (.node 12 (.node 4 (.node 1876 (.leaf 56) (.node 5628 (.leaf 62) (.node 2 (.node 938 (.leaf 40) (.node 531846 (.node 22981 (.leaf 38) (.node 620487 (.leaf 46) (.node 9849 (.node 567 (.leaf 26) (.leaf 28)) (.leaf 25)))) (.leaf 23))) (.leaf 0)))) (.leaf 57)) (.leaf 11))) (.leaf 5))) (.node 1323 (.node 620487 (.leaf 53) (.node 588 (.node 472752 (.leaf 29) (.node 27 (.node 19698 (.leaf 68) (.node 784 (.node 37989 (.leaf 69) (.node 567 (.node 16884 (.leaf 67) (.node 729 (.node 341901 (.leaf 33) (.node 972 (.node 455868 (.leaf 42) (.node 1134 (.node 2 (.node 486 (.leaf 3) (.node 938 (.leaf 40) (.leaf 21))) (.node 21 (.node 938 (.node 13132 (.leaf 64) (.node 11256 (.leaf 65) (.node 12 (.node 804 (.node 4 (.node 1876 (.leaf 56) (.node 5628 (.leaf 62) (.leaf 0))) (.leaf 57)) (.leaf 36)) (.leaf 11)))) (.leaf 40)) (.leaf 2))) (.leaf 43))) (.leaf 41))) (.node 486 (.node 341901 (.node 354564 (.leaf 22) (.node 1134 (.node 2 (.leaf 3) (.node 21 (.node 938 (.node 13132 (.leaf 64) (.node 11256 (.leaf 65) (.node 12 (.node 804 (.node 4 (.node 1876 (.leaf 56) (.node 5628 (.leaf 62) (.leaf 0))) (.leaf 57)) (.leaf 36)) (.leaf 11)))) (.leaf 40)) (.leaf 2))) (.leaf 44))) (.leaf 33)) (.leaf 4)))) (.leaf 27))) (.leaf 34))) (.node 134 (.node 729 (.node 341901 (.leaf 33) (.node 3283 (.node 11256 (.node 972 (.node 455868 (.leaf 42) (.node 1134 (.node 21 (.leaf 65) (.node 28 (.node 39396 (.leaf 70) (.node 50652 (.leaf 71) (.leaf 63))) (.leaf 72))) (.leaf 43))) (.leaf 41)) (.leaf 16)) (.leaf 15))) (.leaf 14)) (.leaf 13)))) (.leaf 30))) (.leaf 50)))) (.node 648 (.node 607824 (.node 531846 (.leaf 32) (.node 270144 (.node 630336 (.node 441 (.leaf 19) (.node 1323 (.leaf 52) (.leaf 17))) (.leaf 47)) (.leaf 45))) (.leaf 48)) (.leaf 7))) (.leaf 18)))) (.node 4221 (.node 7 (.leaf 59) (.node 1 (.node 469 (.leaf 18) (.node 1323 (.node 6 (.leaf 9) (.node 441 (.leaf 17) (.node 804 (.node 620487 (.leaf 53) (.node 2814 (.node 4 (.leaf 8) (.node 1876 (.node 405216 (.node 536 (.leaf 24) (.node 11256 (.leaf 36) (.node 16884 (.node 1296 (.node 607824 (.leaf 48) (.node 2 (.node 9849 (.node 938 (.leaf 40) (.node 531846 (.node 567 (.leaf 26) (.node 22981 (.leaf 38) (.leaf 28))) (.leaf 23))) (.leaf 25)) (.leaf 1))) (.node 607824 (.node 531846 (.leaf 35) (.node 270144 (.node 21 (.leaf 12) (.node 630336 (.leaf 52) (.leaf 47))) (.leaf 45))) (.leaf 48))) (.leaf 61)))) (.leaf 66)) (.leaf 56))) (.leaf 58))) (.leaf 39)))) (.node 620487 (.node 1296 (.node 607824 (.leaf 48) (.node 405216 (.node 536 (.leaf 24) (.node 531846 (.leaf 46) (.leaf 51))) (.leaf 50))) (.node 607824 (.node 588 (.leaf 30) (.node 441 (.node 531846 (.leaf 20) (.node 270144 (.node 21 (.leaf 12) (.node 630336 (.leaf 19) (.leaf 47))) (.leaf 45))) (.node 804 (.node 531846 (.leaf 35) (.node 270144 (.node 21 (.leaf 12) (.node 630336 (.node 265923 (.node 13132 (.leaf 37) (.leaf 64)) (.leaf 49)) (.leaf 47))) (.leaf 45))) (.leaf 39)))) (.leaf 48))) (.leaf 53)))) (.node 469 (.node 1296 (.node 607824 (.leaf 48) (.node 1323 (.node 620487 (.leaf 53) (.node 729 (.node 341901 (.leaf 33) (.node 11256 (.node 21 (.leaf 65) (.node 405216 (.node 536 (.leaf 24) (.node 804 (.leaf 36) (.leaf 5))) (.node 1134 (.node 588 (.node 472752 (.leaf 29) (.node 972 (.node 455868 (.leaf 42) (.node 27 (.node 19698 (.leaf 68) (.node 37989 (.leaf 69) (.node 567 (.node 16884 (.leaf 67) (.node 2 (.node 486 (.leaf 3) (.node 938 (.leaf 40) (.leaf 21))) (.leaf 2))) (.leaf 27)))) (.node 134 (.node 3283 (.node 28 (.node 39396 (.leaf 70) (.node 50652 (.leaf 71) (.leaf 63))) (.leaf 72)) (.leaf 15)) (.leaf 13)))) (.leaf 41))) (.node 784 (.node 19698 (.node 472752 (.leaf 34) (.node 972 (.node 455868 (.leaf 42) (.node 27 (.leaf 68) (.node 134 (.node 3283 (.node 28 (.node 39396 (.leaf 70) (.node 50652 (.leaf 71) (.leaf 63))) (.leaf 72)) (.leaf 15)) (.leaf 13)))) (.leaf 41))) (.leaf 31)) (.leaf 6))) (.leaf 43)))) (.node 27 (.node 16884 (.node 567 (.leaf 67) (.node 22981 (.node 19698 (.leaf 68) (.node 37989 (.leaf 69) (.leaf 27))) (.leaf 28))) (.leaf 61)) (.leaf 16)))) (.node 486 (.node 27 (.node 341901 (.node 354564 (.leaf 22) (.node 19698 (.leaf 68) (.node 588 (.node 472752 (.leaf 29) (.node 37989 (.leaf 69) (.node 567 (.node 16884 (.leaf 67) (.node 11256 (.node 21 (.leaf 65) (.node 2 (.node 1134 (.leaf 3) (.node 938 (.leaf 40) (.node 405216 (.node 536 (.leaf 24) (.node 804 (.leaf 36) (.leaf 5))) (.leaf 44)))) (.leaf 2))) (.leaf 61))) (.leaf 27)))) (.leaf 31)))) (.leaf 33)) (.leaf 14)) (.leaf 4)))) (.node 441 (.node 405216 (.node 536 (.leaf 24) (.node 804 (.node 11256 (.leaf 36) (.node 531846 (.node 22981 (.leaf 38) (.node 620487 (.leaf 46) (.leaf 53))) (.leaf 51))) (.leaf 5))) (.leaf 50)) (.leaf 17)))) (.node 648 (.node 607824 (.node 531846 (.leaf 32) (.node 270144 (.node 630336 (.node 441 (.leaf 19) (.node 1323 (.leaf 52) (.leaf 17))) (.leaf 47)) (.leaf 45))) (.leaf 48)) (.leaf 7))) (.leaf 18)))) (.leaf 60)))) (.leaf 55)))

theorem upper : Forces 469 659883 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(469) = 659883 -/
theorem f2 (N : ℕ) : Forces 469 N ↔ 659883 ≤ N := by
  have := iff_of_upper 469 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K469
