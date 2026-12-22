import RecipRado.Lower

/-! Certificate for k = 687: every 2-colouring of [1, 1415907] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K687

def cls : List Iden := [
  ⟨2, 5496, [(1, 3), (230, 2748), (456, 5496)]⟩,
  ⟨2, 395712, [(2, 16), (456, 1728), (229, 2061)]⟩,
  ⟨2, 15552, [(3, 24), (360, 1728), (324, 1944)]⟩,
  ⟨2, 1335528, [(30, 72), (171, 2061), (486, 1335528)]⟩,
  ⟨2, 1335528, [(40, 81), (278, 49464), (369, 667764)]⟩,
  ⟨2, 7776, [(9, 144), (30, 288), (648, 1944)]⟩,
  ⟨1, 1335528, [(20, 24), (343, 2061), (324, 1335528)]⟩,
  ⟨1, 593568, [(80, 81), (143, 12366), (464, 593568)]⟩,
  ⟨1, 1187136, [(80, 81), (223, 18549), (384, 1187136)]⟩,
  ⟨1, 395712, [(98, 144), (360, 1728), (229, 2061)]⟩,
  ⟨1, 395712, [(223, 288), (6, 1728), (458, 2061)]⟩,
  ⟨1, 197856, [(287, 288), (287, 98928), (113, 197856)]⟩,
  ⟨1, 5184, [(3, 324), (344, 576), (340, 864)]⟩,
  ⟨1, 687, [(687, 687)]⟩,
  ⟨687, 1187136, [(1, 1374), (178, 593568), (508, 1187136)]⟩,
  ⟨687, 1406976, [(1, 1832), (198, 351744), (488, 1406976)]⟩,
  ⟨687, 1406976, [(1, 1832), (594, 703488), (92, 1406976)]⟩,
  ⟨687, 890352, [(1, 1944), (19, 98928), (667, 890352)]⟩,
  ⟨687, 1001646, [(1, 2061), (11, 37098), (675, 1001646)]⟩,
  ⟨687, 3165696, [(1, 2061), (78, 197856), (608, 1055232)]⟩,
  ⟨687, 1335528, [(1, 2061), (122, 222588), (564, 1335528)]⟩,
  ⟨687, 890352, [(1, 2061), (89, 296784), (597, 890352)]⟩,
  ⟨687, 1001646, [(1, 2061), (143, 333882), (543, 1001646)]⟩,
  ⟨687, 1335528, [(1, 2061), (305, 445176), (381, 1335528)]⟩,
  ⟨687, 1055232, [(1, 2061), (338, 527616), (348, 1055232)]⟩,
  ⟨687, 1335528, [(1, 2061), (610, 667764), (76, 1335528)]⟩,
  ⟨687, 1335528, [(2, 5496), (4, 55647), (681, 667764)]⟩,
  ⟨687, 5342112, [(1, 5496), (90, 333882), (596, 593568)]⟩,
  ⟨687, 1335528, [(1, 5496), (329, 445176), (357, 667764)]⟩,
  ⟨687, 593568, [(5, 18549), (2, 49464), (680, 593568)]⟩,
  ⟨687, 791424, [(15, 24732), (672, 791424)]⟩,
  ⟨864, 7122816, [(1, 5496), (20, 87936), (666, 890352)]⟩,
  ⟨864, 18994176, [(4, 98928), (75, 296784), (608, 703488)]⟩,
  ⟨916, 890352, [(1, 4122), (2, 24732), (684, 890352)]⟩,
  ⟨916, 791424, [(2, 87936), (23, 98928), (662, 791424)]⟩,
  ⟨972, 890352, [(3, 98928), (41, 148392), (643, 890352)]⟩,
  ⟨1024, 4220928, [(1, 2748), (528, 1055232), (158, 1406976)]⟩,
  ⟨1024, 37988352, [(81, 148392), (606, 1406976)]⟩,
  ⟨1024, 703488, [(687, 703488)]⟩,
  ⟨1296, 28491264, [(3, 55647), (12, 148392), (672, 1055232)]⟩,
  ⟨1296, 8013168, [(7, 98928), (22, 500823), (658, 1001646)]⟩,
  ⟨1296, 4748544, [(4, 98928), (148, 527616), (535, 1187136)]⟩,
  ⟨1374, 1406976, [(1, 5496), (82, 703488), (604, 1406976)]⟩,
  ⟨1374, 1335528, [(3, 74196), (78, 333882), (606, 1335528)]⟩,
  ⟨1374, 32052672, [(6, 98928), (81, 500823), (600, 1187136)]⟩,
  ⟨1374, 3165696, [(3, 98928), (52, 527616), (632, 1055232)]⟩,
  ⟨1374, 42736896, [(24, 197856), (96, 527616), (567, 1335528)]⟩,
  ⟨2, 1374, [(687, 1374)]⟩,
  ⟨1458, 1335528, [(2, 37098), (53, 333882), (632, 1335528)]⟩,
  ⟨1458, 305835912, [(26, 445176), (203, 667764), (458, 1415907)]⟩,
  ⟨1458, 305835912, [(533, 943938), (129, 1258584), (25, 1335528)]⟩,
  ⟨1458, 1001646, [(687, 1001646)]⟩,
  ⟨1728, 170947584, [(14, 351744), (52, 703488), (621, 1335528)]⟩,
  ⟨1728, 1025685504, [(282, 1001646), (245, 1335528), (160, 1406976)]⟩,
  ⟨1728, 1187136, [(687, 1187136)]⟩,
  ⟨1832, 4006584, [(126, 1001646), (561, 1335528)]⟩,
  ⟨1832, 1258584, [(687, 1258584)]⟩,
  ⟨1944, 101945304, [(2, 222588), (245, 1258584), (440, 1415907)]⟩,
  ⟨1944, 101945304, [(13, 445176), (26, 943938), (648, 1415907)]⟩,
  ⟨1944, 1335528, [(687, 1335528)]⟩,
  ⟨2061, 1415907, [(687, 1415907)]⟩,
  ⟨3, 2061, [(687, 2061)]⟩,
  ⟨4, 2748, [(687, 2748)]⟩,
  ⟨3, 1258584, [(1, 4), (457, 5496), (229, 1258584)]⟩,
  ⟨6, 16488, [(2, 687), (129, 2061), (556, 5496)]⟩,
  ⟨6, 4122, [(687, 4122)]⟩,
  ⟨8, 5496, [(687, 5496)]⟩,
  ⟨9, 6183, [(687, 6183)]⟩,
  ⟨3, 49464, [(2, 8), (491, 6183), (194, 49464)]⟩,
  ⟨6, 148392, [(1, 8), (239, 6183), (447, 148392)]⟩,
  ⟨6, 43968, [(1, 8), (382, 10992), (304, 43968)]⟩,
  ⟨8, 148392, [(1, 9), (275, 24732), (411, 148392)]⟩,
  ⟨8, 131904, [(1, 9), (460, 43968), (226, 65952)]⟩,
  ⟨16, 395712, [(4, 1728), (49, 5496), (634, 12366)]⟩,
  ⟨16, 10992, [(687, 10992)]⟩,
  ⟨24, 32976, [(1, 72), (10, 1374), (676, 32976)]⟩,
  ⟨48, 131904, [(1, 288), (8, 4122), (678, 43968)]⟩,
  ⟨9, 2374272, [(5, 48), (498, 74196), (184, 791424)]⟩,
  ⟨3, 1335528, [(89, 324), (40, 687), (558, 1335528)]⟩,
  ⟨3, 10684224, [(144, 576), (57, 687), (486, 1335528)]⟩,
  ⟨3, 33981768, [(204, 648), (25, 1374), (458, 1415907)]⟩,
  ⟨3, 5342112, [(127, 687), (128, 864), (432, 1335528)]⟩,
  ⟨108, 11327256, [(12, 1374), (554, 1258584), (121, 1415907)]⟩,
  ⟨2, 296784, [(323, 648), (47, 98928), (317, 296784)]⟩,
  ⟨648, 10684224, [(2, 2061), (640, 1187136), (45, 1335528)]⟩,
  ⟨648, 890352, [(2, 5496), (73, 148392), (612, 890352)]⟩,
  ⟨648, 593568, [(4, 10992), (1, 32976), (682, 593568)]⟩,
  ⟨648, 128210688, [(2, 10992), (621, 500823), (64, 527616)]⟩,
  ⟨648, 10684224, [(8, 43968), (40, 98928), (639, 667764)]⟩,
  ⟨81, 1780704, [(4, 687), (3, 972), (680, 197856)]⟩,
  ⟨81, 593568, [(1, 1296), (8, 6183), (678, 65952)]⟩,
  ⟨81, 74196, [(3, 1374), (2, 2061), (682, 74196)]⟩,
  ⟨81, 148392, [(9, 1374), (7, 5496), (671, 148392)]⟩,
  ⟨81, 890352, [(6, 1944), (5, 2061), (676, 98928)]⟩,
  ⟨8, 1335528, [(10, 81), (30, 333882), (647, 445176)]⟩,
  ⟨16, 1780704, [(5, 81), (10, 593568), (672, 890352)]⟩,
  ⟨108, 296784, [(1, 6183), (642, 74196), (44, 98928)]⟩
]

