import RecipRado.Lower

/-! Certificate for k = 3633: every 2-colouring of [1, 39596067] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3633

def cls : List Iden := [
  ⟨1, 7264, [(1, 2), (3632, 7264)]⟩,
  ⟨1, 5448, [(1, 3), (3632, 5448)]⟩,
  ⟨1, 21804, [(7, 12), (1833, 7268), (1793, 10902)]⟩,
  ⟨1, 4096, [(463, 2048), (3170, 4096)]⟩,
  ⟨1, 3301488, [(2724, 3632), (909, 3636)]⟩,
  ⟨1, 3633, [(3633, 3633)]⟩,
  ⟨2, 21792, [(1, 3), (3632, 21792)]⟩,
  ⟨2, 4185216, [(864, 3456), (2592, 10899), (177, 14532)]⟩,
  ⟨2, 23975416752, [(908, 3632), (908, 3633), (1817, 26404644)]⟩,
  ⟨2, 7996203936, [(908, 3633), (909, 3636), (1816, 26390112)]⟩,
  ⟨2, 13202322, [(1816, 3633), (1817, 13202322)]⟩,
  ⟨2, 7268, [(1, 3634), (3632, 7268)]⟩,
  ⟨2, 10902, [(909, 3634), (2724, 10902)]⟩,
  ⟨2, 8370432, [(3264, 6912), (104, 10899), (265, 14532)]⟩,
  ⟨2, 7266, [(3633, 7266)]⟩,
  ⟨3, 43584, [(1, 4), (3632, 43584)]⟩,
  ⟨3, 21792, [(1, 6), (3632, 21792)]⟩,
  ⟨3, 39585168, [(1, 12), (908, 3633), (2724, 39585168)]⟩,
  ⟨3, 10136593152, [(607, 3456), (538, 3633), (66, 6912), (2422, 39596067)]⟩,
  ⟨3, 21798, [(1, 3633), (1814, 7266), (1818, 21798)]⟩,
  ⟨3, 21804, [(2, 7268), (3631, 10902)]⟩,
  ⟨3, 10899, [(3633, 10899)]⟩,
  ⟨4, 43584, [(1, 6), (3632, 43584)]⟩,
  ⟨4, 21792, [(1, 5448), (906, 7264), (2726, 21792)]⟩,
  ⟨4, 79170336, [(1816, 10899), (1816, 21792), (1, 21798)]⟩,
  ⟨4, 14532, [(3633, 14532)]⟩,
  ⟨6, 87168, [(1, 8), (3632, 87168)]⟩,
  ⟨6, 43584, [(3631, 21792), (2, 43584)]⟩,
  ⟨6, 21798, [(3633, 21798)]⟩,
  ⟨8, 87168, [(1, 12), (3632, 87168)]⟩,
  ⟨8, 43584, [(1815, 21792), (1818, 43584)]⟩,
  ⟨12, 174336, [(1, 16), (3632, 174336)]⟩,
  ⟨12, 87168, [(3631, 43584), (2, 87168)]⟩,
  ⟨16, 174336, [(1, 24), (3632, 174336)]⟩,
  ⟨16, 87168, [(1815, 43584), (1818, 87168)]⟩,
  ⟨24, 348672, [(1, 32), (3632, 348672)]⟩,
  ⟨24, 174336, [(3631, 87168), (2, 174336)]⟩,
  ⟨32, 348672, [(1, 48), (3632, 348672)]⟩,
  ⟨32, 174336, [(1815, 87168), (1818, 174336)]⟩,
  ⟨48, 697344, [(1, 64), (3632, 697344)]⟩,
  ⟨48, 348672, [(3631, 174336), (2, 348672)]⟩,
  ⟨64, 697344, [(1, 96), (3632, 697344)]⟩,
  ⟨64, 348672, [(1815, 174336), (1818, 348672)]⟩,
  ⟨96, 1394688, [(1, 128), (3632, 1394688)]⟩,
  ⟨96, 697344, [(3631, 348672), (2, 697344)]⟩,
  ⟨128, 1394688, [(1, 192), (3632, 1394688)]⟩,
  ⟨128, 697344, [(1815, 348672), (1818, 697344)]⟩,
  ⟨192, 2789376, [(1, 256), (3632, 2789376)]⟩,
  ⟨192, 1394688, [(3631, 697344), (2, 1394688)]⟩,
  ⟨256, 2789376, [(1, 384), (3632, 2789376)]⟩,
  ⟨256, 1394688, [(1815, 697344), (1818, 1394688)]⟩,
  ⟨384, 5578752, [(1, 512), (3632, 5578752)]⟩,
  ⟨384, 2789376, [(3631, 1394688), (2, 2789376)]⟩,
  ⟨512, 5578752, [(1, 768), (3632, 5578752)]⟩,
  ⟨512, 2789376, [(1815, 1394688), (1818, 2789376)]⟩,
  ⟨768, 11157504, [(1, 1024), (3632, 11157504)]⟩,
  ⟨768, 5578752, [(3631, 2789376), (2, 5578752)]⟩,
  ⟨1024, 11157504, [(1, 1536), (3632, 11157504)]⟩,
  ⟨1024, 5578752, [(1815, 2789376), (1818, 5578752)]⟩,
  ⟨1536, 22315008, [(1, 2048), (3632, 22315008)]⟩,
  ⟨1536, 11157504, [(3631, 5578752), (2, 11157504)]⟩,
  ⟨2048, 11157504, [(1815, 5578752), (1818, 11157504)]⟩,
  ⟨3072, 22315008, [(3631, 11157504), (2, 22315008)]⟩,
  ⟨3456, 12555648, [(3633, 12555648)]⟩,
  ⟨3632, 79170336, [(4, 21792), (8, 26390112), (3621, 39585168)]⟩,
  ⟨3634, 13202322, [(3633, 13202322)]⟩,
  ⟨4096, 22315008, [(1815, 11157504), (1818, 22315008)]⟩,
  ⟨6912, 25111296, [(3633, 25111296)]⟩,
  ⟨7266, 26404644, [(1, 13202322), (3632, 26404644)]⟩,
  ⟨10899, 39596067, [(3633, 39596067)]⟩
]

