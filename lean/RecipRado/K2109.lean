import RecipRado.Lower

/-! Certificate for k = 2109: every 2-colouring of [1, 13343643] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K2109

def cls : List Iden := [
  ⟨1, 4216, [(1, 2), (2108, 4216)]⟩,
  ⟨1, 3162, [(1, 3), (2108, 3162)]⟩,
  ⟨1, 12660, [(7, 12), (1071, 4220), (1031, 6330)]⟩,
  ⟨1, 4096, [(1987, 2048), (122, 4096)]⟩,
  ⟨1, 1113024, [(1581, 2108), (528, 2112)]⟩,
  ⟨1, 2109, [(2109, 2109)]⟩,
  ⟨2, 12648, [(1, 3), (2108, 12648)]⟩,
  ⟨2, 1214784, [(432, 1728), (1296, 6327), (381, 8436)]⟩,
  ⟨2, 4690289460, [(527, 2108), (527, 2109), (1055, 8899980)]⟩,
  ⟨2, 782455872, [(527, 2109), (528, 2112), (1054, 8891544)]⟩,
  ⟨2, 4449990, [(1054, 2109), (1055, 4449990)]⟩,
  ⟨2, 4220, [(1, 2110), (2108, 4220)]⟩,
  ⟨2, 6330, [(528, 2110), (1581, 6330)]⟩,
  ⟨2, 2429568, [(1344, 3456), (517, 6327), (248, 8436)]⟩,
  ⟨2, 4218, [(2109, 4218)]⟩,
  ⟨3, 25296, [(1, 4), (2108, 25296)]⟩,
  ⟨3, 12648, [(1, 6), (2108, 12648)]⟩,
  ⟨3, 13337316, [(1, 12), (527, 2109), (1581, 13337316)]⟩,
  ⟨3, 1707986304, [(349, 1728), (156, 2109), (198, 3456), (1406, 13343643)]⟩,
  ⟨3, 12654, [(1, 2109), (1052, 4218), (1056, 12654)]⟩,
  ⟨3, 12660, [(2, 4220), (2107, 6330)]⟩,
  ⟨3, 6327, [(2109, 6327)]⟩,
  ⟨4, 25296, [(1, 6), (2108, 25296)]⟩,
  ⟨4, 12648, [(1, 3162), (525, 4216), (1583, 12648)]⟩,
  ⟨4, 26674632, [(1054, 6327), (1054, 12648), (1, 12654)]⟩,
  ⟨4, 8436, [(2109, 8436)]⟩,
  ⟨6, 50592, [(1, 8), (2108, 50592)]⟩,
  ⟨6, 25296, [(2107, 12648), (2, 25296)]⟩,
  ⟨6, 12654, [(2109, 12654)]⟩,
  ⟨8, 50592, [(1, 12), (2108, 50592)]⟩,
  ⟨8, 25296, [(1053, 12648), (1056, 25296)]⟩,
  ⟨12, 101184, [(1, 16), (2108, 101184)]⟩,
  ⟨12, 50592, [(2107, 25296), (2, 50592)]⟩,
  ⟨16, 101184, [(1, 24), (2108, 101184)]⟩,
  ⟨16, 50592, [(1053, 25296), (1056, 50592)]⟩,
  ⟨24, 202368, [(1, 32), (2108, 202368)]⟩,
  ⟨24, 101184, [(2107, 50592), (2, 101184)]⟩,
  ⟨32, 202368, [(1, 48), (2108, 202368)]⟩,
  ⟨32, 101184, [(1053, 50592), (1056, 101184)]⟩,
  ⟨48, 404736, [(1, 64), (2108, 404736)]⟩,
  ⟨48, 202368, [(2107, 101184), (2, 202368)]⟩,
  ⟨64, 404736, [(1, 96), (2108, 404736)]⟩,
  ⟨64, 202368, [(1053, 101184), (1056, 202368)]⟩,
  ⟨96, 809472, [(1, 128), (2108, 809472)]⟩,
  ⟨96, 404736, [(2107, 202368), (2, 404736)]⟩,
  ⟨128, 809472, [(1, 192), (2108, 809472)]⟩,
  ⟨128, 404736, [(1053, 202368), (1056, 404736)]⟩,
  ⟨192, 1618944, [(1, 256), (2108, 1618944)]⟩,
  ⟨192, 809472, [(2107, 404736), (2, 809472)]⟩,
  ⟨256, 1618944, [(1, 384), (2108, 1618944)]⟩,
  ⟨256, 809472, [(1053, 404736), (1056, 809472)]⟩,
  ⟨384, 3237888, [(1, 512), (2108, 3237888)]⟩,
  ⟨384, 1618944, [(2107, 809472), (2, 1618944)]⟩,
  ⟨512, 3237888, [(1, 768), (2108, 3237888)]⟩,
  ⟨512, 1618944, [(1053, 809472), (1056, 1618944)]⟩,
  ⟨768, 6475776, [(1, 1024), (2108, 6475776)]⟩,
  ⟨768, 3237888, [(2107, 1618944), (2, 3237888)]⟩,
  ⟨1024, 6475776, [(1, 1536), (2108, 6475776)]⟩,
  ⟨1024, 3237888, [(1053, 1618944), (1056, 3237888)]⟩,
  ⟨1536, 12951552, [(1, 2048), (2108, 12951552)]⟩,
  ⟨1536, 6475776, [(2107, 3237888), (2, 6475776)]⟩,
  ⟨1728, 3644352, [(2109, 3644352)]⟩,
  ⟨2048, 6475776, [(1053, 3237888), (1056, 6475776)]⟩,
  ⟨2108, 26674632, [(4, 12648), (8, 8891544), (2097, 13337316)]⟩,
  ⟨2110, 4449990, [(2109, 4449990)]⟩,
  ⟨3072, 12951552, [(2107, 6475776), (2, 12951552)]⟩,
  ⟨3456, 7288704, [(2109, 7288704)]⟩,
  ⟨4096, 12951552, [(1053, 6475776), (1056, 12951552)]⟩,
  ⟨4218, 8899980, [(1, 4449990), (2108, 8899980)]⟩,
  ⟨6327, 13343643, [(2109, 13343643)]⟩
]

