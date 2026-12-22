import RecipRado.Lower

/-! Certificate for k = 4197: every 2-colouring of [1, 52844427] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K4197

def cls : List Iden := [
  ⟨1, 8392, [(1, 2), (4196, 8392)]⟩,
  ⟨1, 6294, [(1, 3), (4196, 6294)]⟩,
  ⟨1, 25188, [(7, 12), (2115, 8396), (2075, 12594)]⟩,
  ⟨1, 8192, [(3995, 4096), (202, 8192)]⟩,
  ⟨1, 4405800, [(3147, 4196), (1050, 4200)]⟩,
  ⟨1, 4197, [(4197, 4197)]⟩,
  ⟨2, 25176, [(1, 3), (4196, 25176)]⟩,
  ⟨2, 4834944, [(864, 3456), (2592, 12591), (741, 16788)]⟩,
  ⟨2, 36964674588, [(1049, 4196), (1049, 4197), (2099, 35238012)]⟩,
  ⟨2, 6163714200, [(1049, 4197), (1050, 4200), (2098, 35221224)]⟩,
  ⟨2, 17619006, [(2098, 4197), (2099, 17619006)]⟩,
  ⟨2, 8396, [(1, 4198), (4196, 8396)]⟩,
  ⟨2, 12594, [(1050, 4198), (3147, 12594)]⟩,
  ⟨2, 9669888, [(2688, 6912), (1069, 12591), (440, 16788)]⟩,
  ⟨2, 8394, [(4197, 8394)]⟩,
  ⟨3, 50352, [(1, 4), (4196, 50352)]⟩,
  ⟨3, 25176, [(1, 6), (4196, 25176)]⟩,
  ⟨3, 52831836, [(1, 12), (1049, 4197), (3147, 52831836)]⟩,
  ⟨3, 13528173312, [(402, 3456), (777, 4197), (220, 6912), (2798, 52844427)]⟩,
  ⟨3, 25182, [(1, 4197), (2096, 8394), (2100, 25182)]⟩,
  ⟨3, 25188, [(2, 8396), (4195, 12594)]⟩,
  ⟨3, 12591, [(4197, 12591)]⟩,
  ⟨4, 50352, [(1, 6), (4196, 50352)]⟩,
  ⟨4, 25176, [(1, 6294), (1047, 8392), (3149, 25176)]⟩,
  ⟨4, 105663672, [(2098, 12591), (2098, 25176), (1, 25182)]⟩,
  ⟨4, 16788, [(4197, 16788)]⟩,
  ⟨6, 100704, [(1, 8), (4196, 100704)]⟩,
  ⟨6, 50352, [(4195, 25176), (2, 50352)]⟩,
  ⟨6, 25182, [(4197, 25182)]⟩,
  ⟨8, 100704, [(1, 12), (4196, 100704)]⟩,
  ⟨8, 50352, [(2097, 25176), (2100, 50352)]⟩,
  ⟨12, 201408, [(1, 16), (4196, 201408)]⟩,
  ⟨12, 100704, [(4195, 50352), (2, 100704)]⟩,
  ⟨16, 201408, [(1, 24), (4196, 201408)]⟩,
  ⟨16, 100704, [(2097, 50352), (2100, 100704)]⟩,
  ⟨24, 402816, [(1, 32), (4196, 402816)]⟩,
  ⟨24, 201408, [(4195, 100704), (2, 201408)]⟩,
  ⟨32, 402816, [(1, 48), (4196, 402816)]⟩,
  ⟨32, 201408, [(2097, 100704), (2100, 201408)]⟩,
  ⟨48, 805632, [(1, 64), (4196, 805632)]⟩,
  ⟨48, 402816, [(4195, 201408), (2, 402816)]⟩,
  ⟨64, 805632, [(1, 96), (4196, 805632)]⟩,
  ⟨64, 402816, [(2097, 201408), (2100, 402816)]⟩,
  ⟨96, 1611264, [(1, 128), (4196, 1611264)]⟩,
  ⟨96, 805632, [(4195, 402816), (2, 805632)]⟩,
  ⟨128, 1611264, [(1, 192), (4196, 1611264)]⟩,
  ⟨128, 805632, [(2097, 402816), (2100, 805632)]⟩,
  ⟨192, 3222528, [(1, 256), (4196, 3222528)]⟩,
  ⟨192, 1611264, [(4195, 805632), (2, 1611264)]⟩,
  ⟨256, 3222528, [(1, 384), (4196, 3222528)]⟩,
  ⟨256, 1611264, [(2097, 805632), (2100, 1611264)]⟩,
  ⟨384, 6445056, [(1, 512), (4196, 6445056)]⟩,
  ⟨384, 3222528, [(4195, 1611264), (2, 3222528)]⟩,
  ⟨512, 6445056, [(1, 768), (4196, 6445056)]⟩,
  ⟨512, 3222528, [(2097, 1611264), (2100, 3222528)]⟩,
  ⟨768, 12890112, [(1, 1024), (4196, 12890112)]⟩,
  ⟨768, 6445056, [(4195, 3222528), (2, 6445056)]⟩,
  ⟨1024, 12890112, [(1, 1536), (4196, 12890112)]⟩,
  ⟨1024, 6445056, [(2097, 3222528), (2100, 6445056)]⟩,
  ⟨1536, 25780224, [(1, 2048), (4196, 25780224)]⟩,
  ⟨1536, 12890112, [(4195, 6445056), (2, 12890112)]⟩,
  ⟨2048, 25780224, [(1, 3072), (4196, 25780224)]⟩,
  ⟨2048, 12890112, [(2097, 6445056), (2100, 12890112)]⟩,
  ⟨3072, 51560448, [(1, 4096), (4196, 51560448)]⟩,
  ⟨3072, 25780224, [(4195, 12890112), (2, 25780224)]⟩,
  ⟨3456, 14504832, [(4197, 14504832)]⟩,
  ⟨4096, 25780224, [(2097, 12890112), (2100, 25780224)]⟩,
  ⟨4196, 105663672, [(4, 25176), (8, 35221224), (4185, 52831836)]⟩,
  ⟨4198, 17619006, [(4197, 17619006)]⟩,
  ⟨6144, 51560448, [(4195, 25780224), (2, 51560448)]⟩,
  ⟨6912, 29009664, [(4197, 29009664)]⟩,
  ⟨8192, 51560448, [(2097, 25780224), (2100, 51560448)]⟩,
  ⟨8394, 35238012, [(1, 17619006), (4196, 35238012)]⟩,
  ⟨12591, 52844427, [(4197, 52844427)]⟩
]

