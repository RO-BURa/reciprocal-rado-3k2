import RecipRado.Lower

/-! Certificate for k = 3909: every 2-colouring of [1, 45840843] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3909

def cls : List Iden := [
  ⟨1, 7816, [(1, 2), (3908, 7816)]⟩,
  ⟨1, 5862, [(1, 3), (3908, 5862)]⟩,
  ⟨1, 23460, [(7, 12), (1971, 7820), (1931, 11730)]⟩,
  ⟨1, 4096, [(187, 2048), (3722, 4096)]⟩,
  ⟨1, 3822024, [(2931, 3908), (978, 3912)]⟩,
  ⟨1, 3909, [(3909, 3909)]⟩,
  ⟨2, 23448, [(1, 3), (3908, 23448)]⟩,
  ⟨2, 4503168, [(864, 3456), (2592, 11727), (453, 15636)]⟩,
  ⟨2, 29865307260, [(977, 3908), (977, 3909), (1955, 30568380)]⟩,
  ⟨2, 4980097272, [(977, 3909), (978, 3912), (1954, 30552744)]⟩,
  ⟨2, 15284190, [(1954, 3909), (1955, 15284190)]⟩,
  ⟨2, 7820, [(1, 3910), (3908, 7820)]⟩,
  ⟨2, 11730, [(978, 3910), (2931, 11730)]⟩,
  ⟨2, 9006336, [(2880, 6912), (822, 11727), (207, 15636)]⟩,
  ⟨2, 7818, [(3909, 7818)]⟩,
  ⟨3, 46896, [(1, 4), (3908, 46896)]⟩,
  ⟨3, 23448, [(1, 6), (3908, 23448)]⟩,
  ⟨3, 45829116, [(1, 12), (977, 3909), (2931, 45829116)]⟩,
  ⟨3, 11735255808, [(111, 3456), (1158, 3909), (34, 6912), (2606, 45840843)]⟩,
  ⟨3, 23454, [(1, 3909), (1952, 7818), (1956, 23454)]⟩,
  ⟨3, 23460, [(2, 7820), (3907, 11730)]⟩,
  ⟨3, 11727, [(3909, 11727)]⟩,
  ⟨4, 46896, [(1, 6), (3908, 46896)]⟩,
  ⟨4, 23448, [(1, 5862), (975, 7816), (2933, 23448)]⟩,
  ⟨4, 91658232, [(1954, 11727), (1954, 23448), (1, 23454)]⟩,
  ⟨4, 15636, [(3909, 15636)]⟩,
  ⟨6, 93792, [(1, 8), (3908, 93792)]⟩,
  ⟨6, 46896, [(3907, 23448), (2, 46896)]⟩,
  ⟨6, 23454, [(3909, 23454)]⟩,
  ⟨8, 93792, [(1, 12), (3908, 93792)]⟩,
  ⟨8, 46896, [(1953, 23448), (1956, 46896)]⟩,
  ⟨12, 187584, [(1, 16), (3908, 187584)]⟩,
  ⟨12, 93792, [(3907, 46896), (2, 93792)]⟩,
  ⟨16, 187584, [(1, 24), (3908, 187584)]⟩,
  ⟨16, 93792, [(1953, 46896), (1956, 93792)]⟩,
  ⟨24, 375168, [(1, 32), (3908, 375168)]⟩,
  ⟨24, 187584, [(3907, 93792), (2, 187584)]⟩,
  ⟨32, 375168, [(1, 48), (3908, 375168)]⟩,
  ⟨32, 187584, [(1953, 93792), (1956, 187584)]⟩,
  ⟨48, 750336, [(1, 64), (3908, 750336)]⟩,
  ⟨48, 375168, [(3907, 187584), (2, 375168)]⟩,
  ⟨64, 750336, [(1, 96), (3908, 750336)]⟩,
  ⟨64, 375168, [(1953, 187584), (1956, 375168)]⟩,
  ⟨96, 1500672, [(1, 128), (3908, 1500672)]⟩,
  ⟨96, 750336, [(3907, 375168), (2, 750336)]⟩,
  ⟨128, 1500672, [(1, 192), (3908, 1500672)]⟩,
  ⟨128, 750336, [(1953, 375168), (1956, 750336)]⟩,
  ⟨192, 3001344, [(1, 256), (3908, 3001344)]⟩,
  ⟨192, 1500672, [(3907, 750336), (2, 1500672)]⟩,
  ⟨256, 3001344, [(1, 384), (3908, 3001344)]⟩,
  ⟨256, 1500672, [(1953, 750336), (1956, 1500672)]⟩,
  ⟨384, 6002688, [(1, 512), (3908, 6002688)]⟩,
  ⟨384, 3001344, [(3907, 1500672), (2, 3001344)]⟩,
  ⟨512, 6002688, [(1, 768), (3908, 6002688)]⟩,
  ⟨512, 3001344, [(1953, 1500672), (1956, 3001344)]⟩,
  ⟨768, 12005376, [(1, 1024), (3908, 12005376)]⟩,
  ⟨768, 6002688, [(3907, 3001344), (2, 6002688)]⟩,
  ⟨1024, 12005376, [(1, 1536), (3908, 12005376)]⟩,
  ⟨1024, 6002688, [(1953, 3001344), (1956, 6002688)]⟩,
  ⟨1536, 24010752, [(1, 2048), (3908, 24010752)]⟩,
  ⟨1536, 12005376, [(3907, 6002688), (2, 12005376)]⟩,
  ⟨2048, 12005376, [(1953, 6002688), (1956, 12005376)]⟩,
  ⟨3072, 24010752, [(3907, 12005376), (2, 24010752)]⟩,
  ⟨3456, 13509504, [(3909, 13509504)]⟩,
  ⟨3908, 91658232, [(4, 23448), (8, 30552744), (3897, 45829116)]⟩,
  ⟨3910, 15284190, [(3909, 15284190)]⟩,
  ⟨4096, 24010752, [(1953, 12005376), (1956, 24010752)]⟩,
  ⟨6912, 27019008, [(3909, 27019008)]⟩,
  ⟨7818, 30568380, [(1, 15284190), (3908, 30568380)]⟩,
  ⟨11727, 45840843, [(3909, 45840843)]⟩
]

