import RecipRado.Lower

/-! Certificate for k = 1821: every 2-colouring of [1, 9948123] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1821

def cls : List Iden := [
  ⟨1, 3640, [(1, 2), (1820, 3640)]⟩,
  ⟨1, 2730, [(1, 3), (1820, 2730)]⟩,
  ⟨1, 10932, [(7, 12), (927, 3644), (887, 5466)]⟩,
  ⟨1, 2048, [(227, 1024), (1594, 2048)]⟩,
  ⟨1, 829920, [(1365, 1820), (456, 1824)]⟩,
  ⟨1, 1821, [(1821, 1821)]⟩,
  ⟨2, 10920, [(1, 3), (1820, 10920)]⟩,
  ⟨2, 1048896, [(432, 1728), (1296, 5463), (93, 7284)]⟩,
  ⟨2, 3019254420, [(455, 1820), (455, 1821), (911, 6635724)]⟩,
  ⟨2, 503761440, [(455, 1821), (456, 1824), (910, 6628440)]⟩,
  ⟨2, 3317862, [(910, 1821), (911, 3317862)]⟩,
  ⟨2, 3644, [(1, 1822), (1820, 3644)]⟩,
  ⟨2, 5466, [(456, 1822), (1365, 5466)]⟩,
  ⟨2, 2097792, [(1632, 3456), (40, 5463), (149, 7284)]⟩,
  ⟨2, 3642, [(1821, 3642)]⟩,
  ⟨3, 21840, [(1, 4), (1820, 21840)]⟩,
  ⟨3, 10920, [(1, 6), (1820, 10920)]⟩,
  ⟨3, 9942660, [(1, 12), (455, 1821), (1365, 9942660)]⟩,
  ⟨3, 1273359744, [(242, 1728), (337, 1821), (28, 3456), (1214, 9948123)]⟩,
  ⟨3, 10926, [(1, 1821), (908, 3642), (912, 10926)]⟩,
  ⟨3, 10932, [(2, 3644), (1819, 5466)]⟩,
  ⟨3, 5463, [(1821, 5463)]⟩,
  ⟨4, 21840, [(1, 6), (1820, 21840)]⟩,
  ⟨4, 10920, [(1, 2730), (453, 3640), (1367, 10920)]⟩,
  ⟨4, 19885320, [(910, 5463), (910, 10920), (1, 10926)]⟩,
  ⟨4, 7284, [(1821, 7284)]⟩,
  ⟨6, 43680, [(1, 8), (1820, 43680)]⟩,
  ⟨6, 21840, [(1819, 10920), (2, 21840)]⟩,
  ⟨6, 10926, [(1821, 10926)]⟩,
  ⟨8, 43680, [(1, 12), (1820, 43680)]⟩,
  ⟨8, 21840, [(909, 10920), (912, 21840)]⟩,
  ⟨12, 87360, [(1, 16), (1820, 87360)]⟩,
  ⟨12, 43680, [(1819, 21840), (2, 43680)]⟩,
  ⟨16, 87360, [(1, 24), (1820, 87360)]⟩,
  ⟨16, 43680, [(909, 21840), (912, 43680)]⟩,
  ⟨24, 174720, [(1, 32), (1820, 174720)]⟩,
  ⟨24, 87360, [(1819, 43680), (2, 87360)]⟩,
  ⟨32, 174720, [(1, 48), (1820, 174720)]⟩,
  ⟨32, 87360, [(909, 43680), (912, 87360)]⟩,
  ⟨48, 349440, [(1, 64), (1820, 349440)]⟩,
  ⟨48, 174720, [(1819, 87360), (2, 174720)]⟩,
  ⟨64, 349440, [(1, 96), (1820, 349440)]⟩,
  ⟨64, 174720, [(909, 87360), (912, 174720)]⟩,
  ⟨96, 698880, [(1, 128), (1820, 698880)]⟩,
  ⟨96, 349440, [(1819, 174720), (2, 349440)]⟩,
  ⟨128, 698880, [(1, 192), (1820, 698880)]⟩,
  ⟨128, 349440, [(909, 174720), (912, 349440)]⟩,
  ⟨192, 1397760, [(1, 256), (1820, 1397760)]⟩,
  ⟨192, 698880, [(1819, 349440), (2, 698880)]⟩,
  ⟨256, 1397760, [(1, 384), (1820, 1397760)]⟩,
  ⟨256, 698880, [(909, 349440), (912, 698880)]⟩,
  ⟨384, 2795520, [(1, 512), (1820, 2795520)]⟩,
  ⟨384, 1397760, [(1819, 698880), (2, 1397760)]⟩,
  ⟨512, 2795520, [(1, 768), (1820, 2795520)]⟩,
  ⟨512, 1397760, [(909, 698880), (912, 1397760)]⟩,
  ⟨768, 5591040, [(1, 1024), (1820, 5591040)]⟩,
  ⟨768, 2795520, [(1819, 1397760), (2, 2795520)]⟩,
  ⟨1024, 2795520, [(909, 1397760), (912, 2795520)]⟩,
  ⟨1536, 5591040, [(1819, 2795520), (2, 5591040)]⟩,
  ⟨1728, 3146688, [(1821, 3146688)]⟩,
  ⟨1820, 19885320, [(4, 10920), (8, 6628440), (1809, 9942660)]⟩,
  ⟨1822, 3317862, [(1821, 3317862)]⟩,
  ⟨2048, 5591040, [(909, 2795520), (912, 5591040)]⟩,
  ⟨3456, 6293376, [(1821, 6293376)]⟩,
  ⟨3642, 6635724, [(1, 3317862), (1820, 6635724)]⟩,
  ⟨5463, 9948123, [(1821, 9948123)]⟩
]

