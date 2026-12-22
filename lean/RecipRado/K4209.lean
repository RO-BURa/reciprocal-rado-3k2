import RecipRado.Lower

/-! Certificate for k = 4209: every 2-colouring of [1, 53147043] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K4209

def cls : List Iden := [
  ⟨1, 8416, [(1, 2), (4208, 8416)]⟩,
  ⟨1, 6312, [(1, 3), (4208, 6312)]⟩,
  ⟨1, 25260, [(7, 12), (2121, 8420), (2081, 12630)]⟩,
  ⟨1, 8192, [(3983, 4096), (226, 8192)]⟩,
  ⟨1, 4431024, [(3156, 4208), (1053, 4212)]⟩,
  ⟨1, 4209, [(4209, 4209)]⟩,
  ⟨2, 25248, [(1, 3), (4208, 25248)]⟩,
  ⟨2, 4848768, [(864, 3456), (2592, 12627), (753, 16836)]⟩,
  ⟨2, 37282648560, [(1052, 4208), (1052, 4209), (2105, 35439780)]⟩,
  ⟨2, 12433453344, [(1052, 4209), (1053, 4212), (2104, 35422944)]⟩,
  ⟨2, 17719890, [(2104, 4209), (2105, 17719890)]⟩,
  ⟨2, 8420, [(1, 4210), (4208, 8420)]⟩,
  ⟨2, 12630, [(1053, 4210), (3156, 12630)]⟩,
  ⟨2, 9697536, [(2688, 6912), (1049, 12627), (472, 16836)]⟩,
  ⟨2, 8418, [(4209, 8418)]⟩,
  ⟨3, 50496, [(1, 4), (4208, 50496)]⟩,
  ⟨3, 25248, [(1, 6), (4208, 25248)]⟩,
  ⟨3, 53134416, [(1, 12), (1052, 4209), (3156, 53134416)]⟩,
  ⟨3, 13605643008, [(200, 3456), (1091, 4209), (112, 6912), (2806, 53147043)]⟩,
  ⟨3, 25254, [(1, 4209), (2102, 8418), (2106, 25254)]⟩,
  ⟨3, 25260, [(2, 8420), (4207, 12630)]⟩,
  ⟨3, 12627, [(4209, 12627)]⟩,
  ⟨4, 50496, [(1, 6), (4208, 50496)]⟩,
  ⟨4, 25248, [(1, 6312), (1050, 8416), (3158, 25248)]⟩,
  ⟨4, 106268832, [(2104, 12627), (2104, 25248), (1, 25254)]⟩,
  ⟨4, 16836, [(4209, 16836)]⟩,
  ⟨6, 100992, [(1, 8), (4208, 100992)]⟩,
  ⟨6, 50496, [(4207, 25248), (2, 50496)]⟩,
  ⟨6, 25254, [(4209, 25254)]⟩,
  ⟨8, 100992, [(1, 12), (4208, 100992)]⟩,
  ⟨8, 50496, [(2103, 25248), (2106, 50496)]⟩,
  ⟨12, 201984, [(1, 16), (4208, 201984)]⟩,
  ⟨12, 100992, [(4207, 50496), (2, 100992)]⟩,
  ⟨16, 201984, [(1, 24), (4208, 201984)]⟩,
  ⟨16, 100992, [(2103, 50496), (2106, 100992)]⟩,
  ⟨24, 403968, [(1, 32), (4208, 403968)]⟩,
  ⟨24, 201984, [(4207, 100992), (2, 201984)]⟩,
  ⟨32, 403968, [(1, 48), (4208, 403968)]⟩,
  ⟨32, 201984, [(2103, 100992), (2106, 201984)]⟩,
  ⟨48, 807936, [(1, 64), (4208, 807936)]⟩,
  ⟨48, 403968, [(4207, 201984), (2, 403968)]⟩,
  ⟨64, 807936, [(1, 96), (4208, 807936)]⟩,
  ⟨64, 403968, [(2103, 201984), (2106, 403968)]⟩,
  ⟨96, 1615872, [(1, 128), (4208, 1615872)]⟩,
  ⟨96, 807936, [(4207, 403968), (2, 807936)]⟩,
  ⟨128, 1615872, [(1, 192), (4208, 1615872)]⟩,
  ⟨128, 807936, [(2103, 403968), (2106, 807936)]⟩,
  ⟨192, 3231744, [(1, 256), (4208, 3231744)]⟩,
  ⟨192, 1615872, [(4207, 807936), (2, 1615872)]⟩,
  ⟨256, 3231744, [(1, 384), (4208, 3231744)]⟩,
  ⟨256, 1615872, [(2103, 807936), (2106, 1615872)]⟩,
  ⟨384, 6463488, [(1, 512), (4208, 6463488)]⟩,
  ⟨384, 3231744, [(4207, 1615872), (2, 3231744)]⟩,
  ⟨512, 6463488, [(1, 768), (4208, 6463488)]⟩,
  ⟨512, 3231744, [(2103, 1615872), (2106, 3231744)]⟩,
  ⟨768, 12926976, [(1, 1024), (4208, 12926976)]⟩,
  ⟨768, 6463488, [(4207, 3231744), (2, 6463488)]⟩,
  ⟨1024, 12926976, [(1, 1536), (4208, 12926976)]⟩,
  ⟨1024, 6463488, [(2103, 3231744), (2106, 6463488)]⟩,
  ⟨1536, 25853952, [(1, 2048), (4208, 25853952)]⟩,
  ⟨1536, 12926976, [(4207, 6463488), (2, 12926976)]⟩,
  ⟨2048, 25853952, [(1, 3072), (4208, 25853952)]⟩,
  ⟨2048, 12926976, [(2103, 6463488), (2106, 12926976)]⟩,
  ⟨3072, 51707904, [(1, 4096), (4208, 51707904)]⟩,
  ⟨3072, 25853952, [(4207, 12926976), (2, 25853952)]⟩,
  ⟨3456, 14546304, [(4209, 14546304)]⟩,
  ⟨4096, 25853952, [(2103, 12926976), (2106, 25853952)]⟩,
  ⟨4208, 106268832, [(4, 25248), (8, 35422944), (4197, 53134416)]⟩,
  ⟨4210, 17719890, [(4209, 17719890)]⟩,
  ⟨6144, 51707904, [(4207, 25853952), (2, 51707904)]⟩,
  ⟨6912, 29092608, [(4209, 29092608)]⟩,
  ⟨8192, 51707904, [(2103, 25853952), (2106, 51707904)]⟩,
  ⟨8418, 35439780, [(1, 17719890), (4208, 35439780)]⟩,
  ⟨12627, 53147043, [(4209, 53147043)]⟩
]

