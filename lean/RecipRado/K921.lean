import RecipRado.Lower

/-! Certificate for k = 921: every 2-colouring of [1, 2544723] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K921

def cls : List Iden := [
  ⟨1, 1840, [(1, 2), (920, 1840)]⟩,
  ⟨1, 1380, [(1, 3), (920, 1380)]⟩,
  ⟨1, 5532, [(7, 12), (477, 1844), (437, 2766)]⟩,
  ⟨1, 8289, [(20, 27), (624, 2763), (277, 8289)]⟩,
  ⟨1, 16578, [(40, 54), (634, 2763), (247, 8289)]⟩,
  ⟨1, 11052, [(231, 307), (666, 2763), (24, 3684)]⟩,
  ⟨1, 1024, [(103, 512), (818, 1024)]⟩,
  ⟨1, 11052, [(527, 614), (384, 2763), (10, 3684)]⟩,
  ⟨1, 212520, [(690, 920), (231, 924)]⟩,
  ⟨1, 921, [(921, 921)]⟩,
  ⟨2, 5520, [(1, 3), (920, 5520)]⟩,
  ⟨2, 11052, [(2, 9), (313, 2763), (606, 3684)]⟩,
  ⟨2, 390614520, [(230, 920), (230, 921), (461, 1698324)]⟩,
  ⟨2, 130487280, [(230, 921), (231, 924), (460, 1694640)]⟩,
  ⟨2, 849162, [(460, 921), (461, 849162)]⟩,
  ⟨2, 1844, [(1, 922), (920, 1844)]⟩,
  ⟨2, 2766, [(231, 922), (690, 2766)]⟩,
  ⟨2, 11052, [(369, 1228), (549, 2763), (3, 3684)]⟩,
  ⟨2, 1842, [(921, 1842)]⟩,
  ⟨3, 11040, [(1, 4), (920, 11040)]⟩,
  ⟨3, 5520, [(1, 6), (920, 5520)]⟩,
  ⟨3, 2541960, [(1, 12), (230, 921), (690, 2541960)]⟩,
  ⟨3, 10178892, [(5, 54), (282, 1228), (20, 1842), (614, 2544723)]⟩,
  ⟨3, 5526, [(1, 921), (458, 1842), (462, 5526)]⟩,
  ⟨3, 5532, [(2, 1844), (919, 2766)]⟩,
  ⟨3, 2763, [(921, 2763)]⟩,
  ⟨4, 11040, [(1, 6), (920, 11040)]⟩,
  ⟨4, 5520, [(1, 1380), (228, 1840), (692, 5520)]⟩,
  ⟨4, 5083920, [(460, 2763), (460, 5520), (1, 5526)]⟩,
  ⟨4, 3684, [(921, 3684)]⟩,
  ⟨6, 22080, [(1, 8), (920, 22080)]⟩,
  ⟨6, 11040, [(919, 5520), (2, 11040)]⟩,
  ⟨6, 5526, [(921, 5526)]⟩,
  ⟨8, 22080, [(1, 12), (920, 22080)]⟩,
  ⟨8, 11040, [(459, 5520), (462, 11040)]⟩,
  ⟨9, 8289, [(921, 8289)]⟩,
  ⟨12, 44160, [(1, 16), (920, 44160)]⟩,
  ⟨12, 22080, [(919, 11040), (2, 22080)]⟩,
  ⟨16, 44160, [(1, 24), (920, 44160)]⟩,
  ⟨16, 22080, [(459, 11040), (462, 22080)]⟩,
  ⟨24, 88320, [(1, 32), (920, 88320)]⟩,
  ⟨24, 44160, [(919, 22080), (2, 44160)]⟩,
  ⟨27, 24867, [(921, 24867)]⟩,
  ⟨32, 88320, [(1, 48), (920, 88320)]⟩,
  ⟨32, 44160, [(459, 22080), (462, 44160)]⟩,
  ⟨48, 176640, [(1, 64), (920, 176640)]⟩,
  ⟨48, 88320, [(919, 44160), (2, 88320)]⟩,
  ⟨54, 49734, [(921, 49734)]⟩,
  ⟨64, 176640, [(1, 96), (920, 176640)]⟩,
  ⟨64, 88320, [(459, 44160), (462, 88320)]⟩,
  ⟨96, 353280, [(1, 128), (920, 353280)]⟩,
  ⟨96, 176640, [(919, 88320), (2, 176640)]⟩,
  ⟨128, 353280, [(1, 192), (920, 353280)]⟩,
  ⟨128, 176640, [(459, 88320), (462, 176640)]⟩,
  ⟨192, 706560, [(1, 256), (920, 706560)]⟩,
  ⟨192, 353280, [(919, 176640), (2, 353280)]⟩,
  ⟨256, 706560, [(1, 384), (920, 706560)]⟩,
  ⟨256, 353280, [(459, 176640), (462, 353280)]⟩,
  ⟨307, 282747, [(921, 282747)]⟩,
  ⟨384, 1413120, [(1, 512), (920, 1413120)]⟩,
  ⟨384, 706560, [(919, 353280), (2, 706560)]⟩,
  ⟨512, 706560, [(459, 353280), (462, 706560)]⟩,
  ⟨614, 565494, [(921, 565494)]⟩,
  ⟨768, 1413120, [(919, 706560), (2, 1413120)]⟩,
  ⟨920, 5083920, [(4, 5520), (8, 1694640), (909, 2541960)]⟩,
  ⟨922, 849162, [(921, 849162)]⟩,
  ⟨1024, 1413120, [(459, 706560), (462, 1413120)]⟩,
  ⟨1228, 1130988, [(921, 1130988)]⟩,
  ⟨1842, 1698324, [(1, 849162), (920, 1698324)]⟩,
  ⟨2763, 2544723, [(921, 2544723)]⟩
]

