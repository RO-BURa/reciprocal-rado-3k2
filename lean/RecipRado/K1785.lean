import RecipRado.Lower

/-! Certificate for k = 1785: every 2-colouring of [1, 9558675] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1785

def cls : List Iden := [
  ⟨1, 3568, [(1, 2), (1784, 3568)]⟩,
  ⟨1, 2676, [(1, 3), (1784, 2676)]⟩,
  ⟨1, 10716, [(7, 12), (909, 3572), (869, 5358)]⟩,
  ⟨1, 2048, [(263, 1024), (1522, 2048)]⟩,
  ⟨1, 797448, [(1338, 1784), (447, 1788)]⟩,
  ⟨1, 1785, [(1785, 1785)]⟩,
  ⟨2, 10704, [(1, 3), (1784, 10704)]⟩,
  ⟨2, 1028160, [(432, 1728), (1296, 5355), (57, 7140)]⟩,
  ⟨2, 2843704920, [(446, 1784), (446, 1785), (893, 6376020)]⟩,
  ⟨2, 948963120, [(446, 1785), (447, 1788), (892, 6368880)]⟩,
  ⟨2, 3188010, [(892, 1785), (893, 3188010)]⟩,
  ⟨2, 3572, [(1, 1786), (1784, 3572)]⟩,
  ⟨2, 5358, [(447, 1786), (1338, 5358)]⟩,
  ⟨2, 2056320, [(1632, 3456), (136, 5355), (17, 7140)]⟩,
  ⟨2, 3570, [(1785, 3570)]⟩,
  ⟨3, 21408, [(1, 4), (1784, 21408)]⟩,
  ⟨3, 10704, [(1, 6), (1784, 10704)]⟩,
  ⟨3, 9553320, [(1, 12), (446, 1785), (1338, 9553320)]⟩,
  ⟨3, 1223510400, [(433, 1728), (132, 1785), (30, 3456), (1190, 9558675)]⟩,
  ⟨3, 10710, [(1, 1785), (890, 3570), (894, 10710)]⟩,
  ⟨3, 10716, [(2, 3572), (1783, 5358)]⟩,
  ⟨3, 5355, [(1785, 5355)]⟩,
  ⟨4, 21408, [(1, 6), (1784, 21408)]⟩,
  ⟨4, 10704, [(1, 2676), (444, 3568), (1340, 10704)]⟩,
  ⟨4, 19106640, [(892, 5355), (892, 10704), (1, 10710)]⟩,
  ⟨4, 7140, [(1785, 7140)]⟩,
  ⟨6, 42816, [(1, 8), (1784, 42816)]⟩,
  ⟨6, 21408, [(1783, 10704), (2, 21408)]⟩,
  ⟨6, 10710, [(1785, 10710)]⟩,
  ⟨8, 42816, [(1, 12), (1784, 42816)]⟩,
  ⟨8, 21408, [(891, 10704), (894, 21408)]⟩,
  ⟨12, 85632, [(1, 16), (1784, 85632)]⟩,
  ⟨12, 42816, [(1783, 21408), (2, 42816)]⟩,
  ⟨16, 85632, [(1, 24), (1784, 85632)]⟩,
  ⟨16, 42816, [(891, 21408), (894, 42816)]⟩,
  ⟨24, 171264, [(1, 32), (1784, 171264)]⟩,
  ⟨24, 85632, [(1783, 42816), (2, 85632)]⟩,
  ⟨32, 171264, [(1, 48), (1784, 171264)]⟩,
  ⟨32, 85632, [(891, 42816), (894, 85632)]⟩,
  ⟨48, 342528, [(1, 64), (1784, 342528)]⟩,
  ⟨48, 171264, [(1783, 85632), (2, 171264)]⟩,
  ⟨64, 342528, [(1, 96), (1784, 342528)]⟩,
  ⟨64, 171264, [(891, 85632), (894, 171264)]⟩,
  ⟨96, 685056, [(1, 128), (1784, 685056)]⟩,
  ⟨96, 342528, [(1783, 171264), (2, 342528)]⟩,
  ⟨128, 685056, [(1, 192), (1784, 685056)]⟩,
  ⟨128, 342528, [(891, 171264), (894, 342528)]⟩,
  ⟨192, 1370112, [(1, 256), (1784, 1370112)]⟩,
  ⟨192, 685056, [(1783, 342528), (2, 685056)]⟩,
  ⟨256, 1370112, [(1, 384), (1784, 1370112)]⟩,
  ⟨256, 685056, [(891, 342528), (894, 685056)]⟩,
  ⟨384, 2740224, [(1, 512), (1784, 2740224)]⟩,
  ⟨384, 1370112, [(1783, 685056), (2, 1370112)]⟩,
  ⟨512, 2740224, [(1, 768), (1784, 2740224)]⟩,
  ⟨512, 1370112, [(891, 685056), (894, 1370112)]⟩,
  ⟨768, 5480448, [(1, 1024), (1784, 5480448)]⟩,
  ⟨768, 2740224, [(1783, 1370112), (2, 2740224)]⟩,
  ⟨1024, 2740224, [(891, 1370112), (894, 2740224)]⟩,
  ⟨1536, 5480448, [(1783, 2740224), (2, 5480448)]⟩,
  ⟨1728, 3084480, [(1785, 3084480)]⟩,
  ⟨1784, 19106640, [(4, 10704), (8, 6368880), (1773, 9553320)]⟩,
  ⟨1786, 3188010, [(1785, 3188010)]⟩,
  ⟨2048, 5480448, [(891, 2740224), (894, 5480448)]⟩,
  ⟨3456, 6168960, [(1785, 6168960)]⟩,
  ⟨3570, 6376020, [(1, 3188010), (1784, 6376020)]⟩,
  ⟨5355, 9558675, [(1785, 9558675)]⟩
]

