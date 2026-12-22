import RecipRado.Lower

/-! Certificate for k = 3621: every 2-colouring of [1, 39334923] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3621

def cls : List Iden := [
  ⟨1, 7240, [(1, 2), (3620, 7240)]⟩,
  ⟨1, 5430, [(1, 3), (3620, 5430)]⟩,
  ⟨1, 21732, [(7, 12), (1827, 7244), (1787, 10866)]⟩,
  ⟨1, 4096, [(475, 2048), (3146, 4096)]⟩,
  ⟨1, 3279720, [(2715, 3620), (906, 3624)]⟩,
  ⟨1, 3621, [(3621, 3621)]⟩,
  ⟨2, 21720, [(1, 3), (3620, 21720)]⟩,
  ⟨2, 4171392, [(864, 3456), (2592, 10863), (165, 14484)]⟩,
  ⟨2, 23738624220, [(905, 3620), (905, 3621), (1811, 26230524)]⟩,
  ⟨2, 3958622040, [(905, 3621), (906, 3624), (1810, 26216040)]⟩,
  ⟨2, 13115262, [(1810, 3621), (1811, 13115262)]⟩,
  ⟨2, 7244, [(1, 3622), (3620, 7244)]⟩,
  ⟨2, 10866, [(906, 3622), (2715, 10866)]⟩,
  ⟨2, 8342784, [(3264, 6912), (136, 10863), (221, 14484)]⟩,
  ⟨2, 7242, [(3621, 7242)]⟩,
  ⟨3, 43440, [(1, 4), (3620, 43440)]⟩,
  ⟨3, 21720, [(1, 6), (3620, 21720)]⟩,
  ⟨3, 39324060, [(1, 12), (905, 3621), (2715, 39324060)]⟩,
  ⟨3, 10069740288, [(853, 3456), (268, 3621), (86, 6912), (2414, 39334923)]⟩,
  ⟨3, 21726, [(1, 3621), (1808, 7242), (1812, 21726)]⟩,
  ⟨3, 21732, [(2, 7244), (3619, 10866)]⟩,
  ⟨3, 10863, [(3621, 10863)]⟩,
  ⟨4, 43440, [(1, 6), (3620, 43440)]⟩,
  ⟨4, 21720, [(1, 5430), (903, 7240), (2717, 21720)]⟩,
  ⟨4, 78648120, [(1810, 10863), (1810, 21720), (1, 21726)]⟩,
  ⟨4, 14484, [(3621, 14484)]⟩,
  ⟨6, 86880, [(1, 8), (3620, 86880)]⟩,
  ⟨6, 43440, [(3619, 21720), (2, 43440)]⟩,
  ⟨6, 21726, [(3621, 21726)]⟩,
  ⟨8, 86880, [(1, 12), (3620, 86880)]⟩,
  ⟨8, 43440, [(1809, 21720), (1812, 43440)]⟩,
  ⟨12, 173760, [(1, 16), (3620, 173760)]⟩,
  ⟨12, 86880, [(3619, 43440), (2, 86880)]⟩,
  ⟨16, 173760, [(1, 24), (3620, 173760)]⟩,
  ⟨16, 86880, [(1809, 43440), (1812, 86880)]⟩,
  ⟨24, 347520, [(1, 32), (3620, 347520)]⟩,
  ⟨24, 173760, [(3619, 86880), (2, 173760)]⟩,
  ⟨32, 347520, [(1, 48), (3620, 347520)]⟩,
  ⟨32, 173760, [(1809, 86880), (1812, 173760)]⟩,
  ⟨48, 695040, [(1, 64), (3620, 695040)]⟩,
  ⟨48, 347520, [(3619, 173760), (2, 347520)]⟩,
  ⟨64, 695040, [(1, 96), (3620, 695040)]⟩,
  ⟨64, 347520, [(1809, 173760), (1812, 347520)]⟩,
  ⟨96, 1390080, [(1, 128), (3620, 1390080)]⟩,
  ⟨96, 695040, [(3619, 347520), (2, 695040)]⟩,
  ⟨128, 1390080, [(1, 192), (3620, 1390080)]⟩,
  ⟨128, 695040, [(1809, 347520), (1812, 695040)]⟩,
  ⟨192, 2780160, [(1, 256), (3620, 2780160)]⟩,
  ⟨192, 1390080, [(3619, 695040), (2, 1390080)]⟩,
  ⟨256, 2780160, [(1, 384), (3620, 2780160)]⟩,
  ⟨256, 1390080, [(1809, 695040), (1812, 1390080)]⟩,
  ⟨384, 5560320, [(1, 512), (3620, 5560320)]⟩,
  ⟨384, 2780160, [(3619, 1390080), (2, 2780160)]⟩,
  ⟨512, 5560320, [(1, 768), (3620, 5560320)]⟩,
  ⟨512, 2780160, [(1809, 1390080), (1812, 2780160)]⟩,
  ⟨768, 11120640, [(1, 1024), (3620, 11120640)]⟩,
  ⟨768, 5560320, [(3619, 2780160), (2, 5560320)]⟩,
  ⟨1024, 11120640, [(1, 1536), (3620, 11120640)]⟩,
  ⟨1024, 5560320, [(1809, 2780160), (1812, 5560320)]⟩,
  ⟨1536, 22241280, [(1, 2048), (3620, 22241280)]⟩,
  ⟨1536, 11120640, [(3619, 5560320), (2, 11120640)]⟩,
  ⟨2048, 11120640, [(1809, 5560320), (1812, 11120640)]⟩,
  ⟨3072, 22241280, [(3619, 11120640), (2, 22241280)]⟩,
  ⟨3456, 12514176, [(3621, 12514176)]⟩,
  ⟨3620, 78648120, [(4, 21720), (8, 26216040), (3609, 39324060)]⟩,
  ⟨3622, 13115262, [(3621, 13115262)]⟩,
  ⟨4096, 22241280, [(1809, 11120640), (1812, 22241280)]⟩,
  ⟨6912, 25028352, [(3621, 25028352)]⟩,
  ⟨7242, 26230524, [(1, 13115262), (3620, 26230524)]⟩,
  ⟨10863, 39334923, [(3621, 39334923)]⟩
]

