import RecipRado.Lower

/-! Certificate for k = 1941: every 2-colouring of [1, 11302443] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1941

def cls : List Iden := [
  ⟨1, 3880, [(1, 2), (1940, 3880)]⟩,
  ⟨1, 2910, [(1, 3), (1940, 2910)]⟩,
  ⟨1, 11652, [(7, 12), (987, 3884), (947, 5826)]⟩,
  ⟨1, 2048, [(107, 1024), (1834, 2048)]⟩,
  ⟨1, 942840, [(1455, 1940), (486, 1944)]⟩,
  ⟨1, 1941, [(1941, 1941)]⟩,
  ⟨2, 11640, [(1, 3), (1940, 11640)]⟩,
  ⟨2, 1118016, [(432, 1728), (1296, 5823), (213, 7764)]⟩,
  ⟨2, 3656339340, [(485, 1940), (485, 1941), (971, 7538844)]⟩,
  ⟨2, 610017480, [(485, 1941), (486, 1944), (970, 7531080)]⟩,
  ⟨2, 3769422, [(970, 1941), (971, 3769422)]⟩,
  ⟨2, 3884, [(1, 1942), (1940, 3884)]⟩,
  ⟨2, 5826, [(486, 1942), (1455, 5826)]⟩,
  ⟨2, 2236032, [(1440, 3456), (438, 5823), (63, 7764)]⟩,
  ⟨2, 3882, [(1941, 3882)]⟩,
  ⟨3, 23280, [(1, 4), (1940, 23280)]⟩,
  ⟨3, 11640, [(1, 6), (1940, 11640)]⟩,
  ⟨3, 11296620, [(1, 12), (485, 1941), (1455, 11296620)]⟩,
  ⟨3, 1446712704, [(112, 1728), (503, 1941), (32, 3456), (1294, 11302443)]⟩,
  ⟨3, 11646, [(1, 1941), (968, 3882), (972, 11646)]⟩,
  ⟨3, 11652, [(2, 3884), (1939, 5826)]⟩,
  ⟨3, 5823, [(1941, 5823)]⟩,
  ⟨4, 23280, [(1, 6), (1940, 23280)]⟩,
  ⟨4, 11640, [(1, 2910), (483, 3880), (1457, 11640)]⟩,
  ⟨4, 22593240, [(970, 5823), (970, 11640), (1, 11646)]⟩,
  ⟨4, 7764, [(1941, 7764)]⟩,
  ⟨6, 46560, [(1, 8), (1940, 46560)]⟩,
  ⟨6, 23280, [(1939, 11640), (2, 23280)]⟩,
  ⟨6, 11646, [(1941, 11646)]⟩,
  ⟨8, 46560, [(1, 12), (1940, 46560)]⟩,
  ⟨8, 23280, [(969, 11640), (972, 23280)]⟩,
  ⟨12, 93120, [(1, 16), (1940, 93120)]⟩,
  ⟨12, 46560, [(1939, 23280), (2, 46560)]⟩,
  ⟨16, 93120, [(1, 24), (1940, 93120)]⟩,
  ⟨16, 46560, [(969, 23280), (972, 46560)]⟩,
  ⟨24, 186240, [(1, 32), (1940, 186240)]⟩,
  ⟨24, 93120, [(1939, 46560), (2, 93120)]⟩,
  ⟨32, 186240, [(1, 48), (1940, 186240)]⟩,
  ⟨32, 93120, [(969, 46560), (972, 93120)]⟩,
  ⟨48, 372480, [(1, 64), (1940, 372480)]⟩,
  ⟨48, 186240, [(1939, 93120), (2, 186240)]⟩,
  ⟨64, 372480, [(1, 96), (1940, 372480)]⟩,
  ⟨64, 186240, [(969, 93120), (972, 186240)]⟩,
  ⟨96, 744960, [(1, 128), (1940, 744960)]⟩,
  ⟨96, 372480, [(1939, 186240), (2, 372480)]⟩,
  ⟨128, 744960, [(1, 192), (1940, 744960)]⟩,
  ⟨128, 372480, [(969, 186240), (972, 372480)]⟩,
  ⟨192, 1489920, [(1, 256), (1940, 1489920)]⟩,
  ⟨192, 744960, [(1939, 372480), (2, 744960)]⟩,
  ⟨256, 1489920, [(1, 384), (1940, 1489920)]⟩,
  ⟨256, 744960, [(969, 372480), (972, 744960)]⟩,
  ⟨384, 2979840, [(1, 512), (1940, 2979840)]⟩,
  ⟨384, 1489920, [(1939, 744960), (2, 1489920)]⟩,
  ⟨512, 2979840, [(1, 768), (1940, 2979840)]⟩,
  ⟨512, 1489920, [(969, 744960), (972, 1489920)]⟩,
  ⟨768, 5959680, [(1, 1024), (1940, 5959680)]⟩,
  ⟨768, 2979840, [(1939, 1489920), (2, 2979840)]⟩,
  ⟨1024, 2979840, [(969, 1489920), (972, 2979840)]⟩,
  ⟨1536, 5959680, [(1939, 2979840), (2, 5959680)]⟩,
  ⟨1728, 3354048, [(1941, 3354048)]⟩,
  ⟨1940, 22593240, [(4, 11640), (8, 7531080), (1929, 11296620)]⟩,
  ⟨1942, 3769422, [(1941, 3769422)]⟩,
  ⟨2048, 5959680, [(969, 2979840), (972, 5959680)]⟩,
  ⟨3456, 6708096, [(1941, 6708096)]⟩,
  ⟨3882, 7538844, [(1, 3769422), (1940, 7538844)]⟩,
  ⟨5823, 11302443, [(1941, 11302443)]⟩
]

