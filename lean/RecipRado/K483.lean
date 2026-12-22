import RecipRado.Lower

/-! Certificate for k = 483: every 2-colouring of [1, 699867] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000

namespace RecipRado.K483

def cls : List Iden := [
  ⟨2, 69552, [(1, 3), (114, 756), (368, 23184)]⟩,
  ⟨2, 17388, [(1, 3), (302, 1932), (180, 17388)]⟩,
  ⟨2, 547722, [(8, 18), (34, 621), (441, 547722)]⟩,
  ⟨2, 1344, [(3, 21), (480, 1344)]⟩,
  ⟨2, 23184, [(8, 21), (457, 3864), (18, 23184)]⟩,
  ⟨2, 278208, [(7, 23), (224, 1344), (252, 8694)]⟩,
  ⟨2, 69552, [(11, 23), (96, 17388), (376, 23184)]⟩,
  ⟨2, 23184, [(9, 28), (78, 483), (396, 23184)]⟩,
  ⟨2, 324576, [(2, 32), (40, 92), (441, 162288)]⟩,
  ⟨2, 46368, [(6, 32), (144, 483), (333, 23184)]⟩,
  ⟨2, 417312, [(2, 32), (211, 483), (270, 417312)]⟩,
  ⟨1, 649152, [(9, 12), (362, 1449), (112, 649152)]⟩,
  ⟨1, 576, [(2, 16), (1, 24), (480, 576)]⟩,
  ⟨1, 649152, [(5, 16), (202, 294), (276, 649152)]⟩,
  ⟨1, 834624, [(20, 23), (58, 448), (405, 417312)]⟩,
  ⟨1, 896, [(2, 28), (13, 32), (468, 896)]⟩,
  ⟨1, 30912, [(10, 28), (128, 448), (345, 966)]⟩,
  ⟨1, 556416, [(23, 28), (172, 966), (288, 556416)]⟩,
  ⟨1, 1344, [(21, 32), (462, 1344)]⟩,
  ⟨1, 834624, [(87, 92), (72, 1344), (324, 417312)]⟩,
  ⟨1, 92736, [(96, 112), (180, 1344), (207, 23184)]⟩,
  ⟨1, 30912, [(426, 448), (23, 966), (34, 1344)]⟩,
  ⟨1, 30912, [(441, 448), (19, 1344), (23, 15456)]⟩,
  ⟨1, 483, [(483, 483)]⟩,
  ⟨3, 1399734, [(4, 138), (134, 441), (345, 699867)]⟩,
  ⟨448, 5842368, [(1, 736), (153, 417312), (329, 649152)]⟩,
  ⟨448, 3894912, [(1, 736), (28, 486864), (454, 556416)]⟩,
  ⟨448, 1669248, [(1, 896), (417, 417312), (65, 556416)]⟩,
  ⟨448, 3338496, [(1, 966), (140, 370944), (342, 417312)]⟩,
  ⟨448, 2225664, [(2, 7728), (9, 139104), (472, 247296)]⟩,
  ⟨504, 1947456, [(1, 966), (402, 486864), (80, 649152)]⟩,
  ⟨504, 2921184, [(5, 10143), (10, 27048), (468, 417312)]⟩,
  ⟨567, 9598176, [(2, 3864), (69, 266616), (412, 417312)]⟩,
  ⟨567, 625968, [(17, 17388), (1, 23184), (465, 625968)]⟩,
  ⟨576, 1947456, [(1, 1344), (1, 243432), (481, 486864)]⟩,
  ⟨576, 2596608, [(8, 23184), (7, 54096), (468, 370944)]⟩,
  ⟨576, 5842368, [(17, 23184), (333, 417312), (133, 649152)]⟩,
  ⟨621, 5842368, [(4, 5796), (213, 417312), (266, 649152)]⟩,
  ⟨621, 417312, [(1, 7728), (8, 23184), (474, 417312)]⟩,
  ⟨672, 1251936, [(1, 1449), (35, 417312), (447, 625968)]⟩,
  ⟨672, 44791488, [(19, 23184), (50, 649152), (414, 699867)]⟩,
  ⟨736, 370944, [(1, 23184), (2, 92736), (480, 370944)]⟩,
  ⟨736, 2921184, [(3, 23184), (21, 162288), (459, 417312)]⟩,
  ⟨756, 417312, [(3, 17388), (480, 417312)]⟩,
  ⟨966, 5842368, [(2, 8694), (75, 417312), (406, 649152)]⟩,
  ⟨966, 649152, [(3, 10143), (480, 649152)]⟩,
  ⟨966, 5842368, [(4, 15456), (45, 417312), (434, 649152)]⟩,
  ⟨966, 2921184, [(1, 23184), (6, 417312), (476, 486864)]⟩,
  ⟨966, 9598176, [(2, 23184), (90, 417312), (391, 533232)]⟩,
  ⟨966, 8763552, [(2, 23184), (124, 417312), (357, 547722)]⟩,
  ⟨966, 1669248, [(1, 23184), (210, 417312), (272, 556416)]⟩,
  ⟨966, 649152, [(7, 23184), (476, 649152)]⟩,
  ⟨2, 966, [(483, 966)]⟩,
  ⟨1288, 44791488, [(3, 486864), (92, 533232), (388, 649152)]⟩,
  ⟨1344, 649152, [(483, 649152)]⟩,
  ⟨1449, 699867, [(483, 699867)]⟩,
  ⟨3, 1449, [(483, 1449)]⟩,
  ⟨4, 1932, [(483, 1932)]⟩,
  ⟨3, 23184, [(1, 4), (290, 3864), (192, 23184)]⟩,
  ⟨7, 11592, [(2, 483), (33, 1449), (448, 3864)]⟩,
  ⟨8, 3864, [(483, 3864)]⟩,
  ⟨7, 266616, [(1, 8), (389, 22218), (93, 266616)]⟩,
  ⟨7, 417312, [(1, 8), (410, 23184), (72, 417312)]⟩,
  ⟨12, 5796, [(483, 5796)]⟩,
  ⟨16, 7728, [(483, 7728)]⟩,
  ⟨18, 23184, [(7, 483), (28, 1288), (448, 23184)]⟩,
  ⟨18, 23184, [(5, 483), (38, 1449), (440, 23184)]⟩,
  ⟨16, 23184, [(3, 483), (55, 1449), (425, 23184)]⟩,
  ⟨16, 649152, [(1, 18), (366, 54096), (116, 649152)]⟩,
  ⟨21, 46368, [(1, 92), (26, 966), (456, 46368)]⟩,
  ⟨21, 54096, [(2, 112), (12, 966), (469, 27048)]⟩,
  ⟨21, 17388, [(1, 138), (10, 756), (472, 17388)]⟩,
  ⟨23, 88872, [(1, 138), (68, 3864), (414, 22218)]⟩,
  ⟨23, 54096, [(9, 294), (2, 483), (472, 54096)]⟩,
  ⟨21, 834624, [(1, 23), (356, 92736), (126, 417312)]⟩,
  ⟨24, 23184, [(9, 483), (4, 1449), (470, 23184)]⟩,
  ⟨23, 1112832, [(1, 24), (114, 139104), (368, 370944)]⟩,
  ⟨23, 741888, [(1, 24), (380, 247296), (102, 370944)]⟩,
  ⟨1, 23184, [(108, 138), (311, 1449), (64, 23184)]⟩,
  ⟨2, 69552, [(66, 138), (261, 17388), (156, 23184)]⟩,
  ⟨2, 486864, [(68, 138), (142, 23184), (273, 243432)]⟩,
  ⟨2, 486864, [(67, 138), (332, 23184), (84, 486864)]⟩,
  ⟨2, 324576, [(217, 441), (102, 23184), (164, 46368)]⟩,
  ⟨2, 649152, [(219, 441), (72, 23184), (192, 649152)]⟩,
  ⟨3, 699867, [(160, 483), (1, 621), (322, 699867)]⟩
]