def tree : Tree := (.node 3 (.node 12591 (.leaf 21) (.node 52844427 (.node 25176 (.node 2 (.leaf 6) (.node 8394 (.node 6 (.leaf 16) (.node 25182 (.node 4197 (.leaf 19) (.node 1 (.node 6294 (.leaf 1) (.node 17619006 (.node 4198 (.leaf 68) (.node 8396 (.node 12594 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 100704 (.node 6 (.leaf 26) (.node 50352 (.node 4 (.leaf 15) (.node 25182 (.node 16788 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 201408 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 402816 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 805632 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1611264 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3222528 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6445056 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12890112 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 25780224 (.node 3072 (.leaf 64) (.node 4096 (.leaf 66) (.node 51560448 (.node 6144 (.leaf 69) (.node 8192 (.leaf 71) (.node 1 (.node 6294 (.leaf 1) (.node 4197 (.leaf 5) (.node 8392 (.node 2 (.leaf 0) (.node 17619006 (.node 8394 (.node 4198 (.leaf 68) (.node 8396 (.node 12594 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 63)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 50352 (.leaf 15) (.node 16788 (.leaf 25) (.node 6 (.node 25182 (.leaf 28) (.node 12 (.node 16 (.node 201408 (.leaf 31) (.node 24 (.node 32 (.node 402816 (.leaf 35) (.node 48 (.node 64 (.node 805632 (.leaf 39) (.node 96 (.node 128 (.node 1611264 (.leaf 43) (.node 192 (.node 256 (.node 3222528 (.leaf 47) (.node 384 (.node 512 (.node 6445056 (.leaf 51) (.node 768 (.node 1024 (.node 12890112 (.leaf 55) (.node 1536 (.node 2048 (.node 25780224 (.leaf 59) (.node 3072 (.node 4096 (.node 51560448 (.leaf 63) (.node 6144 (.node 8192 (.node 1 (.leaf 3) (.node 4197 (.node 52831836 (.leaf 17) (.node 2 (.node 17619006 (.leaf 10) (.node 8394 (.leaf 14) (.node 4198 (.node 8396 (.leaf 11) (.node 12594 (.leaf 12) (.node 35238012 (.node 4196 (.leaf 8) (.node 4200 (.node 35221224 (.leaf 9) (.leaf 67)) (.leaf 4))) (.leaf 72)))) (.leaf 68)))) (.node 8392 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 71)) (.leaf 69))) (.leaf 66)) (.leaf 64))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 25182 (.node 16788 (.node 6 (.leaf 28) (.node 50352 (.node 1 (.node 6294 (.leaf 1) (.node 4197 (.leaf 5) (.node 8392 (.node 2 (.leaf 0) (.node 17619006 (.node 8394 (.node 4198 (.leaf 68) (.node 8396 (.node 12594 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 4197 (.node 8394 (.leaf 19) (.node 2 (.node 17619006 (.leaf 10) (.node 4198 (.node 8396 (.leaf 11) (.node 12594 (.leaf 12) (.node 12 (.node 52831836 (.leaf 17) (.node 35238012 (.node 4196 (.leaf 8) (.node 4200 (.node 35221224 (.leaf 9) (.leaf 67)) (.leaf 4))) (.leaf 72))) (.leaf 2)))) (.leaf 68))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 50352 (.node 4 (.leaf 15) (.node 25182 (.node 16788 (.node 6 (.leaf 28) (.node 100704 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 201408 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 402816 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 805632 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1611264 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3222528 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6445056 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12890112 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 25780224 (.node 3072 (.leaf 64) (.node 4096 (.leaf 66) (.node 51560448 (.node 6144 (.leaf 69) (.node 8192 (.leaf 71) (.node 1 (.node 6294 (.leaf 1) (.node 4197 (.leaf 5) (.node 8392 (.node 2 (.leaf 0) (.node 17619006 (.node 8394 (.node 4198 (.leaf 68) (.node 8396 (.node 12594 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 63)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 73))) (.node 12591 (.node 52844427 (.leaf 73) (.node 25176 (.node 8 (.node 50352 (.leaf 30) (.node 4 (.node 25182 (.leaf 24) (.node 16788 (.leaf 25) (.node 6 (.node 100704 (.leaf 26) (.node 12 (.node 16 (.node 201408 (.leaf 31) (.node 24 (.node 32 (.node 402816 (.leaf 35) (.node 48 (.node 64 (.node 805632 (.leaf 39) (.node 96 (.node 128 (.node 1611264 (.leaf 43) (.node 192 (.node 256 (.node 3222528 (.leaf 47) (.node 384 (.node 512 (.node 6445056 (.leaf 51) (.node 768 (.node 1024 (.node 12890112 (.leaf 55) (.node 1536 (.node 2048 (.node 25780224 (.leaf 59) (.node 3072 (.node 4096 (.node 51560448 (.leaf 63) (.node 6144 (.node 8192 (.node 1 (.leaf 3) (.node 6294 (.node 4197 (.node 8392 (.leaf 23) (.node 2 (.node 17619006 (.leaf 10) (.node 8394 (.leaf 14) (.node 4198 (.node 8396 (.leaf 11) (.node 12594 (.leaf 12) (.leaf 20))) (.leaf 68)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 71)) (.leaf 69))) (.leaf 66)) (.leaf 64))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 100704 (.node 4 (.node 25182 (.leaf 24) (.node 16788 (.leaf 25) (.node 6 (.node 50352 (.leaf 22) (.node 1 (.node 4197 (.leaf 5) (.node 8394 (.node 2 (.leaf 14) (.node 17619006 (.node 4198 (.leaf 68) (.node 8396 (.node 12594 (.node 12 (.leaf 2) (.node 52831836 (.node 35238012 (.leaf 72) (.node 4196 (.node 4200 (.leaf 4) (.node 35221224 (.leaf 67) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 6294 (.node 4197 (.node 8392 (.leaf 23) (.node 2 (.node 17619006 (.leaf 10) (.node 8394 (.leaf 14) (.node 4198 (.node 8396 (.leaf 11) (.node 12594 (.leaf 12) (.leaf 20))) (.leaf 68)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 50352 (.node 16788 (.node 6 (.leaf 27) (.node 25182 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 201408 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 402816 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 805632 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1611264 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3222528 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6445056 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12890112 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 25780224 (.node 3072 (.leaf 64) (.node 4096 (.leaf 66) (.node 51560448 (.node 6144 (.leaf 69) (.node 8192 (.leaf 71) (.node 1 (.node 4197 (.leaf 5) (.node 52831836 (.node 2 (.node 8392 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 17619006 (.node 8394 (.node 4198 (.leaf 68) (.node 8396 (.node 12594 (.node 35238012 (.leaf 72) (.node 4196 (.node 4200 (.leaf 4) (.node 35221224 (.leaf 67) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 63)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 50352 (.leaf 27) (.node 4 (.node 25182 (.leaf 24) (.node 16788 (.leaf 25) (.node 12 (.node 16 (.node 201408 (.leaf 31) (.node 24 (.node 32 (.node 402816 (.leaf 35) (.node 48 (.node 64 (.node 805632 (.leaf 39) (.node 96 (.node 128 (.node 1611264 (.leaf 43) (.node 192 (.node 256 (.node 3222528 (.leaf 47) (.node 384 (.node 512 (.node 6445056 (.leaf 51) (.node 768 (.node 1024 (.node 12890112 (.leaf 55) (.node 1536 (.node 2048 (.node 25780224 (.leaf 59) (.node 3072 (.node 4096 (.node 51560448 (.leaf 63) (.node 6144 (.node 8192 (.node 1 (.leaf 3) (.node 6294 (.node 4197 (.node 8392 (.leaf 23) (.node 2 (.node 17619006 (.leaf 10) (.node 8394 (.leaf 14) (.node 4198 (.node 8396 (.leaf 11) (.node 12594 (.leaf 12) (.leaf 20))) (.leaf 68)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 71)) (.leaf 69))) (.leaf 66)) (.leaf 64))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 8394 (.leaf 14) (.node 6 (.node 25182 (.leaf 28) (.node 4197 (.node 1 (.leaf 5) (.node 6294 (.node 17619006 (.leaf 10) (.node 4198 (.node 8396 (.leaf 11) (.node 12594 (.leaf 12) (.leaf 20))) (.leaf 68))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 4197 52844427 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(4197) = 52844427 -/
theorem f2 (N : ℕ) : Forces 4197 N ↔ 52844427 ≤ N := by
  have := iff_of_upper 4197 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K4197