def tree : Tree := (.node 3 (.node 2763 (.leaf 25) (.node 2544723 (.node 5520 (.node 2 (.leaf 10) (.node 1842 (.node 6 (.leaf 20) (.node 5526 (.node 921 (.leaf 23) (.node 1 (.node 1380 (.leaf 1) (.node 849162 (.node 922 (.leaf 65) (.node 1844 (.node 2766 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 9))) (.leaf 32))) (.leaf 18))) (.node 8 (.node 22080 (.node 6 (.leaf 30) (.node 11040 (.node 4 (.leaf 19) (.node 5526 (.node 3684 (.node 12 (.leaf 33) (.node 16 (.leaf 39) (.node 44160 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 88320 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 176640 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 353280 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 706560 (.node 384 (.leaf 60) (.node 512 (.leaf 61) (.node 1413120 (.node 768 (.leaf 63) (.node 1024 (.leaf 66) (.node 1 (.node 1380 (.leaf 1) (.node 921 (.leaf 9) (.node 1840 (.node 2 (.leaf 0) (.node 849162 (.node 1842 (.node 922 (.leaf 65) (.node 1844 (.node 2766 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 59)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 29)) (.leaf 28))) (.leaf 31))) (.node 4 (.node 11040 (.leaf 19) (.node 3684 (.leaf 29) (.node 6 (.node 5526 (.leaf 32) (.node 12 (.node 16 (.node 44160 (.leaf 36) (.node 24 (.node 32 (.node 88320 (.leaf 40) (.node 48 (.node 64 (.node 176640 (.leaf 45) (.node 96 (.node 128 (.node 353280 (.leaf 50) (.node 192 (.node 256 (.node 706560 (.leaf 54) (.node 384 (.node 512 (.node 1413120 (.leaf 59) (.node 768 (.node 1024 (.node 1 (.leaf 6) (.node 307 (.node 614 (.node 921 (.node 2541960 (.leaf 21) (.node 282747 (.leaf 58) (.node 565494 (.leaf 62) (.node 2 (.node 849162 (.leaf 14) (.node 1842 (.leaf 18) (.node 922 (.node 1844 (.leaf 15) (.node 2766 (.leaf 16) (.node 1698324 (.node 920 (.leaf 12) (.node 924 (.node 1694640 (.leaf 13) (.leaf 64)) (.leaf 8))) (.leaf 68)))) (.leaf 65)))) (.node 1840 (.node 9 (.node 1228 (.node 1842 (.node 54 (.leaf 22) (.node 8289 (.leaf 35) (.leaf 4))) (.leaf 18)) (.leaf 17)) (.leaf 11)) (.leaf 0)))))) (.leaf 9)) (.leaf 7)) (.leaf 5))) (.leaf 66)) (.leaf 63))) (.leaf 61)) (.leaf 60))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 31)))) (.node 5526 (.node 3684 (.node 6 (.leaf 32) (.node 11040 (.node 1 (.node 1380 (.leaf 1) (.node 921 (.leaf 9) (.node 1840 (.node 2 (.leaf 0) (.node 849162 (.node 1842 (.node 922 (.leaf 65) (.node 1844 (.node 2766 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.node 921 (.node 1842 (.leaf 23) (.node 2 (.node 849162 (.leaf 14) (.node 922 (.node 1844 (.leaf 15) (.node 2766 (.leaf 16) (.node 12 (.node 2541960 (.leaf 21) (.node 1698324 (.node 920 (.leaf 12) (.node 924 (.node 1694640 (.leaf 13) (.leaf 64)) (.leaf 8))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 18))) (.leaf 9))) (.leaf 26))) (.leaf 29)) (.leaf 28)))) (.node 11040 (.node 4 (.leaf 19) (.node 5526 (.node 3684 (.node 6 (.leaf 32) (.node 22080 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 44160 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 88320 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 176640 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 353280 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 706560 (.node 384 (.leaf 60) (.node 512 (.leaf 61) (.node 1413120 (.node 768 (.leaf 63) (.node 1024 (.leaf 66) (.node 1 (.node 1380 (.leaf 1) (.node 921 (.leaf 9) (.node 1840 (.node 2 (.leaf 0) (.node 849162 (.node 1842 (.node 922 (.leaf 65) (.node 1844 (.node 2766 (.leaf 24) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 27)))) (.leaf 6)))) (.leaf 59)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 30))) (.leaf 29)) (.leaf 28))) (.leaf 34)))) (.leaf 69))) (.node 2763 (.node 2544723 (.leaf 69) (.node 5520 (.node 8 (.node 11040 (.leaf 34) (.node 4 (.node 5526 (.leaf 28) (.node 3684 (.leaf 29) (.node 6 (.node 22080 (.leaf 30) (.node 12 (.node 16 (.node 44160 (.leaf 36) (.node 24 (.node 32 (.node 88320 (.leaf 40) (.node 48 (.node 64 (.node 176640 (.leaf 45) (.node 96 (.node 128 (.node 353280 (.leaf 50) (.node 192 (.node 256 (.node 706560 (.leaf 54) (.node 384 (.node 512 (.node 1413120 (.leaf 59) (.node 768 (.node 1024 (.node 1 (.leaf 6) (.node 1380 (.node 921 (.node 1840 (.leaf 27) (.node 2 (.node 849162 (.leaf 14) (.node 1842 (.leaf 18) (.node 922 (.node 1844 (.leaf 15) (.node 2766 (.leaf 16) (.leaf 24))) (.leaf 65)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 66)) (.leaf 63))) (.leaf 61)) (.leaf 60))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 32)))) (.leaf 19))) (.node 22080 (.node 4 (.node 5526 (.leaf 28) (.node 3684 (.leaf 29) (.node 6 (.node 11040 (.leaf 26) (.node 1 (.node 921 (.leaf 9) (.node 1842 (.node 2 (.leaf 18) (.node 849162 (.node 922 (.leaf 65) (.node 1844 (.node 2766 (.node 12 (.leaf 2) (.node 2541960 (.node 1698324 (.leaf 68) (.node 920 (.node 924 (.leaf 8) (.node 1694640 (.leaf 64) (.leaf 13))) (.leaf 12))) (.leaf 21))) (.leaf 16)) (.leaf 15))) (.leaf 14))) (.leaf 23))) (.node 1380 (.node 921 (.node 1840 (.leaf 27) (.node 2 (.node 849162 (.leaf 14) (.node 1842 (.leaf 18) (.node 922 (.node 1844 (.leaf 15) (.node 2766 (.leaf 16) (.leaf 24))) (.leaf 65)))) (.leaf 0))) (.leaf 9)) (.leaf 1)))) (.leaf 32)))) (.node 11040 (.node 3684 (.node 6 (.leaf 31) (.node 5526 (.node 12 (.leaf 37) (.node 16 (.leaf 39) (.node 44160 (.node 24 (.leaf 41) (.node 32 (.leaf 44) (.node 88320 (.node 48 (.leaf 46) (.node 64 (.leaf 49) (.node 176640 (.node 96 (.leaf 51) (.node 128 (.leaf 53) (.node 353280 (.node 192 (.leaf 55) (.node 256 (.leaf 57) (.node 706560 (.node 384 (.leaf 60) (.node 512 (.leaf 61) (.node 1413120 (.node 768 (.leaf 63) (.node 1024 (.leaf 66) (.node 1 (.node 307 (.leaf 5) (.node 614 (.leaf 7) (.node 921 (.leaf 9) (.node 2541960 (.node 282747 (.node 565494 (.node 2 (.node 1840 (.leaf 0) (.node 9 (.leaf 11) (.node 1228 (.leaf 17) (.node 1842 (.leaf 18) (.node 54 (.node 8289 (.leaf 4) (.leaf 35)) (.leaf 22)))))) (.node 849162 (.node 1842 (.node 922 (.leaf 65) (.node 1844 (.node 2766 (.node 1698324 (.leaf 68) (.node 920 (.node 924 (.leaf 8) (.node 1694640 (.leaf 64) (.leaf 13))) (.leaf 12))) (.leaf 16)) (.leaf 15))) (.leaf 18)) (.leaf 14))) (.leaf 62)) (.leaf 58)) (.leaf 21))))) (.leaf 6)))) (.leaf 59)))) (.leaf 54)))) (.leaf 50)))) (.leaf 45)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32))) (.leaf 29)) (.leaf 19))) (.node 6 (.node 11040 (.leaf 31) (.node 4 (.node 5526 (.leaf 28) (.node 3684 (.leaf 29) (.node 12 (.node 16 (.node 44160 (.leaf 36) (.node 24 (.node 32 (.node 88320 (.leaf 40) (.node 48 (.node 64 (.node 176640 (.leaf 45) (.node 96 (.node 128 (.node 353280 (.leaf 50) (.node 192 (.node 256 (.node 706560 (.leaf 54) (.node 384 (.node 512 (.node 1413120 (.leaf 59) (.node 768 (.node 1024 (.node 1 (.leaf 6) (.node 1380 (.node 921 (.node 1840 (.leaf 27) (.node 2 (.node 849162 (.leaf 14) (.node 1842 (.leaf 18) (.node 922 (.node 1844 (.leaf 15) (.node 2766 (.leaf 16) (.leaf 24))) (.leaf 65)))) (.leaf 0))) (.leaf 9)) (.leaf 1))) (.leaf 66)) (.leaf 63))) (.leaf 61)) (.leaf 60))) (.leaf 57)) (.leaf 55))) (.leaf 53)) (.leaf 51))) (.leaf 49)) (.leaf 46))) (.leaf 44)) (.leaf 41))) (.leaf 39)) (.leaf 33)))) (.leaf 19))) (.leaf 30)))) (.node 2 (.node 1842 (.leaf 18) (.node 6 (.node 5526 (.leaf 32) (.node 921 (.node 1 (.leaf 9) (.node 1380 (.node 849162 (.leaf 14) (.node 922 (.node 1844 (.leaf 15) (.node 2766 (.leaf 16) (.leaf 24))) (.leaf 65))) (.leaf 1))) (.leaf 23))) (.leaf 20))) (.leaf 10)))) (.leaf 25)))

theorem upper : Forces 921 2544723 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(921) = 2544723 -/
theorem f2 (N : ℕ) : Forces 921 N ↔ 2544723 ≤ N := by
  have := iff_of_upper 921 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K921
