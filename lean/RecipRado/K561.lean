import RecipRado.Lower

/-! Certificate for k = 561: every 2-colouring of [1, 944163] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000

namespace RecipRado.K561

def cls : List Iden := [
  ⟨2, 107712, [(1, 3), (16, 99), (544, 107712)]⟩,
  ⟨2, 53856, [(1, 3), (32, 204), (528, 53856)]⟩,
  ⟨2, 6732, [(1, 3), (2, 2244), (558, 3366)]⟩,
  ⟨2, 74052, [(1, 3), (362, 2244), (198, 37026)]⟩,
  ⟨2, 296208, [(1, 4), (76, 306), (484, 296208)]⟩,
  ⟨2, 37026, [(6, 17), (489, 3366), (66, 37026)]⟩,
  ⟨2, 121176, [(16, 33), (201, 30294), (344, 40392)]⟩,
  ⟨2, 3366, [(1, 34), (116, 561), (444, 1683)]⟩,
  ⟨1, 161568, [(1, 18), (32, 34), (528, 161568)]⟩,
  ⟨1, 71808, [(12, 32), (21, 34), (528, 71808)]⟩,
  ⟨1, 592416, [(32, 33), (1, 34), (528, 592416)]⟩,
  ⟨1, 2244, [(3, 34), (12, 66), (546, 748)]⟩,
  ⟨1, 38148, [(15, 34), (36, 66), (510, 38148)]⟩,
  ⟨1, 574464, [(18, 34), (31, 66), (512, 574464)]⟩,
  ⟨1, 612, [(3, 34), (558, 612)]⟩,
  ⟨1, 20196, [(22, 34), (132, 1188), (407, 1683)]⟩,
  ⟨1, 26928, [(22, 34), (341, 1496), (198, 1584)]⟩,
  ⟨1, 296208, [(27, 34), (325, 1584), (209, 296208)]⟩,
  ⟨1, 74052, [(32, 34), (89, 1683), (440, 74052)]⟩,
  ⟨1, 17952, [(33, 34), (528, 17952)]⟩,
  ⟨1, 121176, [(67, 68), (300, 30294), (194, 40392)]⟩,
  ⟨1, 114444, [(101, 102), (202, 38148), (258, 57222)]⟩,
  ⟨1, 444312, [(120, 121), (48, 40392), (393, 55539)]⟩,
  ⟨1, 10098, [(22, 187), (516, 594), (23, 1683)]⟩,
  ⟨1, 37026, [(319, 363), (166, 1683), (76, 3366)]⟩,
  ⟨1, 561, [(561, 561)]⟩,
  ⟨3, 944163, [(20, 187), (82, 363), (459, 944163)]⟩,
  ⟨612, 3776652, [(1, 1188), (16, 74052), (544, 944163)]⟩,
  ⟨612, 888624, [(1, 1496), (149, 296208), (411, 888624)]⟩,
  ⟨612, 1777248, [(1, 1683), (21, 161568), (539, 592416)]⟩,
  ⟨704, 574464, [(1, 2244), (560, 574464)]⟩,
  ⟨704, 120852864, [(13, 37026), (38, 71808), (510, 944163)]⟩,
  ⟨748, 574464, [(6, 17952), (3, 71808), (552, 574464)]⟩,
  ⟨792, 18957312, [(3, 26928), (110, 296208), (448, 574464)]⟩,
  ⟨918, 11329956, [(3, 30294), (52, 114444), (506, 944163)]⟩,
  ⟨2, 1122, [(561, 1122)]⟩,
  ⟨1156, 33989868, [(6, 38148), (27, 181764), (528, 944163)]⟩,
  ⟨1188, 3776652, [(6, 55539), (19, 114444), (536, 944163)]⟩,
  ⟨1452, 15106608, [(3, 57222), (4, 80784), (554, 944163)]⟩,
  ⟨1584, 888624, [(561, 888624)]⟩,
  ⟨1683, 944163, [(561, 944163)]⟩,
  ⟨3, 1683, [(561, 1683)]⟩,
  ⟨4, 2244, [(561, 2244)]⟩,
  ⟨3, 53856, [(1, 4), (216, 3366), (344, 17952)]⟩,
  ⟨3, 148104, [(1, 4), (362, 4488), (198, 74052)]⟩,
  ⟨3, 24684, [(1, 4), (499, 6171), (61, 24684)]⟩,
  ⟨6, 13464, [(6, 306), (15, 561), (540, 4488)]⟩,
  ⟨8, 148104, [(3, 792), (228, 3366), (330, 6171)]⟩,
  ⟨6, 49368, [(1, 8), (499, 12342), (61, 49368)]⟩,
  ⟨17, 24684, [(1, 102), (6, 1452), (554, 12342)]⟩,
  ⟨17, 17952, [(3, 187), (14, 1122), (544, 17952)]⟩,
  ⟨18, 53856, [(1, 66), (16, 1584), (544, 17952)]⟩,
  ⟨1, 2244, [(153, 187), (408, 2244)]⟩,
  ⟨2, 181764, [(53, 108), (235, 30294), (273, 181764)]⟩,
  ⟨2, 296208, [(93, 187), (162, 98736), (306, 296208)]⟩,
  ⟨3, 3366, [(2, 34), (73, 561), (486, 3366)]⟩,
  ⟨3, 12359952, [(88, 272), (405, 45441), (68, 76296)]⟩,
  ⟨3, 363528, [(122, 374), (255, 45441), (184, 121176)]⟩,
  ⟨3, 1888326, [(183, 561), (4, 594), (374, 944163)]⟩,
  ⟨4, 60588, [(4, 17), (334, 30294), (223, 60588)]⟩,
  ⟨32, 305184, [(9, 561), (25, 17952), (527, 38148)]⟩,
  ⟨33, 161568, [(1, 66), (236, 17952), (324, 161568)]⟩,
  ⟨33, 121176, [(1, 68), (38, 3366), (522, 121176)]⟩,
  ⟨33, 646272, [(1, 108), (16, 1188), (544, 71808)]⟩,
  ⟨33, 37026, [(1, 121), (8, 1122), (552, 37026)]⟩,
  ⟨33, 1258884, [(1, 121), (17, 1156), (543, 74052)]⟩,
  ⟨33, 26928, [(1, 187), (16, 3366), (544, 26928)]⟩,
  ⟨33, 76296, [(2, 204), (15, 1122), (544, 76296)]⟩,
  ⟨33, 74052, [(2, 374), (9, 3366), (550, 24684)]⟩,
  ⟨34, 74052, [(1, 99), (10, 2244), (550, 37026)]⟩,
  ⟨34, 40392, [(1, 99), (20, 3366), (540, 40392)]⟩,
  ⟨34, 53856, [(1, 99), (32, 3366), (528, 53856)]⟩,
  ⟨34, 114444, [(1, 99), (50, 3366), (510, 114444)]⟩,
  ⟨34, 60588, [(2, 102), (1, 1683), (558, 60588)]⟩,
  ⟨34, 90882, [(1, 187), (11, 918), (549, 45441)]⟩,
  ⟨34, 80784, [(3, 187), (6, 918), (552, 80784)]⟩,
  ⟨34, 444312, [(2, 187), (9, 1188), (550, 49368)]⟩,
  ⟨34, 107712, [(3, 187), (14, 1683), (544, 107712)]⟩,
  ⟨34, 30294, [(2, 187), (1, 3366), (558, 30294)]⟩,
  ⟨34, 114444, [(2, 187), (15, 3366), (544, 38148)]⟩,
  ⟨34, 111078, [(2, 187), (31, 3366), (528, 55539)]⟩,
  ⟨34, 57222, [(2, 187), (32, 3366), (527, 57222)]⟩,
  ⟨34, 181764, [(4, 187), (17, 3366), (540, 181764)]⟩,
  ⟨34, 296208, [(4, 272), (29, 2244), (528, 296208)]⟩,
  ⟨34, 98736, [(8, 363), (1, 561), (552, 98736)]⟩,
  ⟨34, 296208, [(1, 363), (56, 2244), (504, 296208)]⟩
]

