import RecipRado.Lower

/-! Certificate for k = 507: every 2-colouring of [1, 771147] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000

namespace RecipRado.K507

def cls : List Iden := [
  ⟨2, 4056, [(1, 3), (170, 2028), (336, 4056)]⟩,
  ⟨2, 8424, [(2, 24), (24, 324), (481, 1404)]⟩,
  ⟨2, 657072, [(10, 24), (29, 351), (468, 657072)]⟩,
  ⟨2, 9216, [(1, 32), (272, 1024), (234, 1152)]⟩,
  ⟨1, 1296, [(1, 3), (358, 648), (148, 1296)]⟩,
  ⟨1, 1404, [(1, 3), (430, 702), (76, 1404)]⟩,
  ⟨1, 519168, [(2, 3), (336, 1024), (169, 32448)]⟩,
  ⟨1, 54756, [(2, 3), (466, 1404), (39, 27378)]⟩,
  ⟨1, 18252, [(3, 4), (283, 1404), (221, 4563)]⟩,
  ⟨1, 864, [(1, 6), (2, 8), (504, 864)]⟩,
  ⟨1, 18252, [(4, 6), (48, 1404), (455, 1521)]⟩,
  ⟨1, 18252, [(6, 9), (72, 1404), (429, 1521)]⟩,
  ⟨1, 27648, [(8, 18), (51, 432), (448, 1024)]⟩,
  ⟨1, 9216, [(9, 18), (14, 512), (484, 1024)]⟩,
  ⟨1, 576, [(3, 24), (504, 576)]⟩,
  ⟨1, 36504, [(16, 24), (192, 1404), (299, 1521)]⟩,
  ⟨1, 1423656, [(20, 24), (253, 1521), (234, 711828)]⟩,
  ⟨1, 18252, [(17, 26), (438, 1404), (52, 1521)]⟩,
  ⟨1, 519168, [(31, 32), (124, 4056), (352, 519168)]⟩,
  ⟨1, 18252, [(75, 108), (393, 1404), (39, 1521)]⟩,
  ⟨1, 292032, [(144, 192), (207, 1404), (156, 1521)]⟩,
  ⟨1, 54756, [(270, 324), (198, 1404), (39, 1521)]⟩,
  ⟨1, 711828, [(285, 324), (183, 1521), (39, 711828)]⟩,
  ⟨1, 1404, [(299, 351), (208, 1404)]⟩,
  ⟨1, 146016, [(408, 416), (54, 4563), (45, 6084)]⟩,
  ⟨1, 18252, [(449, 468), (45, 1404), (13, 1521)]⟩,
  ⟨1, 164268, [(477, 486), (28, 1521), (2, 18252)]⟩,
  ⟨1, 507, [(507, 507)]⟩,
  ⟨468, 18507528, [(1, 702), (26, 685464), (480, 711828)]⟩,
  ⟨468, 1314144, [(1, 1014), (500, 438048), (6, 657072)]⟩,
  ⟨512, 519168, [(4, 8112), (17, 32448), (486, 519168)]⟩,
  ⟨512, 519168, [(3, 32448), (66, 64896), (438, 519168)]⟩,
  ⟨576, 2628288, [(1, 9126), (227, 292032), (279, 328536)]⟩,
  ⟨648, 1314144, [(1, 36504), (140, 146016), (366, 657072)]⟩,
  ⟨676, 2741856, [(12, 16224), (1, 52728), (494, 685464)]⟩,
  ⟨702, 6169176, [(2, 3042), (11, 237276), (494, 685464)]⟩,
  ⟨702, 438048, [(1, 4056), (2, 73008), (504, 438048)]⟩,
  ⟨702, 4672512, [(2, 4563), (1, 64896), (504, 519168)]⟩,
  ⟨702, 18507528, [(20, 27378), (182, 685464), (305, 711828)]⟩,
  ⟨2, 1014, [(507, 1014)]⟩,
  ⟨1024, 519168, [(507, 519168)]⟩,
  ⟨1053, 18507528, [(9, 36504), (65, 685464), (433, 711828)]⟩,
  ⟨1152, 5256576, [(3, 64896), (12, 164268), (492, 657072)]⟩,
  ⟨1152, 546683904, [(280, 519168), (84, 657072), (143, 711828)]⟩,
  ⟨1152, 2368963584, [(280, 519168), (182, 685464), (45, 711828)]⟩,
  ⟨1152, 584064, [(507, 584064)]⟩,
  ⟨1296, 182227968, [(1, 36504), (64, 519168), (442, 711828)]⟩,
  ⟨1296, 153754848, [(14, 146016), (169, 711828), (324, 739206)]⟩,
  ⟨1296, 657072, [(507, 657072)]⟩,
  ⟨1352, 197413632, [(2, 129792), (167, 584064), (338, 771147)]⟩,
  ⟨1404, 1478412, [(39, 492804), (468, 739206)]⟩,
  ⟨1404, 6169176, [(338, 685464), (169, 771147)]⟩,
  ⟨1404, 711828, [(507, 711828)]⟩,
  ⟨1521, 771147, [(507, 771147)]⟩,
  ⟨3, 1521, [(507, 1521)]⟩,
  ⟨4, 2028, [(507, 2028)]⟩,
  ⟨3, 32448, [(1, 4), (314, 4056), (192, 32448)]⟩,
  ⟨6, 12168, [(12, 468), (11, 507), (484, 4056)]⟩,
  ⟨6, 12168, [(2, 507), (93, 1521), (412, 4056)]⟩,
  ⟨6, 3042, [(507, 3042)]⟩,
  ⟨8, 4056, [(507, 4056)]⟩,
  ⟨9, 4563, [(507, 4563)]⟩,
  ⟨6, 4672512, [(1, 8), (378, 9126), (128, 519168)]⟩,
  ⟨6, 1423656, [(2, 13), (466, 36504), (39, 711828)]⟩,
  ⟨18, 54756, [(6, 324), (5, 507), (496, 18252)]⟩,
  ⟨18, 292032, [(54, 1404), (5, 1521), (448, 32448)]⟩,
  ⟨24, 73008, [(1, 108), (12, 468), (494, 73008)]⟩,
  ⟨24, 16224, [(2, 416), (3, 507), (502, 16224)]⟩,
  ⟨24, 36504, [(9, 507), (15, 1404), (483, 36504)]⟩,
  ⟨9, 18252, [(3, 351), (10, 468), (494, 6084)]⟩,
  ⟨13, 9126, [(39, 1521), (468, 9126)]⟩,
  ⟨3, 4626882, [(332, 1014), (6, 1053), (169, 771147)]⟩,
  ⟨4, 3084588, [(161, 676), (8, 702), (338, 771147)]⟩,
  ⟨26, 194688, [(1, 192), (12, 468), (494, 64896)]⟩,
  ⟨26, 164268, [(11, 351), (2, 486), (494, 164268)]⟩,
  ⟨26, 210912, [(8, 416), (5, 507), (494, 52728)]⟩,
  ⟨26, 97344, [(9, 468), (2, 507), (496, 32448)]⟩,
  ⟨26, 36504, [(7, 507), (16, 1404), (484, 36504)]⟩,
  ⟨24, 3942432, [(1, 26), (452, 146016), (54, 492804)]⟩,
  ⟨27, 146016, [(12, 864), (14, 1404), (481, 36504)]⟩,
  ⟨27, 4672512, [(16, 1024), (262, 18252), (229, 32448)]⟩,
  ⟨26, 711828, [(1, 27), (254, 237276), (252, 711828)]⟩,
  ⟨26, 584064, [(1, 27), (326, 292032), (180, 584064)]⟩,
  ⟨26, 657072, [(1, 27), (430, 328536), (76, 657072)]⟩,
  ⟨32, 292032, [(3, 432), (14, 1521), (490, 32448)]⟩,
  ⟨32, 519168, [(8, 507), (12, 1024), (487, 129792)]⟩,
  ⟨32, 32448, [(3, 1014), (18, 1352), (486, 32448)]⟩,
  ⟨32, 519168, [(8, 1024), (146, 8112), (353, 64896)]⟩
]