def tree : Tree := (.node 3 (.node 10899 (.leaf 21) (.node 39596067 (.node 21792 (.node 2 (.leaf 6) (.node 7266 (.node 6 (.leaf 16) (.node 21798 (.node 3633 (.leaf 19) (.node 1 (.node 5448 (.leaf 1) (.node 13202322 (.node 3634 (.leaf 65) (.node 7268 (.node 10902 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 87168 (.node 6 (.leaf 26) (.node 43584 (.node 4 (.leaf 15) (.node 21798 (.node 14532 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 174336 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 348672 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 697344 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1394688 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2789376 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5578752 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11157504 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22315008 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5448 (.leaf 1) (.node 3633 (.leaf 5) (.node 7264 (.node 2 (.leaf 0) (.node 13202322 (.node 7266 (.node 3634 (.leaf 65) (.node 7268 (.node 10902 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 43584 (.leaf 15) (.node 14532 (.leaf 25) (.node 6 (.node 21798 (.leaf 28) (.node 12 (.node 16 (.node 174336 (.leaf 31) (.node 24 (.node 32 (.node 348672 (.leaf 35) (.node 48 (.node 64 (.node 697344 (.leaf 39) (.node 96 (.node 128 (.node 1394688 (.leaf 43) (.node 192 (.node 256 (.node 2789376 (.leaf 47) (.node 384 (.node 512 (.node 5578752 (.leaf 51) (.node 768 (.node 1024 (.node 11157504 (.leaf 55) (.node 1536 (.node 2048 (.node 22315008 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3633 (.node 39585168 (.leaf 17) (.node 2 (.node 13202322 (.leaf 10) (.node 7266 (.leaf 14) (.node 3634 (.node 7268 (.leaf 11) (.node 10902 (.leaf 12) (.node 26404644 (.node 3632 (.leaf 8) (.node 3636 (.node 26390112 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7264 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 21798 (.node 14532 (.node 6 (.leaf 28) (.node 43584 (.node 1 (.node 5448 (.leaf 1) (.node 3633 (.leaf 5) (.node 7264 (.node 2 (.leaf 0) (.node 13202322 (.node 7266 (.node 3634 (.leaf 65) (.node 7268 (.node 10902 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3633 (.node 7266 (.leaf 19) (.node 2 (.node 13202322 (.leaf 10) (.node 3634 (.node 7268 (.leaf 11) (.node 10902 (.leaf 12) (.node 12 (.node 39585168 (.leaf 17) (.node 26404644 (.node 3632 (.leaf 8) (.node 3636 (.node 26390112 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 43584 (.node 4 (.leaf 15) (.node 21798 (.node 14532 (.node 6 (.leaf 28) (.node 87168 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 174336 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 348672 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 697344 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1394688 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2789376 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5578752 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11157504 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22315008 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5448 (.leaf 1) (.node 3633 (.leaf 5) (.node 7264 (.node 2 (.leaf 0) (.node 13202322 (.node 7266 (.node 3634 (.leaf 65) (.node 7268 (.node 10902 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 10899 (.node 39596067 (.leaf 69) (.node 21792 (.node 8 (.node 43584 (.leaf 30) (.node 4 (.node 21798 (.leaf 24) (.node 14532 (.leaf 25) (.node 6 (.node 87168 (.leaf 26) (.node 12 (.node 16 (.node 174336 (.leaf 31) (.node 24 (.node 32 (.node 348672 (.leaf 35) (.node 48 (.node 64 (.node 697344 (.leaf 39) (.node 96 (.node 128 (.node 1394688 (.leaf 43) (.node 192 (.node 256 (.node 2789376 (.leaf 47) (.node 384 (.node 512 (.node 5578752 (.leaf 51) (.node 768 (.node 1024 (.node 11157504 (.leaf 55) (.node 1536 (.node 2048 (.node 22315008 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5448 (.node 3633 (.node 7264 (.leaf 23) (.node 2 (.node 13202322 (.leaf 10) (.node 7266 (.leaf 14) (.node 3634 (.node 7268 (.leaf 11) (.node 10902 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 87168 (.node 4 (.node 21798 (.leaf 24) (.node 14532 (.leaf 25) (.node 6 (.node 43584 (.leaf 22) (.node 1 (.node 3633 (.leaf 5) (.node 7266 (.node 2 (.leaf 14) (.node 13202322 (.node 3634 (.leaf 65) (.node 7268 (.node 10902 (.node 12 (.leaf 2) (.node 39585168 (.node 26404644 (.leaf 68) (.node 3632 (.node 3636 (.leaf 4) (.node 26390112 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5448 (.node 3633 (.node 7264 (.leaf 23) (.node 2 (.node 13202322 (.leaf 10) (.node 7266 (.leaf 14) (.node 3634 (.node 7268 (.leaf 11) (.node 10902 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 43584 (.node 14532 (.node 6 (.leaf 27) (.node 21798 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 174336 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 348672 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 697344 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1394688 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2789376 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5578752 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11157504 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22315008 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3633 (.leaf 5) (.node 39585168 (.node 2 (.node 7264 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 13202322 (.node 7266 (.node 3634 (.leaf 65) (.node 7268 (.node 10902 (.node 26404644 (.leaf 68) (.node 3632 (.node 3636 (.leaf 4) (.node 26390112 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 43584 (.leaf 27) (.node 4 (.node 21798 (.leaf 24) (.node 14532 (.leaf 25) (.node 12 (.node 16 (.node 174336 (.leaf 31) (.node 24 (.node 32 (.node 348672 (.leaf 35) (.node 48 (.node 64 (.node 697344 (.leaf 39) (.node 96 (.node 128 (.node 1394688 (.leaf 43) (.node 192 (.node 256 (.node 2789376 (.leaf 47) (.node 384 (.node 512 (.node 5578752 (.leaf 51) (.node 768 (.node 1024 (.node 11157504 (.leaf 55) (.node 1536 (.node 2048 (.node 22315008 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5448 (.node 3633 (.node 7264 (.leaf 23) (.node 2 (.node 13202322 (.leaf 10) (.node 7266 (.leaf 14) (.node 3634 (.node 7268 (.leaf 11) (.node 10902 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7266 (.leaf 14) (.node 6 (.node 21798 (.leaf 28) (.node 3633 (.node 1 (.leaf 5) (.node 5448 (.node 13202322 (.leaf 10) (.node 3634 (.node 7268 (.leaf 11) (.node 10902 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3633 39596067 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3633) = 39596067 -/
theorem f2 (N : ℕ) : Forces 3633 N ↔ 39596067 ≤ N := by
  have := iff_of_upper 3633 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3633