def tree : Tree := (.node 3 (.node 5463 (.leaf 21) (.node 9948123 (.node 10920 (.node 2 (.leaf 6) (.node 3642 (.node 6 (.leaf 16) (.node 10926 (.node 1821 (.leaf 19) (.node 1 (.node 2730 (.leaf 1) (.node 3317862 (.node 1822 (.leaf 61) (.node 3644 (.node 5466 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 43680 (.node 6 (.leaf 26) (.node 21840 (.node 4 (.leaf 15) (.node 10926 (.node 7284 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 87360 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 174720 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 349440 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 698880 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1397760 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2795520 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5591040 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2730 (.leaf 1) (.node 1821 (.leaf 5) (.node 3640 (.node 2 (.leaf 0) (.node 3317862 (.node 3642 (.node 1822 (.leaf 61) (.node 3644 (.node 5466 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 21840 (.leaf 15) (.node 7284 (.leaf 25) (.node 6 (.node 10926 (.leaf 28) (.node 12 (.node 16 (.node 87360 (.leaf 31) (.node 24 (.node 32 (.node 174720 (.leaf 35) (.node 48 (.node 64 (.node 349440 (.leaf 39) (.node 96 (.node 128 (.node 698880 (.leaf 43) (.node 192 (.node 256 (.node 1397760 (.leaf 47) (.node 384 (.node 512 (.node 2795520 (.leaf 51) (.node 768 (.node 1024 (.node 5591040 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1821 (.node 9942660 (.leaf 17) (.node 2 (.node 3317862 (.leaf 10) (.node 3642 (.leaf 14) (.node 1822 (.node 3644 (.leaf 11) (.node 5466 (.leaf 12) (.node 6635724 (.node 1820 (.leaf 8) (.node 1824 (.node 6628440 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3640 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 10926 (.node 7284 (.node 6 (.leaf 28) (.node 21840 (.node 1 (.node 2730 (.leaf 1) (.node 1821 (.leaf 5) (.node 3640 (.node 2 (.leaf 0) (.node 3317862 (.node 3642 (.node 1822 (.leaf 61) (.node 3644 (.node 5466 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1821 (.node 3642 (.leaf 19) (.node 2 (.node 3317862 (.leaf 10) (.node 1822 (.node 3644 (.leaf 11) (.node 5466 (.leaf 12) (.node 12 (.node 9942660 (.leaf 17) (.node 6635724 (.node 1820 (.leaf 8) (.node 1824 (.node 6628440 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 21840 (.node 4 (.leaf 15) (.node 10926 (.node 7284 (.node 6 (.leaf 28) (.node 43680 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 87360 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 174720 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 349440 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 698880 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1397760 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2795520 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5591040 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2730 (.leaf 1) (.node 1821 (.leaf 5) (.node 3640 (.node 2 (.leaf 0) (.node 3317862 (.node 3642 (.node 1822 (.leaf 61) (.node 3644 (.node 5466 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5463 (.node 9948123 (.leaf 65) (.node 10920 (.node 8 (.node 21840 (.leaf 30) (.node 4 (.node 10926 (.leaf 24) (.node 7284 (.leaf 25) (.node 6 (.node 43680 (.leaf 26) (.node 12 (.node 16 (.node 87360 (.leaf 31) (.node 24 (.node 32 (.node 174720 (.leaf 35) (.node 48 (.node 64 (.node 349440 (.leaf 39) (.node 96 (.node 128 (.node 698880 (.leaf 43) (.node 192 (.node 256 (.node 1397760 (.leaf 47) (.node 384 (.node 512 (.node 2795520 (.leaf 51) (.node 768 (.node 1024 (.node 5591040 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2730 (.node 1821 (.node 3640 (.leaf 23) (.node 2 (.node 3317862 (.leaf 10) (.node 3642 (.leaf 14) (.node 1822 (.node 3644 (.leaf 11) (.node 5466 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 43680 (.node 4 (.node 10926 (.leaf 24) (.node 7284 (.leaf 25) (.node 6 (.node 21840 (.leaf 22) (.node 1 (.node 1821 (.leaf 5) (.node 3642 (.node 2 (.leaf 14) (.node 3317862 (.node 1822 (.leaf 61) (.node 3644 (.node 5466 (.node 12 (.leaf 2) (.node 9942660 (.node 6635724 (.leaf 64) (.node 1820 (.node 1824 (.leaf 4) (.node 6628440 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2730 (.node 1821 (.node 3640 (.leaf 23) (.node 2 (.node 3317862 (.leaf 10) (.node 3642 (.leaf 14) (.node 1822 (.node 3644 (.leaf 11) (.node 5466 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 21840 (.node 7284 (.node 6 (.leaf 27) (.node 10926 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 87360 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 174720 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 349440 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 698880 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1397760 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2795520 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5591040 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1821 (.leaf 5) (.node 9942660 (.node 2 (.node 3640 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3317862 (.node 3642 (.node 1822 (.leaf 61) (.node 3644 (.node 5466 (.node 6635724 (.leaf 64) (.node 1820 (.node 1824 (.leaf 4) (.node 6628440 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 21840 (.leaf 27) (.node 4 (.node 10926 (.leaf 24) (.node 7284 (.leaf 25) (.node 12 (.node 16 (.node 87360 (.leaf 31) (.node 24 (.node 32 (.node 174720 (.leaf 35) (.node 48 (.node 64 (.node 349440 (.leaf 39) (.node 96 (.node 128 (.node 698880 (.leaf 43) (.node 192 (.node 256 (.node 1397760 (.leaf 47) (.node 384 (.node 512 (.node 2795520 (.leaf 51) (.node 768 (.node 1024 (.node 5591040 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2730 (.node 1821 (.node 3640 (.leaf 23) (.node 2 (.node 3317862 (.leaf 10) (.node 3642 (.leaf 14) (.node 1822 (.node 3644 (.leaf 11) (.node 5466 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3642 (.leaf 14) (.node 6 (.node 10926 (.leaf 28) (.node 1821 (.node 1 (.leaf 5) (.node 2730 (.node 3317862 (.leaf 10) (.node 1822 (.node 3644 (.leaf 11) (.node 5466 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1821 9948123 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1821) = 9948123 -/
theorem f2 (N : ℕ) : Forces 1821 N ↔ 9948123 ≤ N := by
  have := iff_of_upper 1821 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1821