def tree : Tree := (.node 3 (.node 12627 (.leaf 21) (.node 53147043 (.node 25248 (.node 2 (.leaf 6) (.node 8418 (.node 6 (.leaf 16) (.node 25254 (.node 4209 (.leaf 19) (.node 1 (.node 6312 (.leaf 1) (.node 17719890 (.node 4210 (.leaf 68) (.node 8420 (.node 12630 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 100992 (.node 6 (.leaf 26) (.node 50496 (.node 4 (.leaf 15) (.node 25254 (.node 16836 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 201984 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 403968 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 807936 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1615872 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3231744 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6463488 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12926976 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 25853952 (.node 3072 (.leaf 64) (.node 4096 (.leaf 66) (.node 51707904 (.node 6144 (.leaf 69) (.node 8192 (.leaf 71) (.node 1 (.node 6312 (.leaf 1) (.node 4209 (.leaf 5) (.node 8416 (.node 2 (.leaf 0) (.node 17719890 (.node 8418 (.node 4210 (.leaf 68) (.node 8420 (.node 12630 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 63)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 50496 (.leaf 15) (.node 16836 (.leaf 25) (.node 6 (.node 25254 (.leaf 28) (.node 12 (.node 16 (.node 201984 (.leaf 31) (.node 24 (.node 32 (.node 403968 (.leaf 35) (.node 48 (.node 64 (.node 807936 (.leaf 39) (.node 96 (.node 128 (.node 1615872 (.leaf 43) (.node 192 (.node 256 (.node 3231744 (.leaf 47) (.node 384 (.node 512 (.node 6463488 (.leaf 51) (.node 768 (.node 1024 (.node 12926976 (.leaf 55) (.node 1536 (.node 2048 (.node 25853952 (.leaf 59) (.node 3072 (.node 4096 (.node 51707904 (.leaf 63) (.node 6144 (.node 8192 (.node 1 (.leaf 3) (.node 4209 (.node 53134416 (.leaf 17) (.node 2 (.node 17719890 (.leaf 10) (.node 8418 (.leaf 14) (.node 4210 (.node 8420 (.leaf 11) (.node 12630 (.leaf 12) (.node 35439780 (.node 4208 (.leaf 8) (.node 4212 (.node 35422944 (.leaf 9) (.leaf 67)) (.leaf 4))) (.leaf 72)))) (.leaf 68)))) (.node 8416 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 71)) (.leaf 69))) (.leaf 66)) (.leaf 64))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 25254 (.node 16836 (.node 6 (.leaf 28) (.node 50496 (.node 1 (.node 6312 (.leaf 1) (.node 4209 (.leaf 5) (.node 8416 (.node 2 (.leaf 0) (.node 17719890 (.node 8418 (.node 4210 (.leaf 68) (.node 8420 (.node 12630 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 4209 (.node 8418 (.leaf 19) (.node 2 (.node 17719890 (.leaf 10) (.node 4210 (.node 8420 (.leaf 11) (.node 12630 (.leaf 12) (.node 12 (.node 53134416 (.leaf 17) (.node 35439780 (.node 4208 (.leaf 8) (.node 4212 (.node 35422944 (.leaf 9) (.leaf 67)) (.leaf 4))) (.leaf 72))) (.leaf 2)))) (.leaf 68))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 50496 (.node 4 (.leaf 15) (.node 25254 (.node 16836 (.node 6 (.leaf 28) (.node 100992 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 201984 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 403968 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 807936 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1615872 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3231744 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6463488 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12926976 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 25853952 (.node 3072 (.leaf 64) (.node 4096 (.leaf 66) (.node 51707904 (.node 6144 (.leaf 69) (.node 8192 (.leaf 71) (.node 1 (.node 6312 (.leaf 1) (.node 4209 (.leaf 5) (.node 8416 (.node 2 (.leaf 0) (.node 17719890 (.node 8418 (.node 4210 (.leaf 68) (.node 8420 (.node 12630 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 63)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 73))) (.node 12627 (.node 53147043 (.leaf 73) (.node 25248 (.node 8 (.node 50496 (.leaf 30) (.node 4 (.node 25254 (.leaf 24) (.node 16836 (.leaf 25) (.node 6 (.node 100992 (.leaf 26) (.node 12 (.node 16 (.node 201984 (.leaf 31) (.node 24 (.node 32 (.node 403968 (.leaf 35) (.node 48 (.node 64 (.node 807936 (.leaf 39) (.node 96 (.node 128 (.node 1615872 (.leaf 43) (.node 192 (.node 256 (.node 3231744 (.leaf 47) (.node 384 (.node 512 (.node 6463488 (.leaf 51) (.node 768 (.node 1024 (.node 12926976 (.leaf 55) (.node 1536 (.node 2048 (.node 25853952 (.leaf 59) (.node 3072 (.node 4096 (.node 51707904 (.leaf 63) (.node 6144 (.node 8192 (.node 1 (.leaf 3) (.node 6312 (.node 4209 (.node 8416 (.leaf 23) (.node 2 (.node 17719890 (.leaf 10) (.node 8418 (.leaf 14) (.node 4210 (.node 8420 (.leaf 11) (.node 12630 (.leaf 12) (.leaf 20))) (.leaf 68)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 71)) (.leaf 69))) (.leaf 66)) (.leaf 64))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 100992 (.node 4 (.node 25254 (.leaf 24) (.node 16836 (.leaf 25) (.node 6 (.node 50496 (.leaf 22) (.node 1 (.node 4209 (.leaf 5) (.node 8418 (.node 2 (.leaf 14) (.node 17719890 (.node 4210 (.leaf 68) (.node 8420 (.node 12630 (.node 12 (.leaf 2) (.node 53134416 (.node 35439780 (.leaf 72) (.node 4208 (.node 4212 (.leaf 4) (.node 35422944 (.leaf 67) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 6312 (.node 4209 (.node 8416 (.leaf 23) (.node 2 (.node 17719890 (.leaf 10) (.node 8418 (.leaf 14) (.node 4210 (.node 8420 (.leaf 11) (.node 12630 (.leaf 12) (.leaf 20))) (.leaf 68)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 50496 (.node 16836 (.node 6 (.leaf 27) (.node 25254 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 201984 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 403968 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 807936 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1615872 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3231744 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6463488 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12926976 (.node 1536 (.leaf 60) (.node 2048 (.leaf 62) (.node 25853952 (.node 3072 (.leaf 64) (.node 4096 (.leaf 66) (.node 51707904 (.node 6144 (.leaf 69) (.node 8192 (.leaf 71) (.node 1 (.node 4209 (.leaf 5) (.node 53134416 (.node 2 (.node 8416 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 17719890 (.node 8418 (.node 4210 (.leaf 68) (.node 8420 (.node 12630 (.node 35439780 (.leaf 72) (.node 4208 (.node 4212 (.leaf 4) (.node 35422944 (.leaf 67) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 63)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 50496 (.leaf 27) (.node 4 (.node 25254 (.leaf 24) (.node 16836 (.leaf 25) (.node 12 (.node 16 (.node 201984 (.leaf 31) (.node 24 (.node 32 (.node 403968 (.leaf 35) (.node 48 (.node 64 (.node 807936 (.leaf 39) (.node 96 (.node 128 (.node 1615872 (.leaf 43) (.node 192 (.node 256 (.node 3231744 (.leaf 47) (.node 384 (.node 512 (.node 6463488 (.leaf 51) (.node 768 (.node 1024 (.node 12926976 (.leaf 55) (.node 1536 (.node 2048 (.node 25853952 (.leaf 59) (.node 3072 (.node 4096 (.node 51707904 (.leaf 63) (.node 6144 (.node 8192 (.node 1 (.leaf 3) (.node 6312 (.node 4209 (.node 8416 (.leaf 23) (.node 2 (.node 17719890 (.leaf 10) (.node 8418 (.leaf 14) (.node 4210 (.node 8420 (.leaf 11) (.node 12630 (.leaf 12) (.leaf 20))) (.leaf 68)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 71)) (.leaf 69))) (.leaf 66)) (.leaf 64))) (.leaf 62)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 8418 (.leaf 14) (.node 6 (.node 25254 (.leaf 28) (.node 4209 (.node 1 (.leaf 5) (.node 6312 (.node 17719890 (.leaf 10) (.node 4210 (.node 8420 (.leaf 11) (.node 12630 (.leaf 12) (.leaf 20))) (.leaf 68))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 4209 53147043 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(4209) = 53147043 -/
theorem f2 (N : ℕ) : Forces 4209 N ↔ 53147043 ≤ N := by
  have := iff_of_upper 4209 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K4209
