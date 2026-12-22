import RecipRado.Lower

/-! Certificate for k = 3849: every 2-colouring of [1, 44444403] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3849

def cls : List Iden := [
  ⟨1, 7696, [(1, 2), (3848, 7696)]⟩,
  ⟨1, 5772, [(1, 3), (3848, 5772)]⟩,
  ⟨1, 23100, [(7, 12), (1941, 7700), (1901, 11550)]⟩,
  ⟨1, 4096, [(247, 2048), (3602, 4096)]⟩,
  ⟨1, 3705624, [(2886, 3848), (963, 3852)]⟩,
  ⟨1, 3849, [(3849, 3849)]⟩,
  ⟨2, 23088, [(1, 3), (3848, 23088)]⟩,
  ⟨2, 4434048, [(864, 3456), (2592, 11547), (393, 15396)]⟩,
  ⟨2, 28511082600, [(962, 3848), (962, 3849), (1925, 29637300)]⟩,
  ⟨2, 9508631184, [(962, 3849), (963, 3852), (1924, 29621904)]⟩,
  ⟨2, 14818650, [(1924, 3849), (1925, 14818650)]⟩,
  ⟨2, 7700, [(1, 3850), (3848, 7700)]⟩,
  ⟨2, 11550, [(963, 3850), (2886, 11550)]⟩,
  ⟨2, 8868096, [(2880, 6912), (942, 11547), (27, 15396)]⟩,
  ⟨2, 7698, [(3849, 7698)]⟩,
  ⟨3, 46176, [(1, 4), (3848, 46176)]⟩,
  ⟨3, 23088, [(1, 6), (3848, 23088)]⟩,
  ⟨3, 44432856, [(1, 12), (962, 3849), (2886, 44432856)]⟩,
  ⟨3, 11377767168, [(567, 3456), (570, 3849), (146, 6912), (2566, 44444403)]⟩,
  ⟨3, 23094, [(1, 3849), (1922, 7698), (1926, 23094)]⟩,
  ⟨3, 23100, [(2, 7700), (3847, 11550)]⟩,
  ⟨3, 11547, [(3849, 11547)]⟩,
  ⟨4, 46176, [(1, 6), (3848, 46176)]⟩,
  ⟨4, 23088, [(1, 5772), (960, 7696), (2888, 23088)]⟩,
  ⟨4, 88865712, [(1924, 11547), (1924, 23088), (1, 23094)]⟩,
  ⟨4, 15396, [(3849, 15396)]⟩,
  ⟨6, 92352, [(1, 8), (3848, 92352)]⟩,
  ⟨6, 46176, [(3847, 23088), (2, 46176)]⟩,
  ⟨6, 23094, [(3849, 23094)]⟩,
  ⟨8, 92352, [(1, 12), (3848, 92352)]⟩,
  ⟨8, 46176, [(1923, 23088), (1926, 46176)]⟩,
  ⟨12, 184704, [(1, 16), (3848, 184704)]⟩,
  ⟨12, 92352, [(3847, 46176), (2, 92352)]⟩,
  ⟨16, 184704, [(1, 24), (3848, 184704)]⟩,
  ⟨16, 92352, [(1923, 46176), (1926, 92352)]⟩,
  ⟨24, 369408, [(1, 32), (3848, 369408)]⟩,
  ⟨24, 184704, [(3847, 92352), (2, 184704)]⟩,
  ⟨32, 369408, [(1, 48), (3848, 369408)]⟩,
  ⟨32, 184704, [(1923, 92352), (1926, 184704)]⟩,
  ⟨48, 738816, [(1, 64), (3848, 738816)]⟩,
  ⟨48, 369408, [(3847, 184704), (2, 369408)]⟩,
  ⟨64, 738816, [(1, 96), (3848, 738816)]⟩,
  ⟨64, 369408, [(1923, 184704), (1926, 369408)]⟩,
  ⟨96, 1477632, [(1, 128), (3848, 1477632)]⟩,
  ⟨96, 738816, [(3847, 369408), (2, 738816)]⟩,
  ⟨128, 1477632, [(1, 192), (3848, 1477632)]⟩,
  ⟨128, 738816, [(1923, 369408), (1926, 738816)]⟩,
  ⟨192, 2955264, [(1, 256), (3848, 2955264)]⟩,
  ⟨192, 1477632, [(3847, 738816), (2, 1477632)]⟩,
  ⟨256, 2955264, [(1, 384), (3848, 2955264)]⟩,
  ⟨256, 1477632, [(1923, 738816), (1926, 1477632)]⟩,
  ⟨384, 5910528, [(1, 512), (3848, 5910528)]⟩,
  ⟨384, 2955264, [(3847, 1477632), (2, 2955264)]⟩,
  ⟨512, 5910528, [(1, 768), (3848, 5910528)]⟩,
  ⟨512, 2955264, [(1923, 1477632), (1926, 2955264)]⟩,
  ⟨768, 11821056, [(1, 1024), (3848, 11821056)]⟩,
  ⟨768, 5910528, [(3847, 2955264), (2, 5910528)]⟩,
  ⟨1024, 11821056, [(1, 1536), (3848, 11821056)]⟩,
  ⟨1024, 5910528, [(1923, 2955264), (1926, 5910528)]⟩,
  ⟨1536, 23642112, [(1, 2048), (3848, 23642112)]⟩,
  ⟨1536, 11821056, [(3847, 5910528), (2, 11821056)]⟩,
  ⟨2048, 11821056, [(1923, 5910528), (1926, 11821056)]⟩,
  ⟨3072, 23642112, [(3847, 11821056), (2, 23642112)]⟩,
  ⟨3456, 13302144, [(3849, 13302144)]⟩,
  ⟨3848, 88865712, [(4, 23088), (8, 29621904), (3837, 44432856)]⟩,
  ⟨3850, 14818650, [(3849, 14818650)]⟩,
  ⟨4096, 23642112, [(1923, 11821056), (1926, 23642112)]⟩,
  ⟨6912, 26604288, [(3849, 26604288)]⟩,
  ⟨7698, 29637300, [(1, 14818650), (3848, 29637300)]⟩,
  ⟨11547, 44444403, [(3849, 44444403)]⟩
]

