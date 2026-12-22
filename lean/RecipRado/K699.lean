import RecipRado.Lower

/-! Certificate for k = 699: every 2-colouring of [1, 1465803] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K699

def cls : List Iden := [
  ⟨2, 5592, [(1, 3), (234, 2796), (464, 5592)]⟩,
  ⟨2, 651468, [(1, 3), (465, 2796), (233, 651468)]⟩,
  ⟨2, 651468, [(2, 6), (464, 2796), (233, 325734)]⟩,
  ⟨2, 50328, [(13, 27), (82, 12582), (604, 50328)]⟩,
  ⟨2, 2048, [(1, 128), (310, 1024), (388, 2048)]⟩,
  ⟨2, 33552, [(24, 144), (12, 699), (663, 2097)]⟩,
  ⟨1, 50328, [(17, 18), (302, 6291), (380, 50328)]⟩,
  ⟨1, 248832, [(37, 64), (176, 1024), (486, 1944)]⟩,
  ⟨1, 1207872, [(59, 64), (163, 2097), (477, 1207872)]⟩,
  ⟨1, 402624, [(71, 72), (568, 44736), (60, 50328)]⟩,
  ⟨1, 4294656, [(121, 128), (114, 2097), (464, 1431552)]⟩,
  ⟨1, 4294656, [(137, 144), (96, 2048), (466, 268416)]⟩,
  ⟨1, 248832, [(145, 243), (256, 1024), (298, 1944)]⟩,
  ⟨1, 402624, [(138, 432), (328, 576), (233, 2097)]⟩,
  ⟨1, 699, [(699, 699)]⟩,
  ⟨699, 1073664, [(1, 1398), (10, 134208), (688, 1073664)]⟩,
  ⟨699, 4076568, [(1, 1944), (41, 150984), (657, 1019142)]⟩,
  ⟨699, 4294656, [(1, 2097), (154, 268416), (544, 1431552)]⟩,
  ⟨699, 1019142, [(1, 2097), (137, 339714), (561, 1019142)]⟩,
  ⟨699, 1207872, [(1, 2097), (227, 402624), (471, 1207872)]⟩,
  ⟨699, 1207872, [(1, 2097), (454, 603936), (244, 1207872)]⟩,
  ⟨699, 2717712, [(1, 2097), (498, 679428), (200, 905904)]⟩,
  ⟨699, 6441984, [(1, 2097), (560, 715776), (138, 805248)]⟩,
  ⟨699, 715776, [(1, 2796), (10, 89472), (688, 715776)]⟩,
  ⟨699, 1302936, [(2, 5592), (2, 325734), (695, 651468)]⟩,
  ⟨699, 1207872, [(1, 5592), (116, 402624), (582, 603936)]⟩,
  ⟨699, 1811808, [(1, 5592), (174, 452952), (524, 603936)]⟩,
  ⟨699, 14494464, [(2, 25164), (153, 452952), (544, 536832)]⟩,
  ⟨699, 14494464, [(4, 37746), (87, 452952), (608, 536832)]⟩,
  ⟨1024, 347867136, [(1, 2097), (324, 1358856), (374, 1431552)]⟩,
  ⟨1024, 115955712, [(1, 2796), (324, 905904), (374, 1431552)]⟩,
  ⟨1024, 12883968, [(13, 89472), (648, 805248), (38, 1431552)]⟩,
  ⟨1024, 715776, [(699, 715776)]⟩,
  ⟨1296, 32612544, [(4, 402624), (65, 452952), (630, 1019142)]⟩,
  ⟨1398, 1358856, [(1, 5592), (31, 679428), (667, 1358856)]⟩,
  ⟨1398, 1431552, [(1, 5592), (70, 715776), (628, 1431552)]⟩,
  ⟨2, 1398, [(699, 1398)]⟩,
  ⟨1458, 10870848, [(9, 150984), (26, 339714), (664, 1207872)]⟩,
  ⟨1458, 1019142, [(699, 1019142)]⟩,
  ⟨1728, 10870848, [(1, 402624), (68, 603936), (630, 1358856)]⟩,
  ⟨1728, 347867136, [(102, 715776), (513, 1358856), (84, 1431552)]⟩,
  ⟨1728, 1207872, [(699, 1207872)]⟩,
  ⟨1864, 1431552, [(69, 715776), (630, 1431552)]⟩,
  ⟨1864, 2717712, [(60, 905904), (639, 1358856)]⟩,
  ⟨1864, 1302936, [(699, 1302936)]⟩,
  ⟨1944, 115955712, [(2, 715776), (61, 905904), (636, 1431552)]⟩,
  ⟨1944, 1358856, [(699, 1358856)]⟩,
  ⟨2048, 1431552, [(699, 1431552)]⟩,
  ⟨2097, 1465803, [(699, 1465803)]⟩,
  ⟨3, 2097, [(699, 2097)]⟩,
  ⟨4, 2796, [(699, 2796)]⟩,
  ⟨3, 1302936, [(1, 4), (465, 5592), (233, 1302936)]⟩,
  ⟨3, 25164, [(1, 4), (3, 6291), (695, 8388)]⟩,
  ⟨3, 50328, [(1, 4), (420, 6291), (278, 16776)]⟩,
  ⟨6, 16776, [(4, 699), (123, 2097), (572, 5592)]⟩,
  ⟨6, 4194, [(699, 4194)]⟩,
  ⟨8, 5592, [(699, 5592)]⟩,
  ⟨9, 6291, [(699, 6291)]⟩,
  ⟨8, 402624, [(1, 9), (8, 44736), (690, 50328)]⟩,
  ⟨8, 1073664, [(1, 9), (618, 44736), (80, 1073664)]⟩,
  ⟨18, 16776, [(1, 72), (1, 8388), (697, 16776)]⟩,
  ⟨3, 23452848, [(104, 432), (129, 1398), (466, 1465803)]⟩,
  ⟨3, 1431552, [(185, 699), (70, 1024), (444, 1431552)]⟩,
  ⟨8, 1358856, [(24, 243), (18, 699), (657, 1358856)]⟩,
  ⟨1, 100656, [(372, 432), (184, 2097), (143, 2796)]⟩,
  ⟨1, 100656, [(380, 432), (251, 2097), (68, 100656)]⟩,
  ⟨2, 100656, [(96, 432), (562, 2097), (41, 4194)]⟩,
  ⟨432, 402624, [(1, 2097), (14, 100656), (684, 402624)]⟩,
  ⟨432, 402624, [(1, 2097), (21, 134208), (677, 402624)]⟩,
  ⟨432, 3623616, [(3, 4194), (12, 134208), (684, 452952)]⟩,
  ⟨432, 905904, [(1, 5592), (77, 100656), (621, 452952)]⟩,
  ⟨432, 603936, [(3, 25164), (42, 37746), (654, 603936)]⟩,
  ⟨8, 3623616, [(10, 81), (80, 402624), (609, 452952)]⟩,
  ⟨27, 402624, [(1, 32), (236, 100656), (462, 134208)]⟩,
  ⟨27, 402624, [(28, 1728), (27, 4194), (644, 44736)]⟩,
  ⟨27, 50328, [(5, 1864), (45, 2097), (649, 50328)]⟩,
  ⟨32, 44736, [(10, 699), (3, 1864), (686, 44736)]⟩,
  ⟨32, 402624, [(22, 1728), (15, 2796), (662, 50328)]⟩,
  ⟨32, 1811808, [(13, 432), (39, 452952), (647, 603936)]⟩,
  ⟨32, 4831488, [(13, 432), (104, 536832), (582, 603936)]⟩,
  ⟨64, 402624, [(1, 576), (20, 2796), (678, 100656)]⟩,
  ⟨81, 1207872, [(7, 1296), (16, 8388), (676, 134208)]⟩,
  ⟨81, 301968, [(7, 1296), (1, 12582), (691, 100656)]⟩,
  ⟨81, 1207872, [(7, 1296), (120, 44736), (572, 134208)]⟩,
  ⟨81, 301968, [(1, 1296), (467, 50328), (231, 100656)]⟩
]