def tree : Tree := (.node 3 (.node 1683 (.leaf 41) (.node 944163 (.node 1 (.node 561 (.leaf 25) (.node 2 (.node 1122 (.leaf 35) (.node 4 (.node 2244 (.leaf 42) (.node 1584 (.node 888624 (.leaf 39) (.node 34 (.node 612 (.leaf 14) (.node 1496 (.leaf 16) (.node 296208 (.leaf 17) (.leaf 28)))) (.node 187 (.node 363 (.leaf 26) (.node 98736 (.node 296208 (.leaf 54) (.leaf 85)) (.leaf 84))) (.node 107712 (.node 99 (.leaf 0) (.node 37026 (.node 17 (.node 3366 (.leaf 5) (.node 40392 (.node 53856 (.node 204 (.leaf 1) (.node 114444 (.node 30294 (.node 33 (.leaf 6) (.node 68 (.leaf 20) (.node 918 (.leaf 34) (.node 60588 (.leaf 59) (.node 121176 (.node 26928 (.node 76296 (.node 102 (.node 45441 (.node 272 (.leaf 56) (.node 374 (.leaf 57) (.node 24684 (.node 6171 (.leaf 45) (.node 80784 (.node 38148 (.node 57222 (.leaf 21) (.leaf 81)) (.leaf 79)) (.leaf 75))) (.leaf 68)))) (.leaf 74)) (.leaf 73)) (.leaf 67)) (.leaf 66)) (.leaf 62)))))) (.leaf 78)) (.leaf 72))) (.leaf 71)) (.leaf 70))) (.node 17952 (.node 3366 (.leaf 43) (.node 40392 (.node 53856 (.node 204 (.leaf 1) (.node 114444 (.node 30294 (.node 33 (.leaf 6) (.node 68 (.leaf 20) (.node 918 (.leaf 34) (.node 121176 (.node 26928 (.node 76296 (.node 45441 (.node 272 (.leaf 56) (.node 374 (.leaf 57) (.node 24684 (.node 6171 (.leaf 45) (.node 80784 (.node 38148 (.node 55539 (.node 121 (.leaf 22) (.node 1188 (.leaf 37) (.node 49368 (.node 57222 (.node 102 (.leaf 21) (.node 1452 (.leaf 38) (.node 12342 (.node 60588 (.node 181764 (.node 1156 (.leaf 36) (.node 108 (.leaf 53) (.node 71808 (.node 704 (.leaf 31) (.node 574464 (.node 748 (.leaf 32) (.node 74052 (.node 4488 (.leaf 44) (.node 296208 (.node 306 (.leaf 4) (.node 792 (.leaf 33) (.node 6 (.node 8 (.leaf 48) (.leaf 47)) (.leaf 46)))) (.leaf 83))) (.leaf 65))) (.leaf 30))) (.leaf 63)))) (.leaf 82)) (.leaf 73)) (.leaf 49)))) (.leaf 81)) (.leaf 76)))) (.leaf 80)) (.leaf 79)) (.leaf 75))) (.leaf 68)))) (.leaf 74)) (.leaf 67)) (.leaf 66)) (.leaf 62))))) (.leaf 78)) (.leaf 72))) (.leaf 71)) (.leaf 70))) (.leaf 50))) (.leaf 69))) (.leaf 77))))) (.node 888624 (.node 34 (.node 612 (.leaf 14) (.node 17952 (.leaf 19) (.node 18 (.node 161568 (.leaf 8) (.node 592416 (.node 33 (.leaf 10) (.node 66 (.node 748 (.leaf 11) (.node 38148 (.leaf 12) (.node 574464 (.leaf 13) (.node 704 (.node 71808 (.node 32 (.leaf 9) (.leaf 60)) (.leaf 32)) (.leaf 30))))) (.leaf 61))) (.leaf 29))) (.node 66 (.node 748 (.leaf 11) (.node 38148 (.leaf 12) (.node 574464 (.leaf 13) (.node 704 (.node 71808 (.node 32 (.leaf 9) (.leaf 60)) (.leaf 32)) (.leaf 30))))) (.leaf 51))))) (.node 187 (.node 363 (.leaf 26) (.node 98736 (.node 296208 (.leaf 54) (.leaf 85)) (.leaf 84))) (.node 107712 (.node 99 (.leaf 0) (.node 37026 (.node 17 (.node 3366 (.leaf 5) (.node 40392 (.node 53856 (.node 204 (.leaf 1) (.node 114444 (.node 30294 (.node 33 (.leaf 6) (.node 68 (.leaf 20) (.node 918 (.leaf 34) (.node 60588 (.leaf 59) (.node 121176 (.node 26928 (.node 76296 (.node 102 (.node 45441 (.node 272 (.leaf 56) (.node 374 (.leaf 57) (.node 24684 (.node 6171 (.leaf 45) (.node 80784 (.node 38148 (.node 57222 (.leaf 21) (.leaf 81)) (.leaf 79)) (.leaf 75))) (.leaf 68)))) (.leaf 74)) (.leaf 73)) (.leaf 67)) (.leaf 66)) (.leaf 62)))))) (.leaf 78)) (.leaf 72))) (.leaf 71)) (.leaf 70))) (.node 17952 (.node 3366 (.leaf 43) (.node 40392 (.node 53856 (.node 204 (.leaf 1) (.node 114444 (.node 30294 (.node 33 (.leaf 6) (.node 68 (.leaf 20) (.node 918 (.leaf 34) (.node 121176 (.node 26928 (.node 76296 (.node 45441 (.node 272 (.leaf 56) (.node 374 (.leaf 57) (.node 24684 (.node 6171 (.leaf 45) (.node 80784 (.node 38148 (.node 55539 (.node 121 (.leaf 22) (.node 1188 (.leaf 37) (.node 49368 (.node 57222 (.node 102 (.leaf 21) (.node 1452 (.leaf 38) (.node 12342 (.node 60588 (.node 181764 (.node 1156 (.leaf 36) (.node 108 (.leaf 53) (.node 71808 (.node 704 (.leaf 31) (.node 574464 (.node 748 (.leaf 32) (.node 74052 (.node 4488 (.leaf 44) (.node 296208 (.node 306 (.leaf 4) (.node 792 (.leaf 33) (.node 6 (.node 8 (.leaf 48) (.leaf 47)) (.leaf 46)))) (.leaf 83))) (.leaf 65))) (.leaf 30))) (.leaf 63)))) (.leaf 82)) (.leaf 73)) (.leaf 49)))) (.leaf 81)) (.leaf 76)))) (.leaf 80)) (.leaf 79)) (.leaf 75))) (.leaf 68)))) (.leaf 74)) (.leaf 67)) (.leaf 66)) (.leaf 62))))) (.leaf 78)) (.leaf 72))) (.leaf 71)) (.leaf 70))) (.leaf 50))) (.leaf 69))) (.leaf 77)))) (.leaf 39)))) (.node 2244 (.node 3366 (.leaf 2) (.node 37026 (.leaf 3) (.node 187 (.leaf 52) (.node 34 (.node 612 (.leaf 14) (.node 17952 (.leaf 19) (.node 17 (.node 1584 (.node 1496 (.leaf 16) (.node 296208 (.leaf 17) (.node 888624 (.leaf 39) (.leaf 28)))) (.node 888624 (.node 18 (.node 161568 (.leaf 8) (.node 592416 (.node 33 (.leaf 10) (.node 66 (.node 748 (.leaf 11) (.node 38148 (.leaf 12) (.node 574464 (.leaf 13) (.node 71808 (.node 32 (.leaf 9) (.leaf 60)) (.leaf 32))))) (.leaf 61))) (.leaf 29))) (.node 66 (.node 748 (.leaf 11) (.node 38148 (.leaf 12) (.node 574464 (.leaf 13) (.node 71808 (.node 32 (.leaf 9) (.leaf 60)) (.leaf 32))))) (.leaf 51))) (.leaf 39))) (.leaf 50)))) (.node 107712 (.node 99 (.leaf 0) (.node 40392 (.node 53856 (.node 204 (.leaf 1) (.node 114444 (.node 30294 (.node 33 (.leaf 6) (.node 68 (.leaf 20) (.node 918 (.leaf 34) (.node 121176 (.node 121 (.node 55539 (.leaf 22) (.leaf 80)) (.leaf 64)) (.leaf 62))))) (.leaf 78)) (.leaf 72))) (.leaf 71)) (.leaf 70))) (.leaf 77)))))) (.leaf 42)))) (.node 34 (.node 612 (.leaf 14) (.node 17952 (.leaf 19) (.node 1122 (.node 1584 (.node 1496 (.leaf 16) (.node 296208 (.leaf 17) (.node 888624 (.leaf 39) (.leaf 28)))) (.node 888624 (.node 18 (.node 161568 (.leaf 8) (.node 592416 (.node 33 (.leaf 10) (.node 66 (.node 748 (.leaf 11) (.node 38148 (.leaf 12) (.node 574464 (.leaf 13) (.node 71808 (.node 32 (.leaf 9) (.leaf 60)) (.leaf 32))))) (.leaf 61))) (.leaf 29))) (.node 66 (.node 748 (.leaf 11) (.node 38148 (.leaf 12) (.node 574464 (.leaf 13) (.node 71808 (.node 32 (.leaf 9) (.leaf 60)) (.leaf 32))))) (.leaf 51))) (.leaf 39))) (.leaf 35)))) (.leaf 7)))) (.node 561 (.node 594 (.leaf 58) (.node 187 (.node 363 (.leaf 26) (.node 3366 (.node 34 (.leaf 55) (.node 612 (.node 1188 (.node 74052 (.leaf 27) (.leaf 18)) (.leaf 15)) (.leaf 14))) (.leaf 24))) (.leaf 23))) (.leaf 25))) (.leaf 40))) (.node 1683 (.node 944163 (.leaf 40) (.node 1 (.node 561 (.leaf 25) (.node 594 (.node 187 (.leaf 23) (.node 363 (.node 3366 (.leaf 24) (.node 34 (.node 612 (.leaf 14) (.node 1188 (.leaf 15) (.node 74052 (.leaf 18) (.leaf 27)))) (.leaf 55))) (.leaf 26))) (.leaf 58))) (.node 561 (.node 2 (.node 34 (.leaf 7) (.node 612 (.node 17952 (.node 1122 (.leaf 35) (.node 1584 (.node 888624 (.leaf 39) (.node 18 (.node 66 (.leaf 51) (.node 748 (.node 38148 (.node 574464 (.node 71808 (.leaf 32) (.node 32 (.leaf 60) (.leaf 9))) (.leaf 13)) (.leaf 12)) (.leaf 11))) (.node 161568 (.node 592416 (.leaf 29) (.node 33 (.node 66 (.leaf 61) (.node 748 (.node 38148 (.node 574464 (.node 71808 (.leaf 32) (.node 32 (.leaf 60) (.leaf 9))) (.leaf 13)) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 8)))) (.node 1496 (.node 296208 (.node 888624 (.leaf 28) (.leaf 39)) (.leaf 17)) (.leaf 16)))) (.leaf 19)) (.leaf 14))) (.node 1122 (.node 4 (.node 2244 (.leaf 42) (.node 3366 (.node 37026 (.node 187 (.node 34 (.node 107712 (.leaf 77) (.node 99 (.node 40392 (.leaf 70) (.node 53856 (.leaf 71) (.node 204 (.node 114444 (.leaf 72) (.node 30294 (.leaf 78) (.node 33 (.node 68 (.node 918 (.node 121176 (.leaf 62) (.node 121 (.leaf 64) (.node 55539 (.leaf 80) (.leaf 22)))) (.leaf 34)) (.leaf 20)) (.leaf 6)))) (.leaf 1)))) (.leaf 0))) (.node 612 (.node 17952 (.node 17 (.leaf 50) (.node 1584 (.node 888624 (.leaf 39) (.node 18 (.node 66 (.leaf 51) (.node 748 (.node 38148 (.node 574464 (.node 71808 (.leaf 32) (.node 32 (.leaf 60) (.leaf 9))) (.leaf 13)) (.leaf 12)) (.leaf 11))) (.node 161568 (.node 592416 (.leaf 29) (.node 33 (.node 66 (.leaf 61) (.node 748 (.node 38148 (.node 574464 (.node 71808 (.leaf 32) (.node 32 (.leaf 60) (.leaf 9))) (.leaf 13)) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 8)))) (.node 1496 (.node 296208 (.node 888624 (.leaf 28) (.leaf 39)) (.leaf 17)) (.leaf 16)))) (.leaf 19)) (.leaf 14))) (.leaf 52)) (.leaf 3)) (.leaf 2))) (.node 2244 (.node 1584 (.node 888624 (.leaf 39) (.node 34 (.node 187 (.node 107712 (.leaf 77) (.node 99 (.node 37026 (.leaf 69) (.node 17 (.node 17952 (.leaf 50) (.node 3366 (.node 40392 (.leaf 70) (.node 53856 (.leaf 71) (.node 204 (.node 114444 (.leaf 72) (.node 30294 (.leaf 78) (.node 33 (.node 68 (.node 918 (.node 121176 (.leaf 62) (.node 26928 (.leaf 66) (.node 76296 (.leaf 67) (.node 45441 (.leaf 74) (.node 272 (.node 374 (.node 24684 (.leaf 68) (.node 6171 (.node 80784 (.leaf 75) (.node 38148 (.leaf 79) (.node 55539 (.leaf 80) (.node 121 (.node 1188 (.node 49368 (.leaf 76) (.node 57222 (.leaf 81) (.node 102 (.node 1452 (.node 12342 (.leaf 49) (.node 60588 (.leaf 73) (.node 181764 (.leaf 82) (.node 1156 (.node 108 (.node 71808 (.leaf 63) (.node 704 (.node 574464 (.leaf 30) (.node 748 (.node 74052 (.leaf 65) (.node 4488 (.node 296208 (.leaf 83) (.node 306 (.node 792 (.node 6 (.leaf 46) (.node 8 (.leaf 47) (.leaf 48))) (.leaf 33)) (.leaf 4))) (.leaf 44))) (.leaf 32))) (.leaf 31))) (.leaf 53)) (.leaf 36))))) (.leaf 38)) (.leaf 21)))) (.leaf 37)) (.leaf 22))))) (.leaf 45))) (.leaf 57)) (.leaf 56)))))) (.leaf 34)) (.leaf 20)) (.leaf 6)))) (.leaf 1)))) (.leaf 43))) (.node 3366 (.node 40392 (.leaf 70) (.node 53856 (.leaf 71) (.node 204 (.node 114444 (.leaf 72) (.node 30294 (.leaf 78) (.node 33 (.node 68 (.node 918 (.node 60588 (.node 121176 (.leaf 62) (.node 26928 (.leaf 66) (.node 76296 (.leaf 67) (.node 102 (.leaf 73) (.node 45441 (.leaf 74) (.node 272 (.node 374 (.node 24684 (.leaf 68) (.node 6171 (.node 80784 (.leaf 75) (.node 38148 (.leaf 79) (.node 57222 (.leaf 81) (.leaf 21)))) (.leaf 45))) (.leaf 57)) (.leaf 56))))))) (.leaf 59)) (.leaf 34)) (.leaf 20)) (.leaf 6)))) (.leaf 1)))) (.leaf 5)))) (.leaf 0))) (.node 363 (.node 98736 (.leaf 84) (.node 296208 (.leaf 85) (.leaf 54))) (.leaf 26))) (.node 612 (.node 17952 (.node 18 (.node 66 (.leaf 51) (.node 748 (.node 38148 (.node 574464 (.node 704 (.leaf 30) (.node 71808 (.leaf 32) (.node 32 (.leaf 60) (.leaf 9)))) (.leaf 13)) (.leaf 12)) (.leaf 11))) (.node 161568 (.node 592416 (.leaf 29) (.node 33 (.node 66 (.leaf 61) (.node 748 (.node 38148 (.node 574464 (.node 704 (.leaf 30) (.node 71808 (.leaf 32) (.node 32 (.leaf 60) (.leaf 9)))) (.leaf 13)) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 8))) (.leaf 19)) (.leaf 14)))) (.node 888624 (.node 34 (.node 187 (.node 107712 (.leaf 77) (.node 99 (.node 37026 (.leaf 69) (.node 17 (.node 17952 (.leaf 50) (.node 3366 (.node 40392 (.leaf 70) (.node 53856 (.leaf 71) (.node 204 (.node 114444 (.leaf 72) (.node 30294 (.leaf 78) (.node 33 (.node 68 (.node 918 (.node 121176 (.leaf 62) (.node 26928 (.leaf 66) (.node 76296 (.leaf 67) (.node 45441 (.leaf 74) (.node 272 (.node 374 (.node 24684 (.leaf 68) (.node 6171 (.node 80784 (.leaf 75) (.node 38148 (.leaf 79) (.node 55539 (.leaf 80) (.node 121 (.node 1188 (.node 49368 (.leaf 76) (.node 57222 (.leaf 81) (.node 102 (.node 1452 (.node 12342 (.leaf 49) (.node 60588 (.leaf 73) (.node 181764 (.leaf 82) (.node 1156 (.node 108 (.node 71808 (.leaf 63) (.node 704 (.node 574464 (.leaf 30) (.node 748 (.node 74052 (.leaf 65) (.node 4488 (.node 296208 (.leaf 83) (.node 306 (.node 792 (.node 6 (.leaf 46) (.node 8 (.leaf 47) (.leaf 48))) (.leaf 33)) (.leaf 4))) (.leaf 44))) (.leaf 32))) (.leaf 31))) (.leaf 53)) (.leaf 36))))) (.leaf 38)) (.leaf 21)))) (.leaf 37)) (.leaf 22))))) (.leaf 45))) (.leaf 57)) (.leaf 56)))))) (.leaf 34)) (.leaf 20)) (.leaf 6)))) (.leaf 1)))) (.leaf 43))) (.node 3366 (.node 40392 (.leaf 70) (.node 53856 (.leaf 71) (.node 204 (.node 114444 (.leaf 72) (.node 30294 (.leaf 78) (.node 33 (.node 68 (.node 918 (.node 60588 (.node 121176 (.leaf 62) (.node 26928 (.leaf 66) (.node 76296 (.leaf 67) (.node 102 (.leaf 73) (.node 45441 (.leaf 74) (.node 272 (.node 374 (.node 24684 (.leaf 68) (.node 6171 (.node 80784 (.leaf 75) (.node 38148 (.leaf 79) (.node 57222 (.leaf 81) (.leaf 21)))) (.leaf 45))) (.leaf 57)) (.leaf 56))))))) (.leaf 59)) (.leaf 34)) (.leaf 20)) (.leaf 6)))) (.leaf 1)))) (.leaf 5)))) (.leaf 0))) (.node 363 (.node 98736 (.leaf 84) (.node 296208 (.leaf 85) (.leaf 54))) (.leaf 26))) (.node 612 (.node 1496 (.node 296208 (.leaf 28) (.leaf 17)) (.leaf 16)) (.leaf 14))) (.leaf 39))) (.leaf 42))) (.leaf 35))) (.leaf 25)))) (.leaf 41)))

theorem upper : Forces 561 944163 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(561) = 944163 -/
theorem f2 (N : ℕ) : Forces 561 N ↔ 944163 ≤ N := by
  have := iff_of_upper 561 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K561