def tree : Tree := (.node 3 (.node 1521 (.leaf 54) (.node 771147 (.node 2 (.node 1014 (.leaf 39) (.node 8 (.node 4056 (.leaf 60) (.node 6 (.node 3042 (.leaf 59) (.node 1024 (.node 519168 (.leaf 40) (.node 32 (.node 1152 (.leaf 3) (.node 584064 (.node 1404 (.node 685464 (.leaf 51) (.node 711828 (.leaf 52) (.leaf 44))) (.node 711828 (.node 1 (.node 32448 (.leaf 6) (.node 864 (.leaf 9) (.node 507 (.leaf 27) (.node 18 (.node 432 (.leaf 12) (.node 512 (.leaf 13) (.node 8112 (.node 64896 (.leaf 87) (.leaf 31)) (.leaf 30)))) (.leaf 65))))) (.node 9 (.node 24 (.node 26 (.node 108 (.node 192 (.node 324 (.node 351 (.node 657072 (.leaf 2) (.node 468 (.node 507 (.node 1296 (.node 4563 (.leaf 61) (.node 4 (.node 2028 (.leaf 55) (.node 73008 (.leaf 66) (.node 6084 (.leaf 69) (.node 416 (.node 16224 (.leaf 67) (.node 64896 (.leaf 73) (.node 702 (.node 685464 (.leaf 28) (.node 164268 (.node 676 (.leaf 72) (.node 52728 (.leaf 75) (.leaf 34))) (.leaf 42))) (.leaf 37)))) (.leaf 24))))) (.leaf 8))) (.leaf 48)) (.leaf 27)) (.leaf 25))) (.leaf 23)) (.leaf 21)) (.leaf 20)) (.leaf 19)) (.leaf 17)) (.leaf 15)) (.leaf 11))) (.leaf 52))) (.leaf 45))) (.node 1 (.node 32448 (.leaf 6) (.node 864 (.leaf 9) (.node 507 (.leaf 27) (.node 432 (.node 18 (.leaf 12) (.node 1404 (.node 702 (.leaf 5) (.node 27378 (.leaf 7) (.node 351 (.leaf 23) (.node 685464 (.leaf 51) (.node 237276 (.node 711828 (.leaf 52) (.leaf 38)) (.leaf 35)))))) (.leaf 65))) (.leaf 84))))) (.leaf 18)))) (.node 519168 (.node 9126 (.leaf 62) (.node 13 (.node 1404 (.node 685464 (.leaf 51) (.node 711828 (.leaf 52) (.node 1 (.node 702 (.leaf 5) (.node 27378 (.leaf 7) (.leaf 38))) (.node 24 (.node 324 (.leaf 1) (.leaf 22)) (.leaf 16))))) (.node 711828 (.node 36504 (.leaf 63) (.node 1 (.node 864 (.leaf 9) (.node 507 (.leaf 27) (.node 24 (.node 576 (.leaf 14) (.node 26 (.node 27 (.node 237276 (.leaf 81) (.node 1152 (.node 657072 (.leaf 43) (.node 685464 (.leaf 44) (.node 702 (.node 584064 (.leaf 45) (.node 1296 (.node 648 (.leaf 4) (.node 146016 (.node 739206 (.leaf 47) (.node 492804 (.leaf 78) (.leaf 50))) (.leaf 33))) (.leaf 48))) (.leaf 35)))) (.node 584064 (.node 292032 (.leaf 82) (.node 328536 (.node 657072 (.leaf 83) (.node 1296 (.node 648 (.leaf 4) (.node 146016 (.node 739206 (.leaf 47) (.node 492804 (.leaf 78) (.leaf 50))) (.leaf 33))) (.leaf 48))) (.leaf 32))) (.leaf 45)))) (.leaf 79)) (.leaf 77))) (.leaf 68)))) (.node 9 (.node 24 (.node 26 (.node 108 (.node 192 (.node 324 (.node 351 (.node 657072 (.leaf 2) (.node 468 (.node 507 (.node 1296 (.node 4563 (.leaf 61) (.node 4 (.node 2028 (.leaf 55) (.node 73008 (.leaf 66) (.node 6084 (.leaf 69) (.node 416 (.node 16224 (.leaf 67) (.node 64896 (.leaf 73) (.node 52728 (.leaf 75) (.node 32448 (.leaf 76) (.node 18 (.node 18252 (.leaf 64) (.node 486 (.node 164268 (.leaf 74) (.node 1152 (.node 685464 (.leaf 44) (.node 676 (.node 584064 (.leaf 45) (.node 702 (.leaf 72) (.node 237276 (.node 438048 (.node 27 (.leaf 81) (.leaf 80)) (.leaf 36)) (.leaf 35)))) (.leaf 34))) (.leaf 42))) (.leaf 26))) (.leaf 65)))))) (.leaf 24))))) (.leaf 8))) (.leaf 48)) (.leaf 27)) (.leaf 25))) (.leaf 23)) (.leaf 21)) (.leaf 20)) (.leaf 19)) (.leaf 17)) (.leaf 15)) (.leaf 11)))) (.leaf 52))) (.leaf 70))) (.leaf 40)))) (.node 507 (.node 1 (.leaf 27) (.node 1404 (.node 685464 (.leaf 51) (.node 711828 (.leaf 52) (.node 24 (.node 324 (.leaf 1) (.leaf 22)) (.leaf 16)))) (.leaf 10))) (.leaf 58)))) (.node 4056 (.node 2028 (.leaf 0) (.node 4 (.node 32448 (.leaf 56) (.node 1404 (.node 685464 (.leaf 51) (.node 711828 (.leaf 52) (.node 1 (.node 702 (.leaf 5) (.node 27378 (.leaf 7) (.leaf 38))) (.node 24 (.node 324 (.leaf 1) (.leaf 22)) (.leaf 16))))) (.node 711828 (.node 18 (.node 1 (.node 507 (.leaf 27) (.node 32 (.node 519168 (.leaf 18) (.node 1024 (.node 1152 (.leaf 3) (.node 432 (.leaf 12) (.node 512 (.leaf 13) (.node 8112 (.node 64896 (.leaf 87) (.leaf 31)) (.leaf 30))))) (.leaf 40))) (.node 432 (.node 1024 (.leaf 12) (.node 519168 (.node 129792 (.node 1352 (.node 584064 (.leaf 49) (.node 1152 (.node 657072 (.leaf 43) (.node 685464 (.leaf 44) (.node 1296 (.node 648 (.leaf 4) (.node 36504 (.leaf 46) (.node 146016 (.node 739206 (.leaf 47) (.node 492804 (.node 24 (.node 576 (.leaf 14) (.node 26 (.leaf 78) (.leaf 77))) (.leaf 68)) (.leaf 50))) (.leaf 33)))) (.leaf 48)))) (.leaf 45))) (.leaf 86)) (.leaf 85)) (.leaf 40))) (.leaf 84)))) (.node 6 (.node 9 (.node 24 (.node 26 (.node 108 (.node 192 (.node 324 (.node 351 (.node 657072 (.leaf 2) (.node 468 (.node 507 (.leaf 57) (.leaf 27)) (.leaf 25))) (.leaf 23)) (.leaf 21)) (.leaf 20)) (.leaf 19)) (.leaf 17)) (.leaf 15)) (.leaf 11)) (.leaf 10))) (.leaf 65)) (.leaf 52)))) (.leaf 55))) (.leaf 60)))) (.node 1014 (.node 1053 (.leaf 71) (.node 1404 (.node 685464 (.leaf 51) (.node 711828 (.leaf 52) (.node 36504 (.node 1 (.node 702 (.leaf 5) (.node 27378 (.leaf 7) (.leaf 38))) (.node 24 (.node 324 (.node 507 (.leaf 68) (.leaf 27)) (.leaf 22)) (.leaf 16))) (.leaf 41)))) (.node 711828 (.node 1 (.node 507 (.leaf 27) (.node 1024 (.node 32448 (.leaf 6) (.node 519168 (.leaf 40) (.node 18 (.node 432 (.leaf 12) (.node 512 (.leaf 13) (.node 8112 (.node 64896 (.node 32 (.leaf 87) (.leaf 84)) (.leaf 31)) (.leaf 30)))) (.leaf 65)))) (.node 519168 (.node 1152 (.node 657072 (.leaf 43) (.node 685464 (.leaf 44) (.node 584064 (.leaf 45) (.node 1296 (.node 648 (.leaf 4) (.node 36504 (.leaf 46) (.node 146016 (.node 739206 (.leaf 47) (.node 492804 (.node 24 (.node 576 (.leaf 14) (.node 26 (.leaf 78) (.leaf 77))) (.leaf 68)) (.leaf 50))) (.leaf 33)))) (.leaf 48))))) (.node 32 (.node 4056 (.leaf 18) (.node 584064 (.node 6 (.node 3042 (.leaf 59) (.node 8 (.node 864 (.leaf 9) (.node 9126 (.leaf 62) (.node 13 (.node 36504 (.leaf 63) (.node 24 (.node 576 (.leaf 14) (.node 26 (.node 27 (.node 237276 (.leaf 81) (.node 292032 (.leaf 82) (.node 328536 (.node 657072 (.leaf 83) (.node 1296 (.node 648 (.leaf 4) (.node 146016 (.node 739206 (.leaf 47) (.node 492804 (.leaf 78) (.leaf 50))) (.leaf 33))) (.leaf 48))) (.leaf 32)))) (.leaf 79)) (.leaf 77))) (.leaf 68))) (.leaf 70)))) (.leaf 60))) (.leaf 58)) (.leaf 45))) (.leaf 3))) (.leaf 40)))) (.node 6 (.node 9 (.node 24 (.node 26 (.node 108 (.node 192 (.node 324 (.node 351 (.node 468 (.node 507 (.node 4056 (.leaf 57) (.node 3042 (.leaf 59) (.node 8 (.node 4563 (.leaf 61) (.node 4 (.node 2028 (.leaf 55) (.node 73008 (.leaf 66) (.node 6084 (.leaf 69) (.node 416 (.node 16224 (.leaf 67) (.node 64896 (.leaf 73) (.node 52728 (.leaf 75) (.node 32448 (.leaf 76) (.node 18 (.node 18252 (.leaf 64) (.node 486 (.node 164268 (.leaf 74) (.node 676 (.node 702 (.leaf 72) (.node 438048 (.node 657072 (.leaf 29) (.node 519168 (.node 1024 (.leaf 40) (.node 1152 (.node 685464 (.leaf 44) (.node 237276 (.node 584064 (.leaf 45) (.node 1296 (.node 36504 (.leaf 46) (.node 9126 (.leaf 62) (.node 13 (.node 27 (.leaf 81) (.leaf 80)) (.leaf 70)))) (.leaf 48))) (.leaf 35))) (.leaf 42))) (.leaf 37))) (.leaf 36))) (.node 685464 (.node 702 (.leaf 28) (.node 438048 (.node 657072 (.leaf 29) (.node 519168 (.node 1024 (.leaf 40) (.node 1152 (.leaf 44) (.leaf 42))) (.leaf 37))) (.leaf 36))) (.leaf 34)))) (.leaf 26))) (.leaf 65)))))) (.leaf 24))))) (.leaf 8))) (.leaf 60)))) (.leaf 27)) (.leaf 25)) (.leaf 23)) (.leaf 21)) (.leaf 20)) (.leaf 19)) (.leaf 17)) (.leaf 15)) (.leaf 11)) (.leaf 10))) (.leaf 52)))) (.leaf 39))) (.leaf 53))) (.node 1521 (.node 771147 (.leaf 53) (.node 2 (.node 1014 (.leaf 39) (.node 1053 (.node 1404 (.node 711828 (.leaf 52) (.node 1 (.node 6 (.leaf 10) (.node 9 (.leaf 11) (.node 24 (.leaf 15) (.node 26 (.leaf 17) (.node 108 (.leaf 19) (.node 192 (.leaf 20) (.node 324 (.leaf 21) (.node 351 (.leaf 23) (.node 468 (.leaf 25) (.node 507 (.leaf 27) (.node 4056 (.node 3042 (.node 8 (.leaf 60) (.node 4563 (.node 4 (.leaf 8) (.node 2028 (.node 73008 (.node 6084 (.node 416 (.leaf 24) (.node 16224 (.node 64896 (.node 52728 (.node 32448 (.node 18 (.leaf 65) (.node 18252 (.node 486 (.leaf 26) (.node 164268 (.node 676 (.node 685464 (.leaf 34) (.node 702 (.node 438048 (.leaf 36) (.node 657072 (.node 519168 (.leaf 37) (.node 1024 (.node 1152 (.leaf 42) (.leaf 44)) (.leaf 40))) (.leaf 29))) (.leaf 28))) (.node 702 (.node 438048 (.leaf 36) (.node 657072 (.node 519168 (.leaf 37) (.node 1024 (.node 1152 (.leaf 42) (.node 685464 (.node 237276 (.leaf 35) (.node 584064 (.node 1296 (.leaf 48) (.node 36504 (.node 9126 (.node 13 (.leaf 70) (.node 27 (.leaf 80) (.leaf 81))) (.leaf 62)) (.leaf 46))) (.leaf 45))) (.leaf 44))) (.leaf 40))) (.leaf 29))) (.leaf 72))) (.leaf 74))) (.leaf 64))) (.leaf 76)) (.leaf 75)) (.leaf 73)) (.leaf 67))) (.leaf 69)) (.leaf 66)) (.leaf 55))) (.leaf 61))) (.leaf 59)) (.leaf 57)))))))))))) (.node 507 (.node 1024 (.node 519168 (.leaf 40) (.node 1152 (.node 32 (.leaf 3) (.node 4056 (.node 584064 (.leaf 45) (.node 6 (.leaf 58) (.node 3042 (.node 8 (.leaf 60) (.node 864 (.node 9126 (.node 13 (.leaf 70) (.node 36504 (.node 24 (.leaf 68) (.node 576 (.node 26 (.leaf 77) (.node 27 (.leaf 79) (.node 237276 (.node 292032 (.node 328536 (.leaf 32) (.node 657072 (.node 1296 (.leaf 48) (.node 648 (.node 146016 (.leaf 33) (.node 739206 (.node 492804 (.leaf 50) (.leaf 78)) (.leaf 47))) (.leaf 4))) (.leaf 83))) (.leaf 82)) (.leaf 81)))) (.leaf 14))) (.leaf 63))) (.leaf 62)) (.leaf 9))) (.leaf 59)))) (.leaf 18))) (.node 657072 (.node 685464 (.node 584064 (.node 1296 (.leaf 48) (.node 648 (.node 36504 (.node 146016 (.leaf 33) (.node 739206 (.node 492804 (.leaf 50) (.node 24 (.leaf 68) (.node 576 (.node 26 (.leaf 77) (.leaf 78)) (.leaf 14)))) (.leaf 47))) (.leaf 46)) (.leaf 4))) (.leaf 45)) (.leaf 44)) (.leaf 43)))) (.node 32448 (.node 519168 (.node 18 (.leaf 65) (.node 432 (.node 512 (.node 8112 (.leaf 30) (.node 64896 (.leaf 31) (.node 32 (.leaf 84) (.leaf 87)))) (.leaf 13)) (.leaf 12))) (.leaf 40)) (.leaf 6))) (.leaf 27)))) (.node 685464 (.node 711828 (.node 36504 (.leaf 41) (.node 1 (.node 24 (.leaf 16) (.node 324 (.leaf 22) (.node 507 (.leaf 27) (.leaf 68)))) (.node 702 (.node 27378 (.leaf 38) (.leaf 7)) (.leaf 5)))) (.leaf 52)) (.leaf 51))) (.leaf 71))) (.node 1014 (.node 8 (.node 4056 (.leaf 60) (.node 2028 (.node 4 (.leaf 55) (.node 32448 (.node 1404 (.node 711828 (.leaf 52) (.node 18 (.leaf 65) (.node 1 (.node 6 (.leaf 10) (.node 9 (.leaf 11) (.node 24 (.leaf 15) (.node 26 (.leaf 17) (.node 108 (.leaf 19) (.node 192 (.leaf 20) (.node 324 (.leaf 21) (.node 351 (.leaf 23) (.node 657072 (.node 468 (.leaf 25) (.node 507 (.leaf 27) (.leaf 57))) (.leaf 2)))))))))) (.node 507 (.node 32 (.node 432 (.leaf 84) (.node 1024 (.node 519168 (.leaf 40) (.node 129792 (.leaf 85) (.node 1352 (.leaf 86) (.node 584064 (.node 1152 (.leaf 45) (.node 657072 (.node 685464 (.node 1296 (.leaf 48) (.node 648 (.node 36504 (.node 146016 (.leaf 33) (.node 739206 (.node 492804 (.leaf 50) (.node 24 (.leaf 68) (.node 576 (.node 26 (.leaf 77) (.leaf 78)) (.leaf 14)))) (.leaf 47))) (.leaf 46)) (.leaf 4))) (.leaf 44)) (.leaf 43))) (.leaf 49))))) (.leaf 12))) (.node 519168 (.node 1024 (.leaf 40) (.node 1152 (.node 432 (.node 512 (.node 8112 (.leaf 30) (.node 64896 (.leaf 31) (.leaf 87))) (.leaf 13)) (.leaf 12)) (.leaf 3))) (.leaf 18))) (.leaf 27))))) (.node 685464 (.node 711828 (.node 1 (.node 24 (.leaf 16) (.node 324 (.leaf 22) (.leaf 1))) (.node 702 (.node 27378 (.leaf 38) (.leaf 7)) (.leaf 5))) (.leaf 52)) (.leaf 51))) (.leaf 56))) (.leaf 0))) (.node 4056 (.node 6 (.node 507 (.leaf 58) (.node 1 (.node 1404 (.leaf 10) (.node 685464 (.node 711828 (.node 24 (.leaf 16) (.node 324 (.leaf 22) (.leaf 1))) (.leaf 52)) (.leaf 51))) (.leaf 27))) (.node 3042 (.node 1024 (.node 519168 (.leaf 40) (.node 9126 (.node 13 (.leaf 70) (.node 1404 (.node 711828 (.leaf 52) (.node 36504 (.node 1 (.node 9 (.leaf 11) (.node 24 (.leaf 15) (.node 26 (.leaf 17) (.node 108 (.leaf 19) (.node 192 (.leaf 20) (.node 324 (.leaf 21) (.node 351 (.leaf 23) (.node 657072 (.node 468 (.leaf 25) (.node 507 (.leaf 27) (.node 1296 (.leaf 48) (.node 4563 (.node 4 (.leaf 8) (.node 2028 (.node 73008 (.node 6084 (.node 416 (.leaf 24) (.node 16224 (.node 64896 (.node 52728 (.node 32448 (.node 18 (.leaf 65) (.node 18252 (.node 486 (.leaf 26) (.node 164268 (.node 1152 (.leaf 42) (.node 685464 (.node 676 (.leaf 34) (.node 584064 (.node 702 (.node 237276 (.leaf 35) (.node 438048 (.leaf 36) (.node 27 (.leaf 80) (.leaf 81)))) (.leaf 72)) (.leaf 45))) (.leaf 44))) (.leaf 74))) (.leaf 64))) (.leaf 76)) (.leaf 75)) (.leaf 73)) (.leaf 67))) (.leaf 69)) (.leaf 66)) (.leaf 55))) (.leaf 61))))) (.leaf 2))))))))) (.node 864 (.node 507 (.node 24 (.leaf 68) (.node 576 (.node 26 (.leaf 77) (.node 27 (.leaf 79) (.node 237276 (.node 1152 (.node 584064 (.leaf 45) (.node 292032 (.node 328536 (.leaf 32) (.node 657072 (.node 1296 (.leaf 48) (.node 648 (.node 146016 (.leaf 33) (.node 739206 (.node 492804 (.leaf 50) (.leaf 78)) (.leaf 47))) (.leaf 4))) (.leaf 83))) (.leaf 82))) (.node 657072 (.node 685464 (.node 702 (.leaf 35) (.node 584064 (.node 1296 (.leaf 48) (.node 648 (.node 146016 (.leaf 33) (.node 739206 (.node 492804 (.leaf 50) (.leaf 78)) (.leaf 47))) (.leaf 4))) (.leaf 45))) (.leaf 44)) (.leaf 43))) (.leaf 81)))) (.leaf 14))) (.leaf 27)) (.leaf 9))) (.leaf 63))) (.node 685464 (.node 711828 (.node 1 (.node 24 (.leaf 16) (.node 324 (.leaf 22) (.leaf 1))) (.node 702 (.node 27378 (.leaf 38) (.leaf 7)) (.leaf 5))) (.leaf 52)) (.leaf 51)))) (.leaf 62))) (.node 519168 (.node 32 (.node 1 (.leaf 18) (.node 32448 (.node 864 (.node 507 (.node 432 (.leaf 84) (.node 18 (.node 1404 (.leaf 65) (.node 702 (.node 27378 (.node 351 (.node 685464 (.node 237276 (.leaf 35) (.node 711828 (.leaf 38) (.leaf 52))) (.leaf 51)) (.leaf 23)) (.leaf 7)) (.leaf 5))) (.leaf 12))) (.leaf 27)) (.leaf 9)) (.leaf 6))) (.node 1152 (.node 584064 (.leaf 45) (.node 1404 (.node 711828 (.leaf 52) (.node 1 (.node 9 (.leaf 11) (.node 24 (.leaf 15) (.node 26 (.leaf 17) (.node 108 (.leaf 19) (.node 192 (.leaf 20) (.node 324 (.leaf 21) (.node 351 (.leaf 23) (.node 657072 (.node 468 (.leaf 25) (.node 507 (.leaf 27) (.node 1296 (.leaf 48) (.node 4563 (.node 4 (.leaf 8) (.node 2028 (.node 73008 (.node 6084 (.node 416 (.leaf 24) (.node 16224 (.node 64896 (.node 702 (.leaf 37) (.node 685464 (.node 164268 (.leaf 42) (.node 676 (.node 52728 (.leaf 34) (.leaf 75)) (.leaf 72))) (.leaf 28))) (.leaf 73)) (.leaf 67))) (.leaf 69)) (.leaf 66)) (.leaf 55))) (.leaf 61))))) (.leaf 2))))))))) (.node 32448 (.node 864 (.node 507 (.node 18 (.leaf 65) (.node 432 (.node 512 (.node 8112 (.leaf 30) (.node 64896 (.leaf 31) (.leaf 87))) (.leaf 13)) (.leaf 12))) (.leaf 27)) (.leaf 9)) (.leaf 6)))) (.node 685464 (.node 711828 (.leaf 44) (.leaf 52)) (.leaf 51)))) (.leaf 3))) (.leaf 40))) (.leaf 59))) (.leaf 60))) (.leaf 39)))) (.leaf 54)))

theorem upper : Forces 507 771147 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(507) = 771147 -/
theorem f2 (N : ℕ) : Forces 507 N ↔ 771147 ≤ N := by
  have := iff_of_upper 507 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K507