def tree : Tree := (.node 3 (.node 5355 (.leaf 21) (.node 9558675 (.node 10704 (.node 2 (.leaf 6) (.node 3570 (.node 6 (.leaf 16) (.node 10710 (.node 1785 (.leaf 19) (.node 1 (.node 2676 (.leaf 1) (.node 3188010 (.node 1786 (.leaf 61) (.node 3572 (.node 5358 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 42816 (.node 6 (.leaf 26) (.node 21408 (.node 4 (.leaf 15) (.node 10710 (.node 7140 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 85632 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 171264 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 342528 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 685056 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1370112 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2740224 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5480448 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2676 (.leaf 1) (.node 1785 (.leaf 5) (.node 3568 (.node 2 (.leaf 0) (.node 3188010 (.node 3570 (.node 1786 (.leaf 61) (.node 3572 (.node 5358 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 21408 (.leaf 15) (.node 7140 (.leaf 25) (.node 6 (.node 10710 (.leaf 28) (.node 12 (.node 16 (.node 85632 (.leaf 31) (.node 24 (.node 32 (.node 171264 (.leaf 35) (.node 48 (.node 64 (.node 342528 (.leaf 39) (.node 96 (.node 128 (.node 685056 (.leaf 43) (.node 192 (.node 256 (.node 1370112 (.leaf 47) (.node 384 (.node 512 (.node 2740224 (.leaf 51) (.node 768 (.node 1024 (.node 5480448 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1785 (.node 9553320 (.leaf 17) (.node 2 (.node 3188010 (.leaf 10) (.node 3570 (.leaf 14) (.node 1786 (.node 3572 (.leaf 11) (.node 5358 (.leaf 12) (.node 6376020 (.node 1784 (.leaf 8) (.node 1788 (.node 6368880 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3568 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 10710 (.node 7140 (.node 6 (.leaf 28) (.node 21408 (.node 1 (.node 2676 (.leaf 1) (.node 1785 (.leaf 5) (.node 3568 (.node 2 (.leaf 0) (.node 3188010 (.node 3570 (.node 1786 (.leaf 61) (.node 3572 (.node 5358 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1785 (.node 3570 (.leaf 19) (.node 2 (.node 3188010 (.leaf 10) (.node 1786 (.node 3572 (.leaf 11) (.node 5358 (.leaf 12) (.node 12 (.node 9553320 (.leaf 17) (.node 6376020 (.node 1784 (.leaf 8) (.node 1788 (.node 6368880 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 21408 (.node 4 (.leaf 15) (.node 10710 (.node 7140 (.node 6 (.leaf 28) (.node 42816 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 85632 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 171264 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 342528 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 685056 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1370112 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2740224 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5480448 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2676 (.leaf 1) (.node 1785 (.leaf 5) (.node 3568 (.node 2 (.leaf 0) (.node 3188010 (.node 3570 (.node 1786 (.leaf 61) (.node 3572 (.node 5358 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5355 (.node 9558675 (.leaf 65) (.node 10704 (.node 8 (.node 21408 (.leaf 30) (.node 4 (.node 10710 (.leaf 24) (.node 7140 (.leaf 25) (.node 6 (.node 42816 (.leaf 26) (.node 12 (.node 16 (.node 85632 (.leaf 31) (.node 24 (.node 32 (.node 171264 (.leaf 35) (.node 48 (.node 64 (.node 342528 (.leaf 39) (.node 96 (.node 128 (.node 685056 (.leaf 43) (.node 192 (.node 256 (.node 1370112 (.leaf 47) (.node 384 (.node 512 (.node 2740224 (.leaf 51) (.node 768 (.node 1024 (.node 5480448 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2676 (.node 1785 (.node 3568 (.leaf 23) (.node 2 (.node 3188010 (.leaf 10) (.node 3570 (.leaf 14) (.node 1786 (.node 3572 (.leaf 11) (.node 5358 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 42816 (.node 4 (.node 10710 (.leaf 24) (.node 7140 (.leaf 25) (.node 6 (.node 21408 (.leaf 22) (.node 1 (.node 1785 (.leaf 5) (.node 3570 (.node 2 (.leaf 14) (.node 3188010 (.node 1786 (.leaf 61) (.node 3572 (.node 5358 (.node 12 (.leaf 2) (.node 9553320 (.node 6376020 (.leaf 64) (.node 1784 (.node 1788 (.leaf 4) (.node 6368880 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2676 (.node 1785 (.node 3568 (.leaf 23) (.node 2 (.node 3188010 (.leaf 10) (.node 3570 (.leaf 14) (.node 1786 (.node 3572 (.leaf 11) (.node 5358 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 21408 (.node 7140 (.node 6 (.leaf 27) (.node 10710 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 85632 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 171264 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 342528 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 685056 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1370112 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2740224 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5480448 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1785 (.leaf 5) (.node 9553320 (.node 2 (.node 3568 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3188010 (.node 3570 (.node 1786 (.leaf 61) (.node 3572 (.node 5358 (.node 6376020 (.leaf 64) (.node 1784 (.node 1788 (.leaf 4) (.node 6368880 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 21408 (.leaf 27) (.node 4 (.node 10710 (.leaf 24) (.node 7140 (.leaf 25) (.node 12 (.node 16 (.node 85632 (.leaf 31) (.node 24 (.node 32 (.node 171264 (.leaf 35) (.node 48 (.node 64 (.node 342528 (.leaf 39) (.node 96 (.node 128 (.node 685056 (.leaf 43) (.node 192 (.node 256 (.node 1370112 (.leaf 47) (.node 384 (.node 512 (.node 2740224 (.leaf 51) (.node 768 (.node 1024 (.node 5480448 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2676 (.node 1785 (.node 3568 (.leaf 23) (.node 2 (.node 3188010 (.leaf 10) (.node 3570 (.leaf 14) (.node 1786 (.node 3572 (.leaf 11) (.node 5358 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3570 (.leaf 14) (.node 6 (.node 10710 (.leaf 28) (.node 1785 (.node 1 (.leaf 5) (.node 2676 (.node 3188010 (.leaf 10) (.node 1786 (.node 3572 (.leaf 11) (.node 5358 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1785 9558675 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1785) = 9558675 -/
theorem f2 (N : ℕ) : Forces 1785 N ↔ 9558675 ≤ N := by
  have := iff_of_upper 1785 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1785