def tree : Tree := (.node 3 (.node 2061 (.leaf 61) (.node 1415907 (.node 2 (.node 1374 (.leaf 47) (.node 8 (.node 5496 (.leaf 66) (.node 1024 (.node 703488 (.leaf 38) (.node 1406976 (.node 148392 (.leaf 37) (.node 81 (.node 1 (.node 687 (.leaf 13) (.node 6 (.node 4122 (.leaf 65) (.node 1458 (.node 1001646 (.leaf 51) (.node 37098 (.node 333882 (.node 1335528 (.leaf 48) (.node 222588 (.node 445176 (.leaf 94) (.leaf 23)) (.leaf 20))) (.leaf 22)) (.leaf 18))) (.node 1001646 (.node 1944 (.node 1335528 (.leaf 59) (.node 222588 (.node 445176 (.node 667764 (.node 49464 (.leaf 4) (.node 1258584 (.leaf 57) (.node 943938 (.leaf 58) (.leaf 50)))) (.leaf 25)) (.leaf 23)) (.leaf 20))) (.node 1335528 (.node 1728 (.leaf 53) (.node 1187136 (.node 18549 (.leaf 8) (.node 1832 (.leaf 55) (.node 1258584 (.node 49464 (.node 667764 (.leaf 4) (.node 55647 (.node 445176 (.node 6183 (.leaf 68) (.node 9 (.node 333882 (.leaf 94) (.node 593568 (.node 12366 (.leaf 7) (.node 16 (.node 10992 (.leaf 74) (.node 890352 (.leaf 95) (.node 98928 (.node 296784 (.node 648 (.leaf 83) (.leaf 85)) (.leaf 21)) (.leaf 17)))) (.leaf 73))) (.leaf 27))) (.leaf 67))) (.leaf 28)) (.leaf 26))) (.node 593568 (.node 12366 (.leaf 7) (.node 16 (.node 10992 (.leaf 74) (.node 890352 (.leaf 95) (.node 98928 (.node 296784 (.node 648 (.leaf 83) (.leaf 85)) (.leaf 21)) (.leaf 17)))) (.leaf 73))) (.leaf 29))) (.leaf 56)))) (.leaf 54))) (.leaf 59))) (.leaf 51)))) (.leaf 64))) (.node 687 (.node 1944 (.node 1335528 (.leaf 59) (.node 24 (.node 1728 (.leaf 2) (.node 144 (.node 288 (.leaf 5) (.leaf 10)) (.leaf 9))) (.leaf 6))) (.node 1335528 (.node 324 (.leaf 78) (.node 576 (.leaf 79) (.node 864 (.leaf 81) (.leaf 12)))) (.leaf 59))) (.leaf 13))) (.leaf 92))) (.leaf 42))) (.node 703488 (.node 1 (.node 687 (.leaf 13) (.node 6 (.node 4122 (.leaf 65) (.node 1458 (.node 1001646 (.leaf 51) (.node 37098 (.node 333882 (.node 1335528 (.leaf 48) (.node 222588 (.node 445176 (.node 667764 (.leaf 49) (.leaf 25)) (.leaf 23)) (.leaf 20))) (.leaf 22)) (.leaf 18))) (.node 1001646 (.node 1944 (.node 1335528 (.leaf 59) (.node 222588 (.node 445176 (.node 667764 (.node 1258584 (.leaf 57) (.node 943938 (.leaf 58) (.leaf 50))) (.leaf 25)) (.leaf 23)) (.leaf 20))) (.node 1335528 (.node 1832 (.leaf 55) (.node 1258584 (.node 9 (.node 6183 (.leaf 67) (.node 1728 (.node 351744 (.leaf 52) (.node 1406976 (.leaf 53) (.leaf 15))) (.node 1187136 (.node 890352 (.node 81 (.node 18549 (.leaf 8) (.node 16 (.node 10992 (.leaf 74) (.node 593568 (.leaf 95) (.node 333882 (.node 49464 (.node 667764 (.leaf 4) (.node 55647 (.node 445176 (.leaf 94) (.leaf 28)) (.leaf 26))) (.leaf 29)) (.leaf 27)))) (.node 12366 (.node 593568 (.leaf 7) (.node 333882 (.node 49464 (.node 667764 (.leaf 4) (.node 55647 (.node 445176 (.leaf 94) (.leaf 28)) (.leaf 26))) (.leaf 29)) (.leaf 27))) (.leaf 73)))) (.node 74196 (.node 148392 (.node 24732 (.leaf 71) (.node 791424 (.node 48 (.leaf 77) (.node 98928 (.node 972 (.leaf 35) (.node 197856 (.node 288 (.leaf 11) (.node 43968 (.node 10992 (.leaf 70) (.node 65952 (.leaf 72) (.node 16 (.node 1296 (.node 500823 (.leaf 40) (.node 527616 (.leaf 41) (.node 1055232 (.node 55647 (.leaf 39) (.node 667764 (.node 648 (.leaf 88) (.leaf 87)) (.leaf 26))) (.leaf 24)))) (.leaf 90)) (.leaf 74)))) (.leaf 76))) (.leaf 89))) (.leaf 93))) (.leaf 30))) (.leaf 92)) (.leaf 91))) (.node 98928 (.node 296784 (.node 864 (.leaf 32) (.node 87936 (.node 648 (.leaf 83) (.node 148392 (.node 24732 (.leaf 71) (.node 791424 (.node 916 (.leaf 34) (.leaf 33)) (.leaf 30))) (.leaf 85))) (.leaf 31))) (.leaf 21)) (.leaf 17))) (.leaf 54)))) (.node 6183 (.node 49464 (.leaf 68) (.node 148392 (.leaf 69) (.node 1406976 (.node 1728 (.leaf 53) (.node 1187136 (.node 81 (.node 18549 (.leaf 8) (.node 593568 (.node 12366 (.leaf 7) (.node 16 (.node 10992 (.leaf 74) (.node 890352 (.leaf 95) (.node 98928 (.node 296784 (.node 864 (.leaf 32) (.node 87936 (.node 648 (.leaf 83) (.leaf 85)) (.leaf 31))) (.leaf 21)) (.leaf 17)))) (.leaf 73))) (.leaf 29))) (.leaf 92)) (.leaf 54))) (.leaf 37)))) (.leaf 67))) (.leaf 56))) (.leaf 59))) (.leaf 51)))) (.leaf 64))) (.node 687 (.node 1944 (.node 1335528 (.leaf 59) (.node 24 (.node 1728 (.leaf 2) (.node 144 (.node 288 (.leaf 5) (.leaf 10)) (.leaf 9))) (.leaf 6))) (.node 1335528 (.node 324 (.leaf 78) (.node 576 (.leaf 79) (.node 864 (.leaf 81) (.leaf 12)))) (.leaf 59))) (.leaf 13))) (.leaf 38)))) (.node 5496 (.node 2748 (.leaf 0) (.node 4 (.node 1258584 (.leaf 63) (.node 1832 (.node 1458 (.node 1001646 (.leaf 51) (.node 1 (.node 687 (.leaf 13) (.node 37098 (.node 333882 (.node 1335528 (.leaf 48) (.node 222588 (.node 445176 (.node 667764 (.leaf 49) (.leaf 25)) (.leaf 23)) (.leaf 20))) (.leaf 22)) (.leaf 18))) (.node 687 (.node 1944 (.node 1335528 (.leaf 59) (.node 24 (.node 1728 (.leaf 2) (.node 144 (.node 288 (.leaf 5) (.leaf 10)) (.leaf 9))) (.leaf 6))) (.node 1335528 (.node 324 (.leaf 78) (.node 576 (.leaf 79) (.node 864 (.leaf 81) (.leaf 12)))) (.leaf 59))) (.leaf 13)))) (.node 1001646 (.node 1335528 (.leaf 55) (.node 943938 (.node 1944 (.node 445176 (.leaf 58) (.node 687 (.node 1 (.leaf 13) (.node 24 (.node 1728 (.leaf 2) (.node 144 (.node 288 (.leaf 5) (.leaf 10)) (.leaf 9))) (.leaf 6))) (.leaf 23))) (.leaf 59)) (.leaf 50))) (.leaf 51))) (.leaf 56))) (.leaf 62))) (.leaf 66)))) (.node 1374 (.node 648 (.leaf 80) (.node 1728 (.node 1187136 (.leaf 54) (.node 1335528 (.node 1944 (.leaf 59) (.node 1 (.node 687 (.leaf 13) (.node 1458 (.node 1001646 (.leaf 51) (.node 37098 (.node 333882 (.leaf 48) (.leaf 22)) (.leaf 18))) (.node 1001646 (.node 1406976 (.leaf 53) (.node 1832 (.leaf 55) (.node 351744 (.node 703488 (.leaf 52) (.leaf 16)) (.leaf 15)))) (.leaf 51)))) (.node 687 (.node 324 (.leaf 78) (.node 576 (.leaf 79) (.node 864 (.leaf 81) (.leaf 12)))) (.leaf 13)))) (.leaf 84))) (.node 16 (.node 1187136 (.node 10992 (.leaf 74) (.node 24 (.node 1 (.node 687 (.leaf 13) (.node 1458 (.node 1001646 (.leaf 51) (.node 37098 (.node 333882 (.node 1335528 (.leaf 48) (.node 72 (.node 222588 (.node 445176 (.node 667764 (.leaf 49) (.leaf 25)) (.leaf 23)) (.leaf 20)) (.leaf 3))) (.leaf 22)) (.leaf 18))) (.node 1001646 (.node 1944 (.node 1335528 (.leaf 59) (.node 72 (.node 222588 (.node 445176 (.node 667764 (.node 1258584 (.leaf 57) (.node 943938 (.leaf 58) (.leaf 50))) (.leaf 25)) (.leaf 23)) (.leaf 20)) (.leaf 3))) (.node 1335528 (.node 1832 (.leaf 55) (.node 1258584 (.node 108 (.leaf 82) (.node 98928 (.node 500823 (.leaf 44) (.node 527616 (.node 1296 (.leaf 41) (.node 1055232 (.leaf 45) (.node 197856 (.leaf 46) (.leaf 19)))) (.leaf 87))) (.node 890352 (.node 296784 (.node 81 (.node 18549 (.leaf 8) (.node 593568 (.leaf 95) (.node 49464 (.node 32976 (.node 72 (.leaf 75) (.node 8 (.node 5496 (.leaf 66) (.node 333882 (.node 74196 (.leaf 43) (.node 6 (.node 4122 (.leaf 65) (.node 6183 (.leaf 68) (.leaf 96))) (.leaf 64))) (.leaf 27))) (.node 5496 (.node 4 (.leaf 63) (.node 2748 (.node 148392 (.leaf 92) (.node 1024 (.node 703488 (.leaf 38) (.node 1406976 (.node 1055232 (.leaf 36) (.node 197856 (.node 527616 (.leaf 46) (.leaf 24)) (.leaf 19))) (.leaf 16))) (.node 1406976 (.node 703488 (.leaf 42) (.leaf 38)) (.leaf 37)))) (.leaf 62))) (.leaf 66)))) (.leaf 86)) (.leaf 29)))) (.leaf 93)) (.leaf 83)) (.leaf 17)))) (.leaf 56))) (.leaf 59))) (.leaf 51)))) (.node 144 (.node 288 (.node 687 (.node 593568 (.leaf 14) (.node 32976 (.node 72 (.leaf 75) (.node 1335528 (.node 1944 (.leaf 59) (.node 324 (.leaf 78) (.node 576 (.leaf 79) (.node 864 (.leaf 81) (.leaf 12))))) (.leaf 3))) (.leaf 86))) (.leaf 13)) (.leaf 10)) (.leaf 9))) (.node 1944 (.node 1335528 (.leaf 59) (.node 72 (.node 1 (.node 687 (.leaf 13) (.node 222588 (.node 445176 (.node 667764 (.node 1458 (.leaf 49) (.node 1001646 (.node 1258584 (.leaf 57) (.node 943938 (.leaf 58) (.leaf 50))) (.leaf 51))) (.leaf 25)) (.leaf 23)) (.leaf 20))) (.leaf 6)) (.leaf 3))) (.leaf 2)))) (.leaf 54)) (.leaf 1)))) (.leaf 47))) (.leaf 60))) (.node 2061 (.node 1415907 (.leaf 60) (.node 2 (.node 1374 (.leaf 47) (.node 648 (.node 1728 (.node 16 (.leaf 1) (.node 1187136 (.leaf 54) (.node 10992 (.node 24 (.node 1944 (.leaf 2) (.node 1335528 (.node 72 (.leaf 3) (.node 1 (.leaf 6) (.node 687 (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.node 1458 (.node 1001646 (.leaf 51) (.node 1258584 (.node 943938 (.leaf 50) (.leaf 58)) (.leaf 57))) (.leaf 49))))) (.leaf 13)))) (.leaf 59))) (.node 1 (.node 144 (.leaf 9) (.node 288 (.leaf 10) (.node 687 (.leaf 13) (.node 593568 (.node 32976 (.leaf 86) (.node 72 (.node 1335528 (.leaf 3) (.node 1944 (.node 324 (.node 576 (.node 864 (.leaf 12) (.leaf 81)) (.leaf 79)) (.leaf 78)) (.leaf 59))) (.leaf 75))) (.leaf 14))))) (.node 687 (.node 1458 (.node 1001646 (.leaf 51) (.node 1944 (.node 1335528 (.leaf 59) (.node 1832 (.node 1258584 (.leaf 56) (.node 108 (.node 98928 (.node 890352 (.leaf 17) (.node 296784 (.leaf 83) (.node 81 (.leaf 93) (.node 18549 (.node 593568 (.node 49464 (.leaf 29) (.node 32976 (.leaf 86) (.node 72 (.node 8 (.node 5496 (.leaf 66) (.node 4 (.node 2748 (.leaf 62) (.node 148392 (.node 1024 (.node 1406976 (.leaf 37) (.node 703488 (.leaf 38) (.leaf 42))) (.node 703488 (.node 1406976 (.leaf 16) (.node 1055232 (.node 197856 (.leaf 19) (.node 527616 (.leaf 24) (.leaf 46))) (.leaf 36))) (.leaf 38))) (.leaf 92))) (.leaf 63))) (.node 5496 (.node 333882 (.leaf 27) (.node 74196 (.node 6 (.leaf 64) (.node 4122 (.node 6183 (.leaf 96) (.leaf 68)) (.leaf 65))) (.leaf 43))) (.leaf 66))) (.leaf 75)))) (.leaf 95)) (.leaf 8))))) (.node 500823 (.node 527616 (.leaf 87) (.node 1296 (.node 1055232 (.node 197856 (.leaf 19) (.leaf 46)) (.leaf 45)) (.leaf 41))) (.leaf 44))) (.leaf 82))) (.leaf 55))) (.node 1335528 (.node 72 (.leaf 3) (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.node 1258584 (.node 943938 (.leaf 50) (.leaf 58)) (.leaf 57)))))) (.leaf 59)))) (.node 1001646 (.node 37098 (.leaf 18) (.node 333882 (.leaf 22) (.node 1335528 (.node 72 (.leaf 3) (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.leaf 49))))) (.leaf 48)))) (.leaf 51))) (.leaf 13)))) (.leaf 74)))) (.node 1187136 (.node 1335528 (.leaf 84) (.node 1944 (.node 1 (.node 687 (.leaf 13) (.node 324 (.node 576 (.node 864 (.leaf 12) (.leaf 81)) (.leaf 79)) (.leaf 78))) (.node 687 (.node 1458 (.node 1001646 (.leaf 51) (.node 1406976 (.node 1832 (.node 351744 (.leaf 15) (.node 703488 (.leaf 16) (.leaf 52))) (.leaf 55)) (.leaf 53))) (.node 1001646 (.node 37098 (.leaf 18) (.node 333882 (.leaf 22) (.leaf 48))) (.leaf 51))) (.leaf 13))) (.leaf 59))) (.leaf 54))) (.leaf 80))) (.node 1374 (.node 8 (.node 5496 (.leaf 66) (.node 2748 (.node 4 (.leaf 62) (.node 1258584 (.node 1832 (.leaf 56) (.node 1458 (.node 1001646 (.leaf 51) (.node 1335528 (.node 943938 (.leaf 50) (.node 1944 (.leaf 59) (.node 445176 (.node 687 (.leaf 23) (.node 1 (.node 24 (.leaf 6) (.node 1728 (.node 144 (.leaf 9) (.node 288 (.leaf 10) (.leaf 5))) (.leaf 2))) (.leaf 13))) (.leaf 58)))) (.leaf 55))) (.node 1001646 (.node 1 (.node 687 (.leaf 13) (.node 1944 (.node 1335528 (.leaf 59) (.node 324 (.node 576 (.node 864 (.leaf 12) (.leaf 81)) (.leaf 79)) (.leaf 78))) (.node 1335528 (.node 24 (.leaf 6) (.node 1728 (.node 144 (.leaf 9) (.node 288 (.leaf 10) (.leaf 5))) (.leaf 2))) (.leaf 59)))) (.node 687 (.node 37098 (.leaf 18) (.node 333882 (.leaf 22) (.node 1335528 (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.leaf 49)))) (.leaf 48)))) (.leaf 13))) (.leaf 51)))) (.leaf 63))) (.leaf 0))) (.node 5496 (.node 1024 (.node 703488 (.leaf 38) (.node 1 (.node 687 (.leaf 13) (.node 1944 (.node 1335528 (.leaf 59) (.node 324 (.node 576 (.node 864 (.leaf 12) (.leaf 81)) (.leaf 79)) (.leaf 78))) (.node 1335528 (.node 24 (.leaf 6) (.node 1728 (.node 144 (.leaf 9) (.node 288 (.leaf 10) (.leaf 5))) (.leaf 2))) (.leaf 59)))) (.node 687 (.node 6 (.leaf 64) (.node 4122 (.node 1458 (.node 1001646 (.leaf 51) (.node 1944 (.node 1335528 (.leaf 59) (.node 1832 (.node 1258584 (.leaf 56) (.node 9 (.node 6183 (.leaf 67) (.node 49464 (.node 148392 (.node 1406976 (.leaf 37) (.node 1728 (.node 1187136 (.leaf 54) (.node 81 (.leaf 92) (.node 18549 (.node 593568 (.leaf 29) (.node 12366 (.node 16 (.leaf 73) (.node 10992 (.node 890352 (.node 98928 (.leaf 17) (.node 296784 (.leaf 21) (.node 864 (.node 87936 (.leaf 31) (.node 648 (.leaf 85) (.leaf 83))) (.leaf 32)))) (.leaf 95)) (.leaf 74))) (.leaf 7))) (.leaf 8)))) (.leaf 53))) (.leaf 69)) (.leaf 68))) (.node 6183 (.node 1728 (.node 1187136 (.leaf 54) (.node 890352 (.node 98928 (.leaf 17) (.node 296784 (.leaf 21) (.node 864 (.node 87936 (.leaf 31) (.node 648 (.node 148392 (.leaf 85) (.node 24732 (.node 791424 (.leaf 30) (.node 916 (.leaf 33) (.leaf 34))) (.leaf 71))) (.leaf 83))) (.leaf 32)))) (.node 81 (.node 74196 (.leaf 91) (.node 148392 (.leaf 92) (.node 24732 (.node 791424 (.leaf 30) (.node 48 (.node 98928 (.leaf 93) (.node 972 (.node 197856 (.leaf 89) (.node 288 (.node 43968 (.leaf 76) (.node 10992 (.node 65952 (.node 16 (.leaf 74) (.node 1296 (.leaf 90) (.node 500823 (.node 527616 (.node 1055232 (.leaf 24) (.node 55647 (.node 667764 (.leaf 26) (.node 648 (.leaf 87) (.leaf 88))) (.leaf 39))) (.leaf 41)) (.leaf 40)))) (.leaf 72)) (.leaf 70))) (.leaf 11))) (.leaf 35))) (.leaf 77))) (.leaf 71)))) (.node 18549 (.node 16 (.node 12366 (.leaf 73) (.node 593568 (.node 333882 (.leaf 27) (.node 49464 (.leaf 29) (.node 667764 (.node 55647 (.leaf 26) (.node 445176 (.leaf 28) (.leaf 94))) (.leaf 4)))) (.leaf 7))) (.node 10992 (.node 593568 (.node 333882 (.leaf 27) (.node 49464 (.leaf 29) (.node 667764 (.node 55647 (.leaf 26) (.node 445176 (.leaf 28) (.leaf 94))) (.leaf 4)))) (.leaf 95)) (.leaf 74))) (.leaf 8))))) (.node 351744 (.node 1406976 (.leaf 15) (.leaf 53)) (.leaf 52))) (.leaf 67)))) (.leaf 55))) (.node 1335528 (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.node 1258584 (.node 943938 (.leaf 50) (.leaf 58)) (.leaf 57))))) (.leaf 59)))) (.node 1001646 (.node 37098 (.leaf 18) (.node 333882 (.leaf 22) (.node 1335528 (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.leaf 49)))) (.leaf 48)))) (.leaf 51))) (.leaf 65))) (.leaf 13)))) (.node 703488 (.node 1406976 (.leaf 42) (.node 148392 (.node 81 (.leaf 92) (.node 1 (.node 687 (.leaf 13) (.node 1944 (.node 1335528 (.leaf 59) (.node 324 (.node 576 (.node 864 (.leaf 12) (.leaf 81)) (.leaf 79)) (.leaf 78))) (.node 1335528 (.node 24 (.leaf 6) (.node 1728 (.node 144 (.leaf 9) (.node 288 (.leaf 10) (.leaf 5))) (.leaf 2))) (.leaf 59)))) (.node 687 (.node 6 (.leaf 64) (.node 4122 (.node 1458 (.node 1001646 (.leaf 51) (.node 1944 (.node 1335528 (.leaf 59) (.node 1728 (.node 1187136 (.leaf 54) (.node 18549 (.node 1832 (.node 1258584 (.leaf 56) (.node 49464 (.node 593568 (.leaf 29) (.node 12366 (.node 16 (.leaf 73) (.node 10992 (.node 890352 (.node 98928 (.leaf 17) (.node 296784 (.leaf 21) (.node 648 (.leaf 85) (.leaf 83)))) (.leaf 95)) (.leaf 74))) (.leaf 7))) (.node 667764 (.node 55647 (.leaf 26) (.node 445176 (.leaf 28) (.node 6183 (.node 9 (.leaf 67) (.node 333882 (.node 593568 (.leaf 27) (.node 12366 (.node 16 (.leaf 73) (.node 10992 (.node 890352 (.node 98928 (.leaf 17) (.node 296784 (.leaf 21) (.node 648 (.leaf 85) (.leaf 83)))) (.leaf 95)) (.leaf 74))) (.leaf 7))) (.leaf 94))) (.leaf 68)))) (.leaf 4)))) (.leaf 55)) (.leaf 8))) (.leaf 53))) (.node 1335528 (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.node 667764 (.leaf 25) (.node 49464 (.node 1258584 (.node 943938 (.leaf 50) (.leaf 58)) (.leaf 57)) (.leaf 4))))) (.leaf 59)))) (.node 1001646 (.node 37098 (.leaf 18) (.node 333882 (.leaf 22) (.node 1335528 (.node 222588 (.leaf 20) (.node 445176 (.leaf 23) (.leaf 94))) (.leaf 48)))) (.leaf 51))) (.leaf 65))) (.leaf 13)))) (.leaf 37))) (.leaf 38))) (.leaf 66))) (.leaf 47)))) (.leaf 61)))

theorem upper : Forces 687 1415907 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(687) = 1415907 -/
theorem f2 (N : ℕ) : Forces 687 N ↔ 1415907 ≤ N := by
  have := iff_of_upper 687 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K687