def tree : Tree := (.node 3 (.node 5823 (.leaf 21) (.node 11302443 (.node 11640 (.node 2 (.leaf 6) (.node 3882 (.node 6 (.leaf 16) (.node 11646 (.node 1941 (.leaf 19) (.node 1 (.node 2910 (.leaf 1) (.node 3769422 (.node 1942 (.leaf 61) (.node 3884 (.node 5826 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 46560 (.node 6 (.leaf 26) (.node 23280 (.node 4 (.leaf 15) (.node 11646 (.node 7764 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 93120 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 186240 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 372480 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 744960 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1489920 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2979840 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5959680 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2910 (.leaf 1) (.node 1941 (.leaf 5) (.node 3880 (.node 2 (.leaf 0) (.node 3769422 (.node 3882 (.node 1942 (.leaf 61) (.node 3884 (.node 5826 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 23280 (.leaf 15) (.node 7764 (.leaf 25) (.node 6 (.node 11646 (.leaf 28) (.node 12 (.node 16 (.node 93120 (.leaf 31) (.node 24 (.node 32 (.node 186240 (.leaf 35) (.node 48 (.node 64 (.node 372480 (.leaf 39) (.node 96 (.node 128 (.node 744960 (.leaf 43) (.node 192 (.node 256 (.node 1489920 (.leaf 47) (.node 384 (.node 512 (.node 2979840 (.leaf 51) (.node 768 (.node 1024 (.node 5959680 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1941 (.node 11296620 (.leaf 17) (.node 2 (.node 3769422 (.leaf 10) (.node 3882 (.leaf 14) (.node 1942 (.node 3884 (.leaf 11) (.node 5826 (.leaf 12) (.node 7538844 (.node 1940 (.leaf 8) (.node 1944 (.node 7531080 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3880 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 11646 (.node 7764 (.node 6 (.leaf 28) (.node 23280 (.node 1 (.node 2910 (.leaf 1) (.node 1941 (.leaf 5) (.node 3880 (.node 2 (.leaf 0) (.node 3769422 (.node 3882 (.node 1942 (.leaf 61) (.node 3884 (.node 5826 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1941 (.node 3882 (.leaf 19) (.node 2 (.node 3769422 (.leaf 10) (.node 1942 (.node 3884 (.leaf 11) (.node 5826 (.leaf 12) (.node 12 (.node 11296620 (.leaf 17) (.node 7538844 (.node 1940 (.leaf 8) (.node 1944 (.node 7531080 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 23280 (.node 4 (.leaf 15) (.node 11646 (.node 7764 (.node 6 (.leaf 28) (.node 46560 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 93120 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 186240 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 372480 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 744960 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1489920 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2979840 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5959680 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2910 (.leaf 1) (.node 1941 (.leaf 5) (.node 3880 (.node 2 (.leaf 0) (.node 3769422 (.node 3882 (.node 1942 (.leaf 61) (.node 3884 (.node 5826 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5823 (.node 11302443 (.leaf 65) (.node 11640 (.node 8 (.node 23280 (.leaf 30) (.node 4 (.node 11646 (.leaf 24) (.node 7764 (.leaf 25) (.node 6 (.node 46560 (.leaf 26) (.node 12 (.node 16 (.node 93120 (.leaf 31) (.node 24 (.node 32 (.node 186240 (.leaf 35) (.node 48 (.node 64 (.node 372480 (.leaf 39) (.node 96 (.node 128 (.node 744960 (.leaf 43) (.node 192 (.node 256 (.node 1489920 (.leaf 47) (.node 384 (.node 512 (.node 2979840 (.leaf 51) (.node 768 (.node 1024 (.node 5959680 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2910 (.node 1941 (.node 3880 (.leaf 23) (.node 2 (.node 3769422 (.leaf 10) (.node 3882 (.leaf 14) (.node 1942 (.node 3884 (.leaf 11) (.node 5826 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 46560 (.node 4 (.node 11646 (.leaf 24) (.node 7764 (.leaf 25) (.node 6 (.node 23280 (.leaf 22) (.node 1 (.node 1941 (.leaf 5) (.node 3882 (.node 2 (.leaf 14) (.node 3769422 (.node 1942 (.leaf 61) (.node 3884 (.node 5826 (.node 12 (.leaf 2) (.node 11296620 (.node 7538844 (.leaf 64) (.node 1940 (.node 1944 (.leaf 4) (.node 7531080 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2910 (.node 1941 (.node 3880 (.leaf 23) (.node 2 (.node 3769422 (.leaf 10) (.node 3882 (.leaf 14) (.node 1942 (.node 3884 (.leaf 11) (.node 5826 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 23280 (.node 7764 (.node 6 (.leaf 27) (.node 11646 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 93120 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 186240 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 372480 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 744960 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1489920 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2979840 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5959680 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1941 (.leaf 5) (.node 11296620 (.node 2 (.node 3880 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3769422 (.node 3882 (.node 1942 (.leaf 61) (.node 3884 (.node 5826 (.node 7538844 (.leaf 64) (.node 1940 (.node 1944 (.leaf 4) (.node 7531080 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 23280 (.leaf 27) (.node 4 (.node 11646 (.leaf 24) (.node 7764 (.leaf 25) (.node 12 (.node 16 (.node 93120 (.leaf 31) (.node 24 (.node 32 (.node 186240 (.leaf 35) (.node 48 (.node 64 (.node 372480 (.leaf 39) (.node 96 (.node 128 (.node 744960 (.leaf 43) (.node 192 (.node 256 (.node 1489920 (.leaf 47) (.node 384 (.node 512 (.node 2979840 (.leaf 51) (.node 768 (.node 1024 (.node 5959680 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2910 (.node 1941 (.node 3880 (.leaf 23) (.node 2 (.node 3769422 (.leaf 10) (.node 3882 (.leaf 14) (.node 1942 (.node 3884 (.leaf 11) (.node 5826 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3882 (.leaf 14) (.node 6 (.node 11646 (.leaf 28) (.node 1941 (.node 1 (.leaf 5) (.node 2910 (.node 3769422 (.leaf 10) (.node 1942 (.node 3884 (.leaf 11) (.node 5826 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1941 11302443 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1941) = 11302443 -/
theorem f2 (N : ℕ) : Forces 1941 N ↔ 11302443 ≤ N := by
  have := iff_of_upper 1941 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1941