def tree : Tree := (.node 3 (.node 6327 (.leaf 21) (.node 13343643 (.node 12648 (.node 2 (.leaf 6) (.node 4218 (.node 6 (.leaf 16) (.node 12654 (.node 2109 (.leaf 19) (.node 1 (.node 3162 (.leaf 1) (.node 4449990 (.node 2110 (.leaf 64) (.node 4220 (.node 6330 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 50592 (.node 6 (.leaf 26) (.node 25296 (.node 4 (.leaf 15) (.node 12654 (.node 8436 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 101184 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 202368 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 404736 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 809472 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1618944 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 3237888 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 6475776 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 12951552 (.node 3072 (.leaf 65) (.node 4096 (.leaf 67) (.node 1 (.node 3162 (.leaf 1) (.node 2109 (.leaf 5) (.node 4216 (.node 2 (.leaf 0) (.node 4449990 (.node 4218 (.node 2110 (.leaf 64) (.node 4220 (.node 6330 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 25296 (.leaf 15) (.node 8436 (.leaf 25) (.node 6 (.node 12654 (.leaf 28) (.node 12 (.node 16 (.node 101184 (.leaf 31) (.node 24 (.node 32 (.node 202368 (.leaf 35) (.node 48 (.node 64 (.node 404736 (.leaf 39) (.node 96 (.node 128 (.node 809472 (.leaf 43) (.node 192 (.node 256 (.node 1618944 (.leaf 47) (.node 384 (.node 512 (.node 3237888 (.leaf 51) (.node 768 (.node 1024 (.node 6475776 (.leaf 55) (.node 1536 (.node 2048 (.node 12951552 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 2109 (.node 13337316 (.leaf 17) (.node 2 (.node 4449990 (.leaf 10) (.node 4218 (.leaf 14) (.node 2110 (.node 4220 (.leaf 11) (.node 6330 (.leaf 12) (.node 8899980 (.node 2108 (.leaf 8) (.node 2112 (.node 8891544 (.leaf 9) (.leaf 63)) (.leaf 4))) (.leaf 68)))) (.leaf 64)))) (.node 4216 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 67)) (.leaf 65))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 12654 (.node 8436 (.node 6 (.leaf 28) (.node 25296 (.node 1 (.node 3162 (.leaf 1) (.node 2109 (.leaf 5) (.node 4216 (.node 2 (.leaf 0) (.node 4449990 (.node 4218 (.node 2110 (.leaf 64) (.node 4220 (.node 6330 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 2109 (.node 4218 (.leaf 19) (.node 2 (.node 4449990 (.leaf 10) (.node 2110 (.node 4220 (.leaf 11) (.node 6330 (.leaf 12) (.node 12 (.node 13337316 (.leaf 17) (.node 8899980 (.node 2108 (.leaf 8) (.node 2112 (.node 8891544 (.leaf 9) (.leaf 63)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 64))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 25296 (.node 4 (.leaf 15) (.node 12654 (.node 8436 (.node 6 (.leaf 28) (.node 50592 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 101184 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 202368 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 404736 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 809472 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1618944 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 3237888 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 6475776 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 12951552 (.node 3072 (.leaf 65) (.node 4096 (.leaf 67) (.node 1 (.node 3162 (.leaf 1) (.node 2109 (.leaf 5) (.node 4216 (.node 2 (.leaf 0) (.node 4449990 (.node 4218 (.node 2110 (.leaf 64) (.node 4220 (.node 6330 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 6327 (.node 13343643 (.leaf 69) (.node 12648 (.node 8 (.node 25296 (.leaf 30) (.node 4 (.node 12654 (.leaf 24) (.node 8436 (.leaf 25) (.node 6 (.node 50592 (.leaf 26) (.node 12 (.node 16 (.node 101184 (.leaf 31) (.node 24 (.node 32 (.node 202368 (.leaf 35) (.node 48 (.node 64 (.node 404736 (.leaf 39) (.node 96 (.node 128 (.node 809472 (.leaf 43) (.node 192 (.node 256 (.node 1618944 (.leaf 47) (.node 384 (.node 512 (.node 3237888 (.leaf 51) (.node 768 (.node 1024 (.node 6475776 (.leaf 55) (.node 1536 (.node 2048 (.node 12951552 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3162 (.node 2109 (.node 4216 (.leaf 23) (.node 2 (.node 4449990 (.leaf 10) (.node 4218 (.leaf 14) (.node 2110 (.node 4220 (.leaf 11) (.node 6330 (.leaf 12) (.leaf 20))) (.leaf 64)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 67)) (.leaf 65))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 50592 (.node 4 (.node 12654 (.leaf 24) (.node 8436 (.leaf 25) (.node 6 (.node 25296 (.leaf 22) (.node 1 (.node 2109 (.leaf 5) (.node 4218 (.node 2 (.leaf 14) (.node 4449990 (.node 2110 (.leaf 64) (.node 4220 (.node 6330 (.node 12 (.leaf 2) (.node 13337316 (.node 8899980 (.leaf 68) (.node 2108 (.node 2112 (.leaf 4) (.node 8891544 (.leaf 63) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 3162 (.node 2109 (.node 4216 (.leaf 23) (.node 2 (.node 4449990 (.leaf 10) (.node 4218 (.leaf 14) (.node 2110 (.node 4220 (.leaf 11) (.node 6330 (.leaf 12) (.leaf 20))) (.leaf 64)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 25296 (.node 8436 (.node 6 (.leaf 27) (.node 12654 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 101184 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 202368 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 404736 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 809472 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1618944 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 3237888 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 6475776 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 12951552 (.node 3072 (.leaf 65) (.node 4096 (.leaf 67) (.node 1 (.node 2109 (.leaf 5) (.node 13337316 (.node 2 (.node 4216 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 4449990 (.node 4218 (.node 2110 (.leaf 64) (.node 4220 (.node 6330 (.node 8899980 (.leaf 68) (.node 2108 (.node 2112 (.leaf 4) (.node 8891544 (.leaf 63) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 25296 (.leaf 27) (.node 4 (.node 12654 (.leaf 24) (.node 8436 (.leaf 25) (.node 12 (.node 16 (.node 101184 (.leaf 31) (.node 24 (.node 32 (.node 202368 (.leaf 35) (.node 48 (.node 64 (.node 404736 (.leaf 39) (.node 96 (.node 128 (.node 809472 (.leaf 43) (.node 192 (.node 256 (.node 1618944 (.leaf 47) (.node 384 (.node 512 (.node 3237888 (.leaf 51) (.node 768 (.node 1024 (.node 6475776 (.leaf 55) (.node 1536 (.node 2048 (.node 12951552 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3162 (.node 2109 (.node 4216 (.leaf 23) (.node 2 (.node 4449990 (.leaf 10) (.node 4218 (.leaf 14) (.node 2110 (.node 4220 (.leaf 11) (.node 6330 (.leaf 12) (.leaf 20))) (.leaf 64)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 67)) (.leaf 65))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 4218 (.leaf 14) (.node 6 (.node 12654 (.leaf 28) (.node 2109 (.node 1 (.leaf 5) (.node 3162 (.node 4449990 (.leaf 10) (.node 2110 (.node 4220 (.leaf 11) (.node 6330 (.leaf 12) (.leaf 20))) (.leaf 64))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 2109 13343643 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(2109) = 13343643 -/
theorem f2 (N : ℕ) : Forces 2109 N ↔ 13343643 ≤ N := by
  have := iff_of_upper 2109 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K2109