def tree : Tree := (.node 3 (.node 2097 (.leaf 49) (.node 1465803 (.node 2 (.node 1398 (.leaf 36) (.node 8 (.node 5592 (.leaf 56) (.node 1024 (.node 715776 (.leaf 32) (.node 1431552 (.node 2048 (.leaf 47) (.node 699 (.leaf 62) (.node 1 (.node 805248 (.node 89472 (.leaf 31) (.node 2796 (.node 651468 (.leaf 1) (.node 325734 (.node 6 (.leaf 2) (.leaf 54)) (.leaf 24))) (.leaf 23))) (.leaf 22)) (.leaf 14)))) (.leaf 35))) (.node 715776 (.node 1944 (.node 1358856 (.leaf 46) (.node 1431552 (.node 679428 (.node 1864 (.leaf 42) (.node 905904 (.leaf 45) (.leaf 43))) (.leaf 34)) (.leaf 29))) (.node 1358856 (.node 1 (.node 699 (.leaf 14) (.node 6 (.node 4194 (.leaf 55) (.node 4 (.node 2796 (.leaf 50) (.node 1458 (.node 1019142 (.leaf 38) (.node 150984 (.node 339714 (.node 1207872 (.leaf 37) (.node 402624 (.node 603936 (.node 1728 (.leaf 39) (.leaf 41)) (.leaf 20)) (.leaf 19))) (.leaf 18)) (.leaf 16))) (.node 1019142 (.node 1728 (.node 1431552 (.leaf 40) (.node 268416 (.node 905904 (.node 1207872 (.leaf 41) (.node 402624 (.node 603936 (.leaf 39) (.leaf 20)) (.leaf 19))) (.leaf 30)) (.leaf 17))) (.node 1207872 (.node 1864 (.node 1431552 (.leaf 42) (.node 268416 (.node 905904 (.leaf 43) (.leaf 30)) (.leaf 17))) (.node 1302936 (.node 27 (.node 32 (.node 2048 (.node 1431552 (.leaf 47) (.node 268416 (.node 144 (.leaf 11) (.node 905904 (.node 9 (.node 6291 (.leaf 57) (.node 134208 (.node 100656 (.leaf 73) (.node 432 (.node 452952 (.node 603936 (.leaf 78) (.node 402624 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82)))) (.leaf 25))) (.node 603936 (.node 536832 (.leaf 79) (.node 25164 (.node 37746 (.leaf 71) (.leaf 28)) (.leaf 27))) (.leaf 26))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82)))) (.leaf 70)) (.leaf 67)))) (.node 1073664 (.node 44736 (.leaf 59) (.node 432 (.node 452952 (.node 603936 (.leaf 78) (.node 402624 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.leaf 83))) (.leaf 25))) (.node 603936 (.node 536832 (.leaf 79) (.node 25164 (.node 37746 (.leaf 71) (.leaf 28)) (.leaf 27))) (.leaf 26))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.leaf 83))) (.leaf 69)) (.leaf 68)))) (.leaf 15)))) (.node 6291 (.node 8388 (.leaf 52) (.node 16776 (.leaf 53) (.node 603936 (.node 432 (.node 452952 (.leaf 78) (.node 536832 (.leaf 79) (.node 25164 (.node 37746 (.leaf 71) (.leaf 28)) (.leaf 27)))) (.node 100656 (.node 134208 (.leaf 73) (.node 1073664 (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.leaf 81))) (.leaf 69)) (.leaf 68)) (.leaf 15))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 134208 (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82)) (.leaf 81)))) (.leaf 70)) (.leaf 67)))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 134208 (.node 100656 (.leaf 73) (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82))) (.leaf 81)))) (.leaf 26)) (.leaf 25))))) (.leaf 57))) (.leaf 30))) (.leaf 17))) (.node 1431552 (.node 9 (.node 6291 (.leaf 57) (.node 134208 (.node 100656 (.leaf 73) (.node 432 (.node 452952 (.node 603936 (.leaf 78) (.node 402624 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82)))) (.leaf 25))) (.node 603936 (.node 536832 (.leaf 79) (.node 25164 (.node 37746 (.leaf 71) (.leaf 28)) (.leaf 27))) (.leaf 26))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82)))) (.leaf 70)) (.leaf 67)))) (.node 1073664 (.node 44736 (.leaf 59) (.node 432 (.node 452952 (.node 603936 (.leaf 78) (.node 402624 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.leaf 83))) (.leaf 25))) (.node 603936 (.node 536832 (.leaf 79) (.node 25164 (.node 37746 (.leaf 71) (.leaf 28)) (.leaf 27))) (.leaf 26))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.leaf 83))) (.leaf 69)) (.leaf 68)))) (.leaf 15)))) (.node 6291 (.node 8388 (.leaf 52) (.node 16776 (.leaf 53) (.node 603936 (.node 432 (.node 452952 (.leaf 78) (.node 536832 (.leaf 79) (.node 25164 (.node 37746 (.leaf 71) (.leaf 28)) (.leaf 27)))) (.node 100656 (.node 134208 (.leaf 73) (.node 1073664 (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.leaf 81))) (.leaf 69)) (.leaf 68)) (.leaf 15))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 134208 (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82)) (.leaf 81)))) (.leaf 70)) (.leaf 67)))) (.node 402624 (.node 452952 (.node 1296 (.leaf 33) (.node 81 (.leaf 72) (.node 134208 (.node 100656 (.leaf 73) (.node 12582 (.node 50328 (.leaf 3) (.leaf 84)) (.leaf 82))) (.leaf 81)))) (.leaf 26)) (.leaf 25))))) (.leaf 57))) (.leaf 47))) (.node 44736 (.node 50328 (.node 12582 (.leaf 3) (.node 72 (.leaf 9) (.node 9 (.leaf 58) (.node 6291 (.node 18 (.leaf 6) (.node 8388 (.leaf 52) (.node 16776 (.leaf 53) (.leaf 60)))) (.leaf 57))))) (.leaf 77)) (.leaf 76))) (.node 44736 (.node 50328 (.node 72 (.leaf 9) (.node 9 (.leaf 58) (.node 6291 (.node 18 (.leaf 6) (.node 8388 (.leaf 52) (.node 16776 (.leaf 53) (.leaf 60)))) (.leaf 57)))) (.leaf 75)) (.leaf 74))) (.leaf 44))) (.leaf 41))) (.leaf 38)))) (.node 2796 (.node 651468 (.leaf 1) (.node 325734 (.leaf 2) (.leaf 24))) (.leaf 50)))) (.leaf 54))) (.node 64 (.node 243 (.node 699 (.leaf 63) (.leaf 14)) (.leaf 12)) (.leaf 7))) (.leaf 46))) (.leaf 32)))) (.node 5592 (.node 2796 (.leaf 0) (.node 4 (.node 1302936 (.leaf 51) (.node 1864 (.node 1024 (.node 715776 (.leaf 32) (.node 1 (.node 699 (.leaf 14) (.node 805248 (.node 89472 (.node 1431552 (.leaf 31) (.node 268416 (.node 2048 (.node 128 (.leaf 4) (.node 144 (.leaf 11) (.node 243 (.node 1944 (.leaf 12) (.node 905904 (.node 1358856 (.leaf 43) (.leaf 46)) (.leaf 45))) (.node 1358856 (.node 905904 (.leaf 43) (.node 679428 (.node 1944 (.leaf 46) (.leaf 45)) (.leaf 21))) (.leaf 63))))) (.leaf 47)) (.leaf 17))) (.leaf 23)) (.leaf 22))) (.node 699 (.node 1431552 (.leaf 62) (.node 128 (.node 2048 (.leaf 4) (.leaf 47)) (.leaf 10))) (.leaf 14)))) (.node 715776 (.node 1431552 (.leaf 42) (.node 1358856 (.node 905904 (.leaf 43) (.leaf 30)) (.leaf 29))) (.leaf 32))) (.leaf 44))) (.leaf 50))) (.leaf 56)))) (.node 1398 (.node 432 (.leaf 61) (.node 4194 (.node 6 (.leaf 55) (.node 1 (.node 699 (.leaf 14) (.node 144 (.node 5592 (.node 8 (.leaf 56) (.node 2048 (.node 268416 (.leaf 11) (.node 1431552 (.leaf 47) (.leaf 17))) (.node 1431552 (.node 715776 (.leaf 35) (.node 805248 (.node 1024 (.node 89472 (.leaf 31) (.node 2796 (.node 905904 (.leaf 30) (.node 679428 (.node 1358856 (.leaf 34) (.node 1864 (.node 1302936 (.leaf 44) (.node 1944 (.node 64 (.leaf 7) (.node 243 (.leaf 12) (.leaf 63))) (.leaf 46))) (.leaf 43))) (.leaf 21))) (.leaf 23))) (.leaf 32)) (.leaf 22))) (.leaf 47)))) (.leaf 54)) (.leaf 5))) (.node 576 (.node 699 (.node 2796 (.node 4 (.leaf 50) (.node 100656 (.node 64 (.leaf 80) (.node 1207872 (.node 1728 (.leaf 41) (.node 1024 (.node 715776 (.leaf 32) (.node 1431552 (.leaf 62) (.node 128 (.node 1358856 (.node 1864 (.node 905904 (.leaf 43) (.node 1302936 (.leaf 44) (.node 1944 (.leaf 46) (.leaf 45)))) (.leaf 42)) (.leaf 40)) (.leaf 10)))) (.node 1944 (.node 715776 (.node 89472 (.leaf 23) (.node 1358856 (.leaf 46) (.node 1431552 (.node 5592 (.leaf 35) (.node 1864 (.leaf 42) (.node 905904 (.leaf 45) (.leaf 43)))) (.leaf 29)))) (.leaf 32)) (.leaf 7)))) (.leaf 8))) (.leaf 65))) (.leaf 64)) (.leaf 14)) (.leaf 13)))) (.leaf 66))) (.leaf 36))) (.leaf 48))) (.node 2097 (.node 1465803 (.leaf 48) (.node 2 (.node 1398 (.leaf 36) (.node 432 (.node 4194 (.leaf 66) (.node 6 (.node 1 (.node 576 (.leaf 13) (.node 699 (.leaf 14) (.node 2796 (.leaf 64) (.node 4 (.node 100656 (.leaf 65) (.node 64 (.node 1207872 (.leaf 8) (.node 1728 (.node 1024 (.node 1944 (.leaf 7) (.node 715776 (.leaf 32) (.node 89472 (.node 1358856 (.node 1431552 (.leaf 29) (.node 5592 (.node 1864 (.node 905904 (.leaf 43) (.leaf 45)) (.leaf 42)) (.leaf 35))) (.leaf 46)) (.leaf 23)))) (.node 715776 (.node 1431552 (.node 128 (.leaf 10) (.node 1358856 (.leaf 40) (.node 1864 (.leaf 42) (.node 905904 (.node 1302936 (.node 1944 (.leaf 45) (.leaf 46)) (.leaf 44)) (.leaf 43))))) (.leaf 62)) (.leaf 32))) (.leaf 41))) (.leaf 80))) (.leaf 50))))) (.node 699 (.node 144 (.leaf 5) (.node 5592 (.leaf 54) (.node 8 (.node 2048 (.node 1431552 (.leaf 47) (.node 715776 (.node 805248 (.leaf 22) (.node 1024 (.leaf 32) (.node 89472 (.node 2796 (.leaf 23) (.node 905904 (.node 679428 (.leaf 21) (.node 1358856 (.node 1864 (.leaf 43) (.node 1302936 (.node 1944 (.leaf 46) (.node 64 (.node 243 (.leaf 63) (.leaf 12)) (.leaf 7))) (.leaf 44))) (.leaf 34))) (.leaf 30))) (.leaf 31)))) (.leaf 35))) (.node 268416 (.node 1431552 (.leaf 17) (.leaf 47)) (.leaf 11))) (.leaf 56)))) (.leaf 14))) (.leaf 55))) (.leaf 61))) (.node 1398 (.node 8 (.node 5592 (.leaf 56) (.node 2796 (.node 4 (.leaf 50) (.node 1302936 (.node 1864 (.leaf 44) (.node 1024 (.node 715776 (.leaf 32) (.node 1431552 (.node 1358856 (.leaf 29) (.node 905904 (.leaf 30) (.leaf 43))) (.leaf 42))) (.node 715776 (.node 1 (.node 699 (.leaf 14) (.node 1431552 (.node 128 (.leaf 10) (.node 2048 (.leaf 47) (.leaf 4))) (.leaf 62))) (.node 699 (.node 805248 (.leaf 22) (.node 89472 (.leaf 23) (.node 1431552 (.node 268416 (.leaf 17) (.node 2048 (.leaf 47) (.node 128 (.node 144 (.node 243 (.node 1358856 (.leaf 63) (.node 905904 (.node 679428 (.leaf 21) (.node 1944 (.leaf 45) (.leaf 46))) (.leaf 43))) (.node 1944 (.node 905904 (.leaf 45) (.node 1358856 (.leaf 46) (.leaf 43))) (.leaf 12))) (.leaf 11)) (.leaf 4)))) (.leaf 31)))) (.leaf 14))) (.leaf 32)))) (.leaf 51))) (.leaf 0))) (.node 5592 (.node 1024 (.node 715776 (.leaf 32) (.node 1944 (.node 1358856 (.leaf 46) (.node 1 (.node 64 (.leaf 7) (.node 243 (.leaf 12) (.node 699 (.leaf 14) (.leaf 63)))) (.node 699 (.node 6 (.leaf 54) (.node 4194 (.node 4 (.node 2796 (.leaf 50) (.node 651468 (.node 325734 (.leaf 24) (.leaf 2)) (.leaf 1))) (.node 2796 (.node 1458 (.node 1019142 (.leaf 38) (.node 1728 (.node 1207872 (.leaf 41) (.node 1864 (.node 1302936 (.leaf 44) (.node 27 (.node 44736 (.leaf 74) (.node 50328 (.leaf 75) (.node 72 (.node 9 (.node 6291 (.leaf 57) (.node 18 (.node 8388 (.node 16776 (.leaf 60) (.leaf 53)) (.leaf 52)) (.leaf 6))) (.leaf 58)) (.leaf 9)))) (.node 32 (.node 44736 (.leaf 76) (.node 50328 (.leaf 77) (.node 12582 (.node 72 (.node 9 (.node 6291 (.leaf 57) (.node 18 (.node 8388 (.node 16776 (.leaf 60) (.leaf 53)) (.leaf 52)) (.leaf 6))) (.leaf 58)) (.leaf 9)) (.leaf 3)))) (.node 2048 (.node 1431552 (.leaf 47) (.node 9 (.node 6291 (.leaf 57) (.node 8388 (.node 16776 (.node 603936 (.node 402624 (.leaf 25) (.node 452952 (.leaf 26) (.node 1296 (.node 81 (.node 134208 (.leaf 81) (.node 100656 (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3))) (.leaf 73))) (.leaf 72)) (.leaf 33)))) (.node 432 (.node 100656 (.node 402624 (.leaf 67) (.node 452952 (.leaf 70) (.node 1296 (.node 81 (.node 134208 (.leaf 81) (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3)))) (.leaf 72)) (.leaf 33)))) (.node 134208 (.node 1073664 (.leaf 15) (.node 402624 (.leaf 68) (.node 452952 (.leaf 69) (.node 1296 (.node 81 (.leaf 81) (.leaf 72)) (.leaf 33))))) (.leaf 73))) (.node 452952 (.node 536832 (.node 25164 (.leaf 27) (.node 37746 (.leaf 28) (.leaf 71))) (.leaf 79)) (.leaf 78)))) (.leaf 53)) (.leaf 52))) (.node 6291 (.node 134208 (.node 1073664 (.leaf 15) (.node 44736 (.node 432 (.node 402624 (.leaf 68) (.node 452952 (.leaf 69) (.node 1296 (.node 81 (.leaf 83) (.leaf 72)) (.leaf 33)))) (.node 452952 (.node 603936 (.leaf 26) (.node 536832 (.node 25164 (.leaf 27) (.node 37746 (.leaf 28) (.leaf 71))) (.leaf 79))) (.node 603936 (.node 402624 (.leaf 25) (.node 1296 (.node 81 (.leaf 83) (.leaf 72)) (.leaf 33))) (.leaf 78)))) (.leaf 59))) (.node 100656 (.node 432 (.node 402624 (.leaf 67) (.node 452952 (.leaf 70) (.node 1296 (.node 81 (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3))) (.leaf 72)) (.leaf 33)))) (.node 452952 (.node 603936 (.leaf 26) (.node 536832 (.node 25164 (.leaf 27) (.node 37746 (.leaf 28) (.leaf 71))) (.leaf 79))) (.node 603936 (.node 402624 (.leaf 25) (.node 1296 (.node 81 (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3))) (.leaf 72)) (.leaf 33))) (.leaf 78)))) (.leaf 73))) (.leaf 57)))) (.node 1431552 (.node 268416 (.leaf 17) (.node 144 (.node 905904 (.leaf 30) (.node 9 (.node 6291 (.leaf 57) (.node 8388 (.node 16776 (.node 603936 (.node 402624 (.leaf 25) (.node 452952 (.leaf 26) (.node 1296 (.node 81 (.node 134208 (.leaf 81) (.node 100656 (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3))) (.leaf 73))) (.leaf 72)) (.leaf 33)))) (.node 432 (.node 100656 (.node 402624 (.leaf 67) (.node 452952 (.leaf 70) (.node 1296 (.node 81 (.node 134208 (.leaf 81) (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3)))) (.leaf 72)) (.leaf 33)))) (.node 134208 (.node 1073664 (.leaf 15) (.node 402624 (.leaf 68) (.node 452952 (.leaf 69) (.node 1296 (.node 81 (.leaf 81) (.leaf 72)) (.leaf 33))))) (.leaf 73))) (.node 452952 (.node 536832 (.node 25164 (.leaf 27) (.node 37746 (.leaf 28) (.leaf 71))) (.leaf 79)) (.leaf 78)))) (.leaf 53)) (.leaf 52))) (.node 6291 (.node 134208 (.node 1073664 (.leaf 15) (.node 44736 (.node 432 (.node 402624 (.leaf 68) (.node 452952 (.leaf 69) (.node 1296 (.node 81 (.leaf 83) (.leaf 72)) (.leaf 33)))) (.node 452952 (.node 603936 (.leaf 26) (.node 536832 (.node 25164 (.leaf 27) (.node 37746 (.leaf 28) (.leaf 71))) (.leaf 79))) (.node 603936 (.node 402624 (.leaf 25) (.node 1296 (.node 81 (.leaf 83) (.leaf 72)) (.leaf 33))) (.leaf 78)))) (.leaf 59))) (.node 100656 (.node 432 (.node 402624 (.leaf 67) (.node 452952 (.leaf 70) (.node 1296 (.node 81 (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3))) (.leaf 72)) (.leaf 33)))) (.node 452952 (.node 603936 (.leaf 26) (.node 536832 (.node 25164 (.leaf 27) (.node 37746 (.leaf 28) (.leaf 71))) (.leaf 79))) (.node 603936 (.node 402624 (.leaf 25) (.node 1296 (.node 81 (.node 12582 (.leaf 82) (.node 50328 (.leaf 84) (.leaf 3))) (.leaf 72)) (.leaf 33))) (.leaf 78)))) (.leaf 73))) (.leaf 57)))) (.leaf 11))) (.leaf 47)))))) (.node 1431552 (.node 268416 (.leaf 17) (.node 905904 (.leaf 30) (.leaf 43))) (.leaf 42)))) (.node 1431552 (.node 268416 (.leaf 17) (.node 905904 (.leaf 30) (.node 1207872 (.node 402624 (.leaf 19) (.node 603936 (.leaf 20) (.leaf 39))) (.leaf 41)))) (.leaf 40)))) (.node 1019142 (.node 150984 (.leaf 16) (.node 339714 (.leaf 18) (.node 1207872 (.node 402624 (.leaf 19) (.node 603936 (.leaf 20) (.node 1728 (.leaf 41) (.leaf 39)))) (.leaf 37)))) (.leaf 38))) (.leaf 50))) (.leaf 55))) (.leaf 14)))) (.node 1358856 (.node 1431552 (.leaf 29) (.node 679428 (.leaf 34) (.node 1864 (.node 905904 (.leaf 43) (.leaf 45)) (.leaf 42)))) (.leaf 46)))) (.node 715776 (.node 1431552 (.leaf 35) (.node 2048 (.node 699 (.node 1 (.leaf 14) (.node 805248 (.leaf 22) (.node 89472 (.node 2796 (.leaf 23) (.node 651468 (.node 325734 (.leaf 24) (.node 6 (.leaf 54) (.leaf 2))) (.leaf 1))) (.leaf 31)))) (.leaf 62)) (.leaf 47))) (.leaf 32))) (.leaf 56))) (.leaf 36)))) (.leaf 49)))

theorem upper : Forces 699 1465803 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(699) = 1465803 -/
theorem f2 (N : ℕ) : Forces 699 N ↔ 1465803 ≤ N := by
  have := iff_of_upper 699 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K699