def tree : Tree := (.node 3 (.node 1449 (.leaf 56) (.node 699867 (.node 1 (.node 483 (.leaf 23) (.node 8 (.node 3864 (.leaf 60) (.node 7 (.node 23184 (.node 417312 (.leaf 62) (.node 2 (.node 756 (.leaf 0) (.node 17388 (.node 1932 (.leaf 1) (.node 23 (.leaf 6) (.node 966 (.leaf 52) (.node 4 (.node 138 (.leaf 79) (.node 22218 (.node 266616 (.leaf 61) (.node 567 (.node 625968 (.leaf 33) (.node 672 (.node 649152 (.leaf 40) (.node 8694 (.node 10143 (.node 15456 (.node 1344 (.node 21 (.leaf 3) (.node 32 (.leaf 18) (.node 112 (.leaf 20) (.node 448 (.leaf 22) (.node 736 (.node 370944 (.node 92736 (.leaf 41) (.leaf 74)) (.leaf 28)) (.leaf 25)))))) (.leaf 54)) (.leaf 46)) (.leaf 45)) (.leaf 44))) (.leaf 39))) (.leaf 32))) (.leaf 72))) (.leaf 57))))) (.leaf 43))) (.node 32 (.node 1344 (.leaf 18) (.node 21 (.node 966 (.node 649152 (.leaf 51) (.leaf 54)) (.leaf 52)) (.leaf 3))) (.leaf 10)))) (.node 18 (.node 16 (.node 7728 (.leaf 64) (.node 24 (.node 576 (.leaf 12) (.node 2 (.node 966 (.leaf 52) (.node 649152 (.node 294 (.leaf 13) (.node 1344 (.leaf 54) (.node 54096 (.leaf 68) (.node 370944 (.node 23 (.node 139104 (.leaf 76) (.node 247296 (.leaf 77) (.node 448 (.node 417312 (.leaf 14) (.node 621 (.node 547722 (.leaf 2) (.leaf 49)) (.leaf 38))) (.leaf 29)))) (.leaf 73)) (.leaf 35))))) (.leaf 51))) (.node 21 (.node 28 (.node 32 (.node 896 (.leaf 15) (.node 1344 (.leaf 18) (.node 966 (.node 448 (.leaf 16) (.node 556416 (.leaf 17) (.node 417312 (.node 649152 (.node 294 (.leaf 13) (.node 8694 (.leaf 44) (.node 23 (.node 10143 (.leaf 45) (.node 15456 (.leaf 46) (.node 54096 (.leaf 68) (.node 370944 (.node 92736 (.leaf 74) (.node 139104 (.leaf 76) (.node 247296 (.leaf 77) (.leaf 29)))) (.leaf 35))))) (.leaf 5)))) (.leaf 54)) (.leaf 27)))) (.leaf 52)))) (.leaf 9)) (.leaf 7)) (.leaf 4)))) (.leaf 75))) (.leaf 67)) (.leaf 66))) (.leaf 59))) (.node 3864 (.node 23184 (.node 4 (.leaf 58) (.node 1932 (.node 2 (.node 756 (.leaf 0) (.node 17388 (.leaf 1) (.node 21 (.leaf 4) (.node 417312 (.node 966 (.leaf 52) (.node 138 (.node 441 (.leaf 24) (.node 243432 (.leaf 80) (.node 486864 (.leaf 81) (.node 576 (.node 649152 (.leaf 36) (.node 504 (.node 10143 (.node 27048 (.leaf 31) (.node 1344 (.node 32 (.leaf 18) (.node 92 (.leaf 19) (.node 112 (.leaf 20) (.leaf 70)))) (.leaf 54))) (.leaf 45)) (.leaf 30))) (.node 1344 (.node 32 (.leaf 18) (.node 92 (.leaf 19) (.node 112 (.leaf 20) (.node 649152 (.leaf 54) (.node 504 (.node 10143 (.node 27048 (.leaf 31) (.leaf 70)) (.leaf 45)) (.leaf 30)))))) (.leaf 34)))))) (.leaf 71))) (.leaf 43))))) (.node 966 (.node 649152 (.leaf 51) (.node 1344 (.node 32 (.leaf 18) (.node 417312 (.node 92 (.leaf 19) (.node 162288 (.node 112 (.leaf 20) (.node 448 (.leaf 21) (.node 736 (.leaf 42) (.node 486864 (.leaf 47) (.node 556416 (.leaf 50) (.leaf 26)))))) (.leaf 8))) (.leaf 10))) (.leaf 54))) (.leaf 52))) (.leaf 57))) (.node 18 (.node 16 (.node 7728 (.leaf 64) (.node 24 (.node 576 (.leaf 12) (.node 2 (.node 966 (.leaf 52) (.node 649152 (.node 294 (.leaf 13) (.node 1344 (.leaf 54) (.node 54096 (.leaf 68) (.node 370944 (.node 23 (.node 139104 (.leaf 76) (.node 247296 (.leaf 77) (.node 448 (.node 417312 (.leaf 14) (.node 621 (.node 547722 (.leaf 2) (.leaf 49)) (.leaf 38))) (.leaf 29)))) (.leaf 73)) (.leaf 35))))) (.leaf 51))) (.node 28 (.node 32 (.node 896 (.leaf 15) (.node 1344 (.leaf 18) (.node 21 (.node 966 (.node 448 (.leaf 16) (.node 556416 (.leaf 17) (.node 417312 (.node 649152 (.node 294 (.leaf 13) (.node 8694 (.leaf 44) (.node 23 (.node 10143 (.leaf 45) (.node 15456 (.leaf 46) (.node 54096 (.leaf 68) (.node 370944 (.node 92736 (.leaf 74) (.node 139104 (.leaf 76) (.node 247296 (.leaf 77) (.leaf 29)))) (.leaf 35))))) (.leaf 5)))) (.leaf 54)) (.leaf 27)))) (.leaf 52)) (.leaf 3)))) (.leaf 9)) (.leaf 7)))) (.leaf 75))) (.leaf 67)) (.leaf 66))) (.leaf 60)))) (.node 483 (.node 621 (.leaf 84) (.node 1344 (.node 649152 (.leaf 54) (.node 12 (.node 5796 (.leaf 63) (.node 417312 (.node 2 (.node 21 (.leaf 3) (.node 32 (.leaf 10) (.node 966 (.leaf 52) (.node 10143 (.node 23184 (.node 756 (.leaf 0) (.node 28 (.leaf 7) (.node 896 (.node 448 (.node 556416 (.leaf 27) (.leaf 17)) (.leaf 16)) (.leaf 15)))) (.leaf 51)) (.leaf 45))))) (.node 966 (.node 138 (.node 441 (.leaf 24) (.node 23184 (.node 486864 (.leaf 47) (.node 533232 (.leaf 48) (.node 547722 (.leaf 49) (.node 18 (.node 556416 (.leaf 50) (.node 1288 (.leaf 65) (.leaf 53))) (.leaf 2))))) (.leaf 83))) (.node 23184 (.node 486864 (.leaf 47) (.node 533232 (.leaf 48) (.node 547722 (.leaf 49) (.node 18 (.node 556416 (.leaf 50) (.node 1288 (.leaf 65) (.leaf 53))) (.leaf 2))))) (.leaf 78))) (.leaf 52))) (.leaf 37))) (.leaf 11))) (.node 32 (.node 649152 (.node 2 (.node 23184 (.leaf 9) (.node 417312 (.leaf 10) (.node 92 (.node 162288 (.leaf 8) (.node 112 (.node 7728 (.node 736 (.node 966 (.leaf 52) (.node 448 (.node 486864 (.node 556416 (.leaf 26) (.leaf 50)) (.leaf 47)) (.leaf 21))) (.leaf 42)) (.leaf 38)) (.leaf 20))) (.leaf 19)))) (.node 21 (.node 966 (.node 10143 (.leaf 45) (.node 23184 (.leaf 51) (.node 112 (.node 27048 (.leaf 70) (.node 138 (.node 441 (.leaf 24) (.node 46368 (.node 92 (.leaf 69) (.node 417312 (.node 8694 (.leaf 44) (.node 23 (.node 15456 (.leaf 46) (.node 448 (.node 736 (.leaf 25) (.node 370944 (.leaf 28) (.node 92736 (.leaf 74) (.leaf 41)))) (.leaf 22))) (.leaf 5))) (.leaf 19))) (.leaf 82))) (.leaf 78))) (.leaf 20)))) (.leaf 52)) (.leaf 3))) (.leaf 54)) (.leaf 18)))) (.leaf 23))) (.leaf 55))) (.node 1449 (.node 699867 (.leaf 55) (.node 1 (.node 483 (.leaf 23) (.node 621 (.node 1344 (.node 32 (.leaf 18) (.node 649152 (.leaf 54) (.node 2 (.node 21 (.leaf 3) (.node 966 (.leaf 52) (.node 10143 (.node 23184 (.node 112 (.leaf 20) (.node 27048 (.node 138 (.leaf 78) (.node 441 (.node 46368 (.leaf 82) (.node 92 (.node 417312 (.leaf 19) (.node 8694 (.node 23 (.leaf 5) (.node 15456 (.node 448 (.leaf 22) (.node 736 (.node 370944 (.node 92736 (.leaf 41) (.leaf 74)) (.leaf 28)) (.leaf 25))) (.leaf 46))) (.leaf 44))) (.leaf 69))) (.leaf 24))) (.leaf 70))) (.leaf 51)) (.leaf 45)))) (.node 23184 (.node 417312 (.node 92 (.leaf 19) (.node 162288 (.node 112 (.leaf 20) (.node 7728 (.leaf 38) (.node 736 (.leaf 42) (.node 966 (.node 448 (.leaf 21) (.node 486864 (.leaf 47) (.node 556416 (.leaf 50) (.leaf 26)))) (.leaf 52))))) (.leaf 8))) (.leaf 10)) (.leaf 9))))) (.node 649152 (.node 12 (.leaf 11) (.node 5796 (.node 417312 (.leaf 37) (.node 2 (.node 966 (.leaf 52) (.node 138 (.node 23184 (.leaf 78) (.node 486864 (.node 533232 (.node 547722 (.node 18 (.leaf 2) (.node 556416 (.node 1288 (.leaf 53) (.leaf 65)) (.leaf 50))) (.leaf 49)) (.leaf 48)) (.leaf 47))) (.node 441 (.node 23184 (.leaf 83) (.node 486864 (.node 533232 (.node 547722 (.node 18 (.leaf 2) (.node 556416 (.node 1288 (.leaf 53) (.leaf 65)) (.leaf 50))) (.leaf 49)) (.leaf 48)) (.leaf 47))) (.leaf 24)))) (.node 21 (.node 32 (.node 966 (.node 10143 (.leaf 45) (.node 23184 (.leaf 51) (.node 756 (.node 28 (.node 896 (.leaf 15) (.node 448 (.leaf 16) (.node 556416 (.leaf 17) (.leaf 27)))) (.leaf 7)) (.leaf 0)))) (.leaf 52)) (.leaf 10)) (.leaf 3)))) (.leaf 63))) (.leaf 54))) (.leaf 84))) (.node 483 (.node 8 (.node 3864 (.leaf 60) (.node 23184 (.node 18 (.leaf 66) (.node 16 (.leaf 67) (.node 7728 (.node 24 (.leaf 75) (.node 576 (.node 2 (.node 28 (.leaf 7) (.node 32 (.leaf 9) (.node 896 (.node 1344 (.node 21 (.leaf 3) (.node 966 (.leaf 52) (.node 448 (.node 556416 (.node 417312 (.leaf 27) (.node 649152 (.leaf 54) (.node 294 (.node 8694 (.node 23 (.leaf 5) (.node 10143 (.node 15456 (.node 54096 (.node 370944 (.leaf 35) (.node 92736 (.node 139104 (.node 247296 (.leaf 29) (.leaf 77)) (.leaf 76)) (.leaf 74))) (.leaf 68)) (.leaf 46)) (.leaf 45))) (.leaf 44)) (.leaf 13)))) (.leaf 17)) (.leaf 16)))) (.leaf 18)) (.leaf 15)))) (.node 966 (.node 649152 (.leaf 51) (.node 294 (.node 1344 (.node 54096 (.node 370944 (.leaf 35) (.node 23 (.leaf 73) (.node 139104 (.node 247296 (.node 448 (.leaf 29) (.node 417312 (.node 621 (.leaf 38) (.node 547722 (.leaf 49) (.leaf 2))) (.leaf 14))) (.leaf 77)) (.leaf 76)))) (.leaf 68)) (.leaf 54)) (.leaf 13))) (.leaf 52))) (.leaf 12))) (.leaf 64)))) (.node 4 (.node 1932 (.leaf 57) (.node 2 (.node 966 (.leaf 52) (.node 649152 (.node 1344 (.leaf 54) (.node 32 (.node 417312 (.leaf 10) (.node 92 (.node 162288 (.leaf 8) (.node 112 (.node 448 (.node 736 (.node 486864 (.node 556416 (.leaf 26) (.leaf 50)) (.leaf 47)) (.leaf 42)) (.leaf 21)) (.leaf 20))) (.leaf 19))) (.leaf 18))) (.leaf 51))) (.node 756 (.node 17388 (.node 21 (.node 417312 (.leaf 43) (.node 966 (.node 138 (.leaf 71) (.node 441 (.node 243432 (.node 486864 (.node 576 (.node 1344 (.leaf 34) (.node 32 (.node 92 (.node 112 (.node 649152 (.node 504 (.leaf 30) (.node 10143 (.leaf 45) (.node 27048 (.leaf 70) (.leaf 31)))) (.leaf 54)) (.leaf 20)) (.leaf 19)) (.leaf 18))) (.node 649152 (.node 504 (.leaf 30) (.node 10143 (.leaf 45) (.node 27048 (.node 1344 (.leaf 54) (.node 32 (.node 92 (.node 112 (.leaf 70) (.leaf 20)) (.leaf 19)) (.leaf 18))) (.leaf 31)))) (.leaf 36))) (.leaf 81)) (.leaf 80)) (.leaf 24))) (.leaf 52))) (.leaf 4)) (.leaf 1)) (.leaf 0)))) (.leaf 58)))) (.node 3864 (.node 7 (.leaf 59) (.node 23184 (.node 18 (.leaf 66) (.node 16 (.leaf 67) (.node 7728 (.node 24 (.leaf 75) (.node 576 (.node 2 (.node 21 (.leaf 4) (.node 28 (.leaf 7) (.node 32 (.leaf 9) (.node 896 (.node 1344 (.node 966 (.leaf 52) (.node 448 (.node 556416 (.node 417312 (.leaf 27) (.node 649152 (.leaf 54) (.node 294 (.node 8694 (.node 23 (.leaf 5) (.node 10143 (.node 15456 (.node 54096 (.node 370944 (.leaf 35) (.node 92736 (.node 139104 (.node 247296 (.leaf 29) (.leaf 77)) (.leaf 76)) (.leaf 74))) (.leaf 68)) (.leaf 46)) (.leaf 45))) (.leaf 44)) (.leaf 13)))) (.leaf 17)) (.leaf 16))) (.leaf 18)) (.leaf 15))))) (.node 966 (.node 649152 (.leaf 51) (.node 294 (.node 1344 (.node 54096 (.node 370944 (.leaf 35) (.node 23 (.leaf 73) (.node 139104 (.node 247296 (.node 448 (.leaf 29) (.node 417312 (.node 621 (.leaf 38) (.node 547722 (.leaf 49) (.leaf 2))) (.leaf 14))) (.leaf 77)) (.leaf 76)))) (.leaf 68)) (.leaf 54)) (.leaf 13))) (.leaf 52))) (.leaf 12))) (.leaf 64)))) (.node 417312 (.node 2 (.node 32 (.leaf 10) (.node 1344 (.node 21 (.leaf 3) (.node 966 (.leaf 52) (.node 649152 (.leaf 54) (.leaf 51)))) (.leaf 18))) (.node 756 (.node 17388 (.leaf 43) (.node 1932 (.node 23 (.node 966 (.node 4 (.leaf 57) (.node 138 (.node 22218 (.leaf 72) (.node 266616 (.node 567 (.leaf 32) (.node 625968 (.node 672 (.leaf 39) (.node 649152 (.node 8694 (.leaf 44) (.node 10143 (.leaf 45) (.node 15456 (.leaf 46) (.node 1344 (.leaf 54) (.node 21 (.node 32 (.node 112 (.node 448 (.node 736 (.leaf 25) (.node 370944 (.leaf 28) (.node 92736 (.leaf 74) (.leaf 41)))) (.leaf 22)) (.leaf 20)) (.leaf 18)) (.leaf 3)))))) (.leaf 40))) (.leaf 33))) (.leaf 61))) (.leaf 79))) (.leaf 52)) (.leaf 6)) (.leaf 1))) (.leaf 0))) (.leaf 62)))) (.leaf 60))) (.leaf 23)))) (.leaf 56)))

theorem upper : Forces 483 699867 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(483) = 699867 -/
theorem f2 (N : ℕ) : Forces 483 N ↔ 699867 ≤ N := by
  have := iff_of_upper 483 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K483
