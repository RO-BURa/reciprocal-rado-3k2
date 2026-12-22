import RecipRado.Lower

/-! Certificate for k = 3585: every 2-colouring of [1, 38556675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3585

def cls : List Iden := [
  ⟨1, 7168, [(1, 2), (3584, 7168)]⟩,
  ⟨1, 5376, [(1, 3), (3584, 5376)]⟩,
  ⟨1, 21516, [(7, 12), (1809, 7172), (1769, 10758)]⟩,
  ⟨1, 4096, [(511, 2048), (3074, 4096)]⟩,
  ⟨1, 3214848, [(2688, 3584), (897, 3588)]⟩,
  ⟨1, 3585, [(3585, 3585)]⟩,
  ⟨2, 21504, [(1, 3), (3584, 21504)]⟩,
  ⟨2, 4129920, [(864, 3456), (2592, 10755), (129, 14340)]⟩,
  ⟨2, 23037611520, [(896, 3584), (896, 3585), (1793, 25711620)]⟩,
  ⟨2, 7683486720, [(896, 3585), (897, 3588), (1792, 25697280)]⟩,
  ⟨2, 12855810, [(1792, 3585), (1793, 12855810)]⟩,
  ⟨2, 7172, [(1, 3586), (3584, 7172)]⟩,
  ⟨2, 10758, [(897, 3586), (2688, 10758)]⟩,
  ⟨2, 8259840, [(3264, 6912), (232, 10755), (89, 14340)]⟩,
  ⟨2, 7170, [(3585, 7170)]⟩,
  ⟨3, 43008, [(1, 4), (3584, 43008)]⟩,
  ⟨3, 21504, [(1, 6), (3584, 21504)]⟩,
  ⟨3, 38545920, [(1, 12), (896, 3585), (2688, 38545920)]⟩,
  ⟨3, 9870508800, [(123, 3456), (1062, 3585), (10, 6912), (2390, 38556675)]⟩,
  ⟨3, 21510, [(1, 3585), (1790, 7170), (1794, 21510)]⟩,
  ⟨3, 21516, [(2, 7172), (3583, 10758)]⟩,
  ⟨3, 10755, [(3585, 10755)]⟩,
  ⟨4, 43008, [(1, 6), (3584, 43008)]⟩,
  ⟨4, 21504, [(1, 5376), (894, 7168), (2690, 21504)]⟩,
  ⟨4, 77091840, [(1792, 10755), (1792, 21504), (1, 21510)]⟩,
  ⟨4, 14340, [(3585, 14340)]⟩,
  ⟨6, 86016, [(1, 8), (3584, 86016)]⟩,
  ⟨6, 43008, [(3583, 21504), (2, 43008)]⟩,
  ⟨6, 21510, [(3585, 21510)]⟩,
  ⟨8, 86016, [(1, 12), (3584, 86016)]⟩,
  ⟨8, 43008, [(1791, 21504), (1794, 43008)]⟩,
  ⟨12, 172032, [(1, 16), (3584, 172032)]⟩,
  ⟨12, 86016, [(3583, 43008), (2, 86016)]⟩,
  ⟨16, 172032, [(1, 24), (3584, 172032)]⟩,
  ⟨16, 86016, [(1791, 43008), (1794, 86016)]⟩,
  ⟨24, 344064, [(1, 32), (3584, 344064)]⟩,
  ⟨24, 172032, [(3583, 86016), (2, 172032)]⟩,
  ⟨32, 344064, [(1, 48), (3584, 344064)]⟩,
  ⟨32, 172032, [(1791, 86016), (1794, 172032)]⟩,
  ⟨48, 688128, [(1, 64), (3584, 688128)]⟩,
  ⟨48, 344064, [(3583, 172032), (2, 344064)]⟩,
  ⟨64, 688128, [(1, 96), (3584, 688128)]⟩,
  ⟨64, 344064, [(1791, 172032), (1794, 344064)]⟩,
  ⟨96, 1376256, [(1, 128), (3584, 1376256)]⟩,
  ⟨96, 688128, [(3583, 344064), (2, 688128)]⟩,
  ⟨128, 1376256, [(1, 192), (3584, 1376256)]⟩,
  ⟨128, 688128, [(1791, 344064), (1794, 688128)]⟩,
  ⟨192, 2752512, [(1, 256), (3584, 2752512)]⟩,
  ⟨192, 1376256, [(3583, 688128), (2, 1376256)]⟩,
  ⟨256, 2752512, [(1, 384), (3584, 2752512)]⟩,
  ⟨256, 1376256, [(1791, 688128), (1794, 1376256)]⟩,
  ⟨384, 5505024, [(1, 512), (3584, 5505024)]⟩,
  ⟨384, 2752512, [(3583, 1376256), (2, 2752512)]⟩,
  ⟨512, 5505024, [(1, 768), (3584, 5505024)]⟩,
  ⟨512, 2752512, [(1791, 1376256), (1794, 2752512)]⟩,
  ⟨768, 11010048, [(1, 1024), (3584, 11010048)]⟩,
  ⟨768, 5505024, [(3583, 2752512), (2, 5505024)]⟩,
  ⟨1024, 11010048, [(1, 1536), (3584, 11010048)]⟩,
  ⟨1024, 5505024, [(1791, 2752512), (1794, 5505024)]⟩,
  ⟨1536, 22020096, [(1, 2048), (3584, 22020096)]⟩,
  ⟨1536, 11010048, [(3583, 5505024), (2, 11010048)]⟩,
  ⟨2048, 11010048, [(1791, 5505024), (1794, 11010048)]⟩,
  ⟨3072, 22020096, [(3583, 11010048), (2, 22020096)]⟩,
  ⟨3456, 12389760, [(3585, 12389760)]⟩,
  ⟨3584, 77091840, [(4, 21504), (8, 25697280), (3573, 38545920)]⟩,
  ⟨3586, 12855810, [(3585, 12855810)]⟩,
  ⟨4096, 22020096, [(1791, 11010048), (1794, 22020096)]⟩,
  ⟨6912, 24779520, [(3585, 24779520)]⟩,
  ⟨7170, 25711620, [(1, 12855810), (3584, 25711620)]⟩,
  ⟨10755, 38556675, [(3585, 38556675)]⟩
]

def tree : Tree := (.node 3 (.node 10755 (.leaf 21) (.node 38556675 (.node 21504 (.node 2 (.leaf 6) (.node 7170 (.node 6 (.leaf 16) (.node 21510 (.node 3585 (.leaf 19) (.node 1 (.node 5376 (.leaf 1) (.node 12855810 (.node 3586 (.leaf 65) (.node 7172 (.node 10758 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 86016 (.node 6 (.leaf 26) (.node 43008 (.node 4 (.leaf 15) (.node 21510 (.node 14340 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 172032 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 344064 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 688128 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1376256 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2752512 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5505024 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11010048 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22020096 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5376 (.leaf 1) (.node 3585 (.leaf 5) (.node 7168 (.node 2 (.leaf 0) (.node 12855810 (.node 7170 (.node 3586 (.leaf 65) (.node 7172 (.node 10758 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 43008 (.leaf 15) (.node 14340 (.leaf 25) (.node 6 (.node 21510 (.leaf 28) (.node 12 (.node 16 (.node 172032 (.leaf 31) (.node 24 (.node 32 (.node 344064 (.leaf 35) (.node 48 (.node 64 (.node 688128 (.leaf 39) (.node 96 (.node 128 (.node 1376256 (.leaf 43) (.node 192 (.node 256 (.node 2752512 (.leaf 47) (.node 384 (.node 512 (.node 5505024 (.leaf 51) (.node 768 (.node 1024 (.node 11010048 (.leaf 55) (.node 1536 (.node 2048 (.node 22020096 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3585 (.node 38545920 (.leaf 17) (.node 2 (.node 12855810 (.leaf 10) (.node 7170 (.leaf 14) (.node 3586 (.node 7172 (.leaf 11) (.node 10758 (.leaf 12) (.node 25711620 (.node 3584 (.leaf 8) (.node 3588 (.node 25697280 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7168 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 21510 (.node 14340 (.node 6 (.leaf 28) (.node 43008 (.node 1 (.node 5376 (.leaf 1) (.node 3585 (.leaf 5) (.node 7168 (.node 2 (.leaf 0) (.node 12855810 (.node 7170 (.node 3586 (.leaf 65) (.node 7172 (.node 10758 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3585 (.node 7170 (.leaf 19) (.node 2 (.node 12855810 (.leaf 10) (.node 3586 (.node 7172 (.leaf 11) (.node 10758 (.leaf 12) (.node 12 (.node 38545920 (.leaf 17) (.node 25711620 (.node 3584 (.leaf 8) (.node 3588 (.node 25697280 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 43008 (.node 4 (.leaf 15) (.node 21510 (.node 14340 (.node 6 (.leaf 28) (.node 86016 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 172032 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 344064 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 688128 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1376256 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2752512 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5505024 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11010048 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22020096 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5376 (.leaf 1) (.node 3585 (.leaf 5) (.node 7168 (.node 2 (.leaf 0) (.node 12855810 (.node 7170 (.node 3586 (.leaf 65) (.node 7172 (.node 10758 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 10755 (.node 38556675 (.leaf 69) (.node 21504 (.node 8 (.node 43008 (.leaf 30) (.node 4 (.node 21510 (.leaf 24) (.node 14340 (.leaf 25) (.node 6 (.node 86016 (.leaf 26) (.node 12 (.node 16 (.node 172032 (.leaf 31) (.node 24 (.node 32 (.node 344064 (.leaf 35) (.node 48 (.node 64 (.node 688128 (.leaf 39) (.node 96 (.node 128 (.node 1376256 (.leaf 43) (.node 192 (.node 256 (.node 2752512 (.leaf 47) (.node 384 (.node 512 (.node 5505024 (.leaf 51) (.node 768 (.node 1024 (.node 11010048 (.leaf 55) (.node 1536 (.node 2048 (.node 22020096 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5376 (.node 3585 (.node 7168 (.leaf 23) (.node 2 (.node 12855810 (.leaf 10) (.node 7170 (.leaf 14) (.node 3586 (.node 7172 (.leaf 11) (.node 10758 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 86016 (.node 4 (.node 21510 (.leaf 24) (.node 14340 (.leaf 25) (.node 6 (.node 43008 (.leaf 22) (.node 1 (.node 3585 (.leaf 5) (.node 7170 (.node 2 (.leaf 14) (.node 12855810 (.node 3586 (.leaf 65) (.node 7172 (.node 10758 (.node 12 (.leaf 2) (.node 38545920 (.node 25711620 (.leaf 68) (.node 3584 (.node 3588 (.leaf 4) (.node 25697280 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5376 (.node 3585 (.node 7168 (.leaf 23) (.node 2 (.node 12855810 (.leaf 10) (.node 7170 (.leaf 14) (.node 3586 (.node 7172 (.leaf 11) (.node 10758 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 43008 (.node 14340 (.node 6 (.leaf 27) (.node 21510 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 172032 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 344064 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 688128 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1376256 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2752512 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5505024 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11010048 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22020096 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3585 (.leaf 5) (.node 38545920 (.node 2 (.node 7168 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 12855810 (.node 7170 (.node 3586 (.leaf 65) (.node 7172 (.node 10758 (.node 25711620 (.leaf 68) (.node 3584 (.node 3588 (.leaf 4) (.node 25697280 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 43008 (.leaf 27) (.node 4 (.node 21510 (.leaf 24) (.node 14340 (.leaf 25) (.node 12 (.node 16 (.node 172032 (.leaf 31) (.node 24 (.node 32 (.node 344064 (.leaf 35) (.node 48 (.node 64 (.node 688128 (.leaf 39) (.node 96 (.node 128 (.node 1376256 (.leaf 43) (.node 192 (.node 256 (.node 2752512 (.leaf 47) (.node 384 (.node 512 (.node 5505024 (.leaf 51) (.node 768 (.node 1024 (.node 11010048 (.leaf 55) (.node 1536 (.node 2048 (.node 22020096 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5376 (.node 3585 (.node 7168 (.leaf 23) (.node 2 (.node 12855810 (.leaf 10) (.node 7170 (.leaf 14) (.node 3586 (.node 7172 (.leaf 11) (.node 10758 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7170 (.leaf 14) (.node 6 (.node 21510 (.leaf 28) (.node 3585 (.node 1 (.leaf 5) (.node 5376 (.node 12855810 (.leaf 10) (.node 3586 (.node 7172 (.leaf 11) (.node 10758 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3585 38556675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3585) = 38556675 -/
theorem f2 (N : ℕ) : Forces 3585 N ↔ 38556675 ≤ N := by
  have := iff_of_upper 3585 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3585