def tree : Tree := (.node 3 (.node 11547 (.leaf 21) (.node 44444403 (.node 23088 (.node 2 (.leaf 6) (.node 7698 (.node 6 (.leaf 16) (.node 23094 (.node 3849 (.leaf 19) (.node 1 (.node 5772 (.leaf 1) (.node 14818650 (.node 3850 (.leaf 65) (.node 7700 (.node 11550 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 92352 (.node 6 (.leaf 26) (.node 46176 (.node 4 (.leaf 15) (.node 23094 (.node 15396 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 184704 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 369408 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 738816 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1477632 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2955264 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5910528 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11821056 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23642112 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5772 (.leaf 1) (.node 3849 (.leaf 5) (.node 7696 (.node 2 (.leaf 0) (.node 14818650 (.node 7698 (.node 3850 (.leaf 65) (.node 7700 (.node 11550 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 46176 (.leaf 15) (.node 15396 (.leaf 25) (.node 6 (.node 23094 (.leaf 28) (.node 12 (.node 16 (.node 184704 (.leaf 31) (.node 24 (.node 32 (.node 369408 (.leaf 35) (.node 48 (.node 64 (.node 738816 (.leaf 39) (.node 96 (.node 128 (.node 1477632 (.leaf 43) (.node 192 (.node 256 (.node 2955264 (.leaf 47) (.node 384 (.node 512 (.node 5910528 (.leaf 51) (.node 768 (.node 1024 (.node 11821056 (.leaf 55) (.node 1536 (.node 2048 (.node 23642112 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3849 (.node 44432856 (.leaf 17) (.node 2 (.node 14818650 (.leaf 10) (.node 7698 (.leaf 14) (.node 3850 (.node 7700 (.leaf 11) (.node 11550 (.leaf 12) (.node 29637300 (.node 3848 (.leaf 8) (.node 3852 (.node 29621904 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7696 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 23094 (.node 15396 (.node 6 (.leaf 28) (.node 46176 (.node 1 (.node 5772 (.leaf 1) (.node 3849 (.leaf 5) (.node 7696 (.node 2 (.leaf 0) (.node 14818650 (.node 7698 (.node 3850 (.leaf 65) (.node 7700 (.node 11550 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3849 (.node 7698 (.leaf 19) (.node 2 (.node 14818650 (.leaf 10) (.node 3850 (.node 7700 (.leaf 11) (.node 11550 (.leaf 12) (.node 12 (.node 44432856 (.leaf 17) (.node 29637300 (.node 3848 (.leaf 8) (.node 3852 (.node 29621904 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 46176 (.node 4 (.leaf 15) (.node 23094 (.node 15396 (.node 6 (.leaf 28) (.node 92352 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 184704 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 369408 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 738816 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1477632 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2955264 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5910528 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11821056 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23642112 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5772 (.leaf 1) (.node 3849 (.leaf 5) (.node 7696 (.node 2 (.leaf 0) (.node 14818650 (.node 7698 (.node 3850 (.leaf 65) (.node 7700 (.node 11550 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11547 (.node 44444403 (.leaf 69) (.node 23088 (.node 8 (.node 46176 (.leaf 30) (.node 4 (.node 23094 (.leaf 24) (.node 15396 (.leaf 25) (.node 6 (.node 92352 (.leaf 26) (.node 12 (.node 16 (.node 184704 (.leaf 31) (.node 24 (.node 32 (.node 369408 (.leaf 35) (.node 48 (.node 64 (.node 738816 (.leaf 39) (.node 96 (.node 128 (.node 1477632 (.leaf 43) (.node 192 (.node 256 (.node 2955264 (.leaf 47) (.node 384 (.node 512 (.node 5910528 (.leaf 51) (.node 768 (.node 1024 (.node 11821056 (.leaf 55) (.node 1536 (.node 2048 (.node 23642112 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5772 (.node 3849 (.node 7696 (.leaf 23) (.node 2 (.node 14818650 (.leaf 10) (.node 7698 (.leaf 14) (.node 3850 (.node 7700 (.leaf 11) (.node 11550 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 92352 (.node 4 (.node 23094 (.leaf 24) (.node 15396 (.leaf 25) (.node 6 (.node 46176 (.leaf 22) (.node 1 (.node 3849 (.leaf 5) (.node 7698 (.node 2 (.leaf 14) (.node 14818650 (.node 3850 (.leaf 65) (.node 7700 (.node 11550 (.node 12 (.leaf 2) (.node 44432856 (.node 29637300 (.leaf 68) (.node 3848 (.node 3852 (.leaf 4) (.node 29621904 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5772 (.node 3849 (.node 7696 (.leaf 23) (.node 2 (.node 14818650 (.leaf 10) (.node 7698 (.leaf 14) (.node 3850 (.node 7700 (.leaf 11) (.node 11550 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 46176 (.node 15396 (.node 6 (.leaf 27) (.node 23094 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 184704 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 369408 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 738816 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1477632 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2955264 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5910528 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11821056 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23642112 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3849 (.leaf 5) (.node 44432856 (.node 2 (.node 7696 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 14818650 (.node 7698 (.node 3850 (.leaf 65) (.node 7700 (.node 11550 (.node 29637300 (.leaf 68) (.node 3848 (.node 3852 (.leaf 4) (.node 29621904 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 46176 (.leaf 27) (.node 4 (.node 23094 (.leaf 24) (.node 15396 (.leaf 25) (.node 12 (.node 16 (.node 184704 (.leaf 31) (.node 24 (.node 32 (.node 369408 (.leaf 35) (.node 48 (.node 64 (.node 738816 (.leaf 39) (.node 96 (.node 128 (.node 1477632 (.leaf 43) (.node 192 (.node 256 (.node 2955264 (.leaf 47) (.node 384 (.node 512 (.node 5910528 (.leaf 51) (.node 768 (.node 1024 (.node 11821056 (.leaf 55) (.node 1536 (.node 2048 (.node 23642112 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5772 (.node 3849 (.node 7696 (.leaf 23) (.node 2 (.node 14818650 (.leaf 10) (.node 7698 (.leaf 14) (.node 3850 (.node 7700 (.leaf 11) (.node 11550 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7698 (.leaf 14) (.node 6 (.node 23094 (.leaf 28) (.node 3849 (.node 1 (.leaf 5) (.node 5772 (.node 14818650 (.leaf 10) (.node 3850 (.node 7700 (.leaf 11) (.node 11550 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3849 44444403 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3849) = 44444403 -/
theorem f2 (N : ℕ) : Forces 3849 N ↔ 44444403 ≤ N := by
  have := iff_of_upper 3849 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3849