def tree : Tree := (.node 3 (.node 10863 (.leaf 21) (.node 39334923 (.node 21720 (.node 2 (.leaf 6) (.node 7242 (.node 6 (.leaf 16) (.node 21726 (.node 3621 (.leaf 19) (.node 1 (.node 5430 (.leaf 1) (.node 13115262 (.node 3622 (.leaf 65) (.node 7244 (.node 10866 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 86880 (.node 6 (.leaf 26) (.node 43440 (.node 4 (.leaf 15) (.node 21726 (.node 14484 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 173760 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 347520 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 695040 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1390080 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2780160 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5560320 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11120640 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22241280 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5430 (.leaf 1) (.node 3621 (.leaf 5) (.node 7240 (.node 2 (.leaf 0) (.node 13115262 (.node 7242 (.node 3622 (.leaf 65) (.node 7244 (.node 10866 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 43440 (.leaf 15) (.node 14484 (.leaf 25) (.node 6 (.node 21726 (.leaf 28) (.node 12 (.node 16 (.node 173760 (.leaf 31) (.node 24 (.node 32 (.node 347520 (.leaf 35) (.node 48 (.node 64 (.node 695040 (.leaf 39) (.node 96 (.node 128 (.node 1390080 (.leaf 43) (.node 192 (.node 256 (.node 2780160 (.leaf 47) (.node 384 (.node 512 (.node 5560320 (.leaf 51) (.node 768 (.node 1024 (.node 11120640 (.leaf 55) (.node 1536 (.node 2048 (.node 22241280 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3621 (.node 39324060 (.leaf 17) (.node 2 (.node 13115262 (.leaf 10) (.node 7242 (.leaf 14) (.node 3622 (.node 7244 (.leaf 11) (.node 10866 (.leaf 12) (.node 26230524 (.node 3620 (.leaf 8) (.node 3624 (.node 26216040 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7240 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 21726 (.node 14484 (.node 6 (.leaf 28) (.node 43440 (.node 1 (.node 5430 (.leaf 1) (.node 3621 (.leaf 5) (.node 7240 (.node 2 (.leaf 0) (.node 13115262 (.node 7242 (.node 3622 (.leaf 65) (.node 7244 (.node 10866 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3621 (.node 7242 (.leaf 19) (.node 2 (.node 13115262 (.leaf 10) (.node 3622 (.node 7244 (.leaf 11) (.node 10866 (.leaf 12) (.node 12 (.node 39324060 (.leaf 17) (.node 26230524 (.node 3620 (.leaf 8) (.node 3624 (.node 26216040 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 43440 (.node 4 (.leaf 15) (.node 21726 (.node 14484 (.node 6 (.leaf 28) (.node 86880 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 173760 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 347520 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 695040 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1390080 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2780160 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5560320 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11120640 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22241280 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5430 (.leaf 1) (.node 3621 (.leaf 5) (.node 7240 (.node 2 (.leaf 0) (.node 13115262 (.node 7242 (.node 3622 (.leaf 65) (.node 7244 (.node 10866 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 10863 (.node 39334923 (.leaf 69) (.node 21720 (.node 8 (.node 43440 (.leaf 30) (.node 4 (.node 21726 (.leaf 24) (.node 14484 (.leaf 25) (.node 6 (.node 86880 (.leaf 26) (.node 12 (.node 16 (.node 173760 (.leaf 31) (.node 24 (.node 32 (.node 347520 (.leaf 35) (.node 48 (.node 64 (.node 695040 (.leaf 39) (.node 96 (.node 128 (.node 1390080 (.leaf 43) (.node 192 (.node 256 (.node 2780160 (.leaf 47) (.node 384 (.node 512 (.node 5560320 (.leaf 51) (.node 768 (.node 1024 (.node 11120640 (.leaf 55) (.node 1536 (.node 2048 (.node 22241280 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5430 (.node 3621 (.node 7240 (.leaf 23) (.node 2 (.node 13115262 (.leaf 10) (.node 7242 (.leaf 14) (.node 3622 (.node 7244 (.leaf 11) (.node 10866 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 86880 (.node 4 (.node 21726 (.leaf 24) (.node 14484 (.leaf 25) (.node 6 (.node 43440 (.leaf 22) (.node 1 (.node 3621 (.leaf 5) (.node 7242 (.node 2 (.leaf 14) (.node 13115262 (.node 3622 (.leaf 65) (.node 7244 (.node 10866 (.node 12 (.leaf 2) (.node 39324060 (.node 26230524 (.leaf 68) (.node 3620 (.node 3624 (.leaf 4) (.node 26216040 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5430 (.node 3621 (.node 7240 (.leaf 23) (.node 2 (.node 13115262 (.leaf 10) (.node 7242 (.leaf 14) (.node 3622 (.node 7244 (.leaf 11) (.node 10866 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 43440 (.node 14484 (.node 6 (.leaf 27) (.node 21726 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 173760 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 347520 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 695040 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1390080 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2780160 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5560320 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11120640 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22241280 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3621 (.leaf 5) (.node 39324060 (.node 2 (.node 7240 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 13115262 (.node 7242 (.node 3622 (.leaf 65) (.node 7244 (.node 10866 (.node 26230524 (.leaf 68) (.node 3620 (.node 3624 (.leaf 4) (.node 26216040 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 43440 (.leaf 27) (.node 4 (.node 21726 (.leaf 24) (.node 14484 (.leaf 25) (.node 12 (.node 16 (.node 173760 (.leaf 31) (.node 24 (.node 32 (.node 347520 (.leaf 35) (.node 48 (.node 64 (.node 695040 (.leaf 39) (.node 96 (.node 128 (.node 1390080 (.leaf 43) (.node 192 (.node 256 (.node 2780160 (.leaf 47) (.node 384 (.node 512 (.node 5560320 (.leaf 51) (.node 768 (.node 1024 (.node 11120640 (.leaf 55) (.node 1536 (.node 2048 (.node 22241280 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5430 (.node 3621 (.node 7240 (.leaf 23) (.node 2 (.node 13115262 (.leaf 10) (.node 7242 (.leaf 14) (.node 3622 (.node 7244 (.leaf 11) (.node 10866 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7242 (.leaf 14) (.node 6 (.node 21726 (.leaf 28) (.node 3621 (.node 1 (.leaf 5) (.node 5430 (.node 13115262 (.leaf 10) (.node 3622 (.node 7244 (.leaf 11) (.node 10866 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3621 39334923 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3621) = 39334923 -/
theorem f2 (N : ℕ) : Forces 3621 N ↔ 39334923 ≤ N := by
  have := iff_of_upper 3621 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3621