def tree : Tree := (.node 3 (.node 11727 (.leaf 21) (.node 45840843 (.node 23448 (.node 2 (.leaf 6) (.node 7818 (.node 6 (.leaf 16) (.node 23454 (.node 3909 (.leaf 19) (.node 1 (.node 5862 (.leaf 1) (.node 15284190 (.node 3910 (.leaf 65) (.node 7820 (.node 11730 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 93792 (.node 6 (.leaf 26) (.node 46896 (.node 4 (.leaf 15) (.node 23454 (.node 15636 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 187584 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 375168 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 750336 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1500672 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3001344 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6002688 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12005376 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 24010752 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5862 (.leaf 1) (.node 3909 (.leaf 5) (.node 7816 (.node 2 (.leaf 0) (.node 15284190 (.node 7818 (.node 3910 (.leaf 65) (.node 7820 (.node 11730 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 46896 (.leaf 15) (.node 15636 (.leaf 25) (.node 6 (.node 23454 (.leaf 28) (.node 12 (.node 16 (.node 187584 (.leaf 31) (.node 24 (.node 32 (.node 375168 (.leaf 35) (.node 48 (.node 64 (.node 750336 (.leaf 39) (.node 96 (.node 128 (.node 1500672 (.leaf 43) (.node 192 (.node 256 (.node 3001344 (.leaf 47) (.node 384 (.node 512 (.node 6002688 (.leaf 51) (.node 768 (.node 1024 (.node 12005376 (.leaf 55) (.node 1536 (.node 2048 (.node 24010752 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3909 (.node 45829116 (.leaf 17) (.node 2 (.node 15284190 (.leaf 10) (.node 7818 (.leaf 14) (.node 3910 (.node 7820 (.leaf 11) (.node 11730 (.leaf 12) (.node 30568380 (.node 3908 (.leaf 8) (.node 3912 (.node 30552744 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7816 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 23454 (.node 15636 (.node 6 (.leaf 28) (.node 46896 (.node 1 (.node 5862 (.leaf 1) (.node 3909 (.leaf 5) (.node 7816 (.node 2 (.leaf 0) (.node 15284190 (.node 7818 (.node 3910 (.leaf 65) (.node 7820 (.node 11730 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3909 (.node 7818 (.leaf 19) (.node 2 (.node 15284190 (.leaf 10) (.node 3910 (.node 7820 (.leaf 11) (.node 11730 (.leaf 12) (.node 12 (.node 45829116 (.leaf 17) (.node 30568380 (.node 3908 (.leaf 8) (.node 3912 (.node 30552744 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 46896 (.node 4 (.leaf 15) (.node 23454 (.node 15636 (.node 6 (.leaf 28) (.node 93792 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 187584 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 375168 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 750336 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1500672 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3001344 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6002688 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12005376 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 24010752 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5862 (.leaf 1) (.node 3909 (.leaf 5) (.node 7816 (.node 2 (.leaf 0) (.node 15284190 (.node 7818 (.node 3910 (.leaf 65) (.node 7820 (.node 11730 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11727 (.node 45840843 (.leaf 69) (.node 23448 (.node 8 (.node 46896 (.leaf 30) (.node 4 (.node 23454 (.leaf 24) (.node 15636 (.leaf 25) (.node 6 (.node 93792 (.leaf 26) (.node 12 (.node 16 (.node 187584 (.leaf 31) (.node 24 (.node 32 (.node 375168 (.leaf 35) (.node 48 (.node 64 (.node 750336 (.leaf 39) (.node 96 (.node 128 (.node 1500672 (.leaf 43) (.node 192 (.node 256 (.node 3001344 (.leaf 47) (.node 384 (.node 512 (.node 6002688 (.leaf 51) (.node 768 (.node 1024 (.node 12005376 (.leaf 55) (.node 1536 (.node 2048 (.node 24010752 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5862 (.node 3909 (.node 7816 (.leaf 23) (.node 2 (.node 15284190 (.leaf 10) (.node 7818 (.leaf 14) (.node 3910 (.node 7820 (.leaf 11) (.node 11730 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 93792 (.node 4 (.node 23454 (.leaf 24) (.node 15636 (.leaf 25) (.node 6 (.node 46896 (.leaf 22) (.node 1 (.node 3909 (.leaf 5) (.node 7818 (.node 2 (.leaf 14) (.node 15284190 (.node 3910 (.leaf 65) (.node 7820 (.node 11730 (.node 12 (.leaf 2) (.node 45829116 (.node 30568380 (.leaf 68) (.node 3908 (.node 3912 (.leaf 4) (.node 30552744 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5862 (.node 3909 (.node 7816 (.leaf 23) (.node 2 (.node 15284190 (.leaf 10) (.node 7818 (.leaf 14) (.node 3910 (.node 7820 (.leaf 11) (.node 11730 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 46896 (.node 15636 (.node 6 (.leaf 27) (.node 23454 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 187584 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 375168 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 750336 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1500672 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 3001344 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 6002688 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 12005376 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 24010752 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3909 (.leaf 5) (.node 45829116 (.node 2 (.node 7816 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 15284190 (.node 7818 (.node 3910 (.leaf 65) (.node 7820 (.node 11730 (.node 30568380 (.leaf 68) (.node 3908 (.node 3912 (.leaf 4) (.node 30552744 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 46896 (.leaf 27) (.node 4 (.node 23454 (.leaf 24) (.node 15636 (.leaf 25) (.node 12 (.node 16 (.node 187584 (.leaf 31) (.node 24 (.node 32 (.node 375168 (.leaf 35) (.node 48 (.node 64 (.node 750336 (.leaf 39) (.node 96 (.node 128 (.node 1500672 (.leaf 43) (.node 192 (.node 256 (.node 3001344 (.leaf 47) (.node 384 (.node 512 (.node 6002688 (.leaf 51) (.node 768 (.node 1024 (.node 12005376 (.leaf 55) (.node 1536 (.node 2048 (.node 24010752 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5862 (.node 3909 (.node 7816 (.leaf 23) (.node 2 (.node 15284190 (.leaf 10) (.node 7818 (.leaf 14) (.node 3910 (.node 7820 (.leaf 11) (.node 11730 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7818 (.leaf 14) (.node 6 (.node 23454 (.leaf 28) (.node 3909 (.node 1 (.leaf 5) (.node 5862 (.node 15284190 (.leaf 10) (.node 3910 (.node 7820 (.leaf 11) (.node 11730 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3909 45840843 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3909) = 45840843 -/
theorem f2 (N : ℕ) : Forces 3909 N ↔ 45840843 ≤ N := by
  have := iff_of_upper 3909 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3909
