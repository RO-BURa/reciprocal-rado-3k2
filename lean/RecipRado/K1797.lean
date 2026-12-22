import RecipRado.Lower

/-! Certificate for k = 1797: every 2-colouring of [1, 9687627] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K1797

def cls : List Iden := [
  ⟨1, 3592, [(1, 2), (1796, 3592)]⟩,
  ⟨1, 2694, [(1, 3), (1796, 2694)]⟩,
  ⟨1, 10788, [(7, 12), (915, 3596), (875, 5394)]⟩,
  ⟨1, 2048, [(251, 1024), (1546, 2048)]⟩,
  ⟨1, 808200, [(1347, 1796), (450, 1800)]⟩,
  ⟨1, 1797, [(1797, 1797)]⟩,
  ⟨2, 10776, [(1, 3), (1796, 10776)]⟩,
  ⟨2, 1035072, [(432, 1728), (1296, 5391), (69, 7188)]⟩,
  ⟨2, 2901443388, [(449, 1796), (449, 1797), (899, 6462012)]⟩,
  ⟨2, 484111800, [(449, 1797), (450, 1800), (898, 6454824)]⟩,
  ⟨2, 3231006, [(898, 1797), (899, 3231006)]⟩,
  ⟨2, 3596, [(1, 1798), (1796, 3596)]⟩,
  ⟨2, 5394, [(450, 1798), (1347, 5394)]⟩,
  ⟨2, 2070144, [(1632, 3456), (104, 5391), (61, 7188)]⟩,
  ⟨2, 3594, [(1797, 3594)]⟩,
  ⟨3, 21552, [(1, 4), (1796, 21552)]⟩,
  ⟨3, 10776, [(1, 6), (1796, 10776)]⟩,
  ⟨3, 9682236, [(1, 12), (449, 1797), (1347, 9682236)]⟩,
  ⟨3, 1240016256, [(307, 1728), (266, 1797), (26, 3456), (1198, 9687627)]⟩,
  ⟨3, 10782, [(1, 1797), (896, 3594), (900, 10782)]⟩,
  ⟨3, 10788, [(2, 3596), (1795, 5394)]⟩,
  ⟨3, 5391, [(1797, 5391)]⟩,
  ⟨4, 21552, [(1, 6), (1796, 21552)]⟩,
  ⟨4, 10776, [(1, 2694), (447, 3592), (1349, 10776)]⟩,
  ⟨4, 19364472, [(898, 5391), (898, 10776), (1, 10782)]⟩,
  ⟨4, 7188, [(1797, 7188)]⟩,
  ⟨6, 43104, [(1, 8), (1796, 43104)]⟩,
  ⟨6, 21552, [(1795, 10776), (2, 21552)]⟩,
  ⟨6, 10782, [(1797, 10782)]⟩,
  ⟨8, 43104, [(1, 12), (1796, 43104)]⟩,
  ⟨8, 21552, [(897, 10776), (900, 21552)]⟩,
  ⟨12, 86208, [(1, 16), (1796, 86208)]⟩,
  ⟨12, 43104, [(1795, 21552), (2, 43104)]⟩,
  ⟨16, 86208, [(1, 24), (1796, 86208)]⟩,
  ⟨16, 43104, [(897, 21552), (900, 43104)]⟩,
  ⟨24, 172416, [(1, 32), (1796, 172416)]⟩,
  ⟨24, 86208, [(1795, 43104), (2, 86208)]⟩,
  ⟨32, 172416, [(1, 48), (1796, 172416)]⟩,
  ⟨32, 86208, [(897, 43104), (900, 86208)]⟩,
  ⟨48, 344832, [(1, 64), (1796, 344832)]⟩,
  ⟨48, 172416, [(1795, 86208), (2, 172416)]⟩,
  ⟨64, 344832, [(1, 96), (1796, 344832)]⟩,
  ⟨64, 172416, [(897, 86208), (900, 172416)]⟩,
  ⟨96, 689664, [(1, 128), (1796, 689664)]⟩,
  ⟨96, 344832, [(1795, 172416), (2, 344832)]⟩,
  ⟨128, 689664, [(1, 192), (1796, 689664)]⟩,
  ⟨128, 344832, [(897, 172416), (900, 344832)]⟩,
  ⟨192, 1379328, [(1, 256), (1796, 1379328)]⟩,
  ⟨192, 689664, [(1795, 344832), (2, 689664)]⟩,
  ⟨256, 1379328, [(1, 384), (1796, 1379328)]⟩,
  ⟨256, 689664, [(897, 344832), (900, 689664)]⟩,
  ⟨384, 2758656, [(1, 512), (1796, 2758656)]⟩,
  ⟨384, 1379328, [(1795, 689664), (2, 1379328)]⟩,
  ⟨512, 2758656, [(1, 768), (1796, 2758656)]⟩,
  ⟨512, 1379328, [(897, 689664), (900, 1379328)]⟩,
  ⟨768, 5517312, [(1, 1024), (1796, 5517312)]⟩,
  ⟨768, 2758656, [(1795, 1379328), (2, 2758656)]⟩,
  ⟨1024, 2758656, [(897, 1379328), (900, 2758656)]⟩,
  ⟨1536, 5517312, [(1795, 2758656), (2, 5517312)]⟩,
  ⟨1728, 3105216, [(1797, 3105216)]⟩,
  ⟨1796, 19364472, [(4, 10776), (8, 6454824), (1785, 9682236)]⟩,
  ⟨1798, 3231006, [(1797, 3231006)]⟩,
  ⟨2048, 5517312, [(897, 2758656), (900, 5517312)]⟩,
  ⟨3456, 6210432, [(1797, 6210432)]⟩,
  ⟨3594, 6462012, [(1, 3231006), (1796, 6462012)]⟩,
  ⟨5391, 9687627, [(1797, 9687627)]⟩
]

def tree : Tree := (.node 3 (.node 5391 (.leaf 21) (.node 9687627 (.node 10776 (.node 2 (.leaf 6) (.node 3594 (.node 6 (.leaf 16) (.node 10782 (.node 1797 (.leaf 19) (.node 1 (.node 2694 (.leaf 1) (.node 3231006 (.node 1798 (.leaf 61) (.node 3596 (.node 5394 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 43104 (.node 6 (.leaf 26) (.node 21552 (.node 4 (.leaf 15) (.node 10782 (.node 7188 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 86208 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 172416 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 344832 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 689664 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1379328 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2758656 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5517312 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2694 (.leaf 1) (.node 1797 (.leaf 5) (.node 3592 (.node 2 (.leaf 0) (.node 3231006 (.node 3594 (.node 1798 (.leaf 61) (.node 3596 (.node 5394 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 21552 (.leaf 15) (.node 7188 (.leaf 25) (.node 6 (.node 10782 (.leaf 28) (.node 12 (.node 16 (.node 86208 (.leaf 31) (.node 24 (.node 32 (.node 172416 (.leaf 35) (.node 48 (.node 64 (.node 344832 (.leaf 39) (.node 96 (.node 128 (.node 689664 (.leaf 43) (.node 192 (.node 256 (.node 1379328 (.leaf 47) (.node 384 (.node 512 (.node 2758656 (.leaf 51) (.node 768 (.node 1024 (.node 5517312 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 1797 (.node 9682236 (.leaf 17) (.node 2 (.node 3231006 (.leaf 10) (.node 3594 (.leaf 14) (.node 1798 (.node 3596 (.leaf 11) (.node 5394 (.leaf 12) (.node 6462012 (.node 1796 (.leaf 8) (.node 1800 (.node 6454824 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64)))) (.leaf 61)))) (.node 3592 (.node 1728 (.node 3456 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 10782 (.node 7188 (.node 6 (.leaf 28) (.node 21552 (.node 1 (.node 2694 (.leaf 1) (.node 1797 (.leaf 5) (.node 3592 (.node 2 (.leaf 0) (.node 3231006 (.node 3594 (.node 1798 (.leaf 61) (.node 3596 (.node 5394 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 1797 (.node 3594 (.leaf 19) (.node 2 (.node 3231006 (.leaf 10) (.node 1798 (.node 3596 (.leaf 11) (.node 5394 (.leaf 12) (.node 12 (.node 9682236 (.leaf 17) (.node 6462012 (.node 1796 (.leaf 8) (.node 1800 (.node 6454824 (.leaf 9) (.leaf 60)) (.leaf 4))) (.leaf 64))) (.leaf 2)))) (.leaf 61))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 21552 (.node 4 (.leaf 15) (.node 10782 (.node 7188 (.node 6 (.leaf 28) (.node 43104 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 86208 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 172416 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 344832 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 689664 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1379328 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2758656 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5517312 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 2694 (.leaf 1) (.node 1797 (.leaf 5) (.node 3592 (.node 2 (.leaf 0) (.node 3231006 (.node 3594 (.node 1798 (.leaf 61) (.node 3596 (.node 5394 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 65))) (.node 5391 (.node 9687627 (.leaf 65) (.node 10776 (.node 8 (.node 21552 (.leaf 30) (.node 4 (.node 10782 (.leaf 24) (.node 7188 (.leaf 25) (.node 6 (.node 43104 (.leaf 26) (.node 12 (.node 16 (.node 86208 (.leaf 31) (.node 24 (.node 32 (.node 172416 (.leaf 35) (.node 48 (.node 64 (.node 344832 (.leaf 39) (.node 96 (.node 128 (.node 689664 (.leaf 43) (.node 192 (.node 256 (.node 1379328 (.leaf 47) (.node 384 (.node 512 (.node 2758656 (.leaf 51) (.node 768 (.node 1024 (.node 5517312 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2694 (.node 1797 (.node 3592 (.leaf 23) (.node 2 (.node 3231006 (.leaf 10) (.node 3594 (.leaf 14) (.node 1798 (.node 3596 (.leaf 11) (.node 5394 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 43104 (.node 4 (.node 10782 (.leaf 24) (.node 7188 (.leaf 25) (.node 6 (.node 21552 (.leaf 22) (.node 1 (.node 1797 (.leaf 5) (.node 3594 (.node 2 (.leaf 14) (.node 3231006 (.node 1798 (.leaf 61) (.node 3596 (.node 5394 (.node 12 (.leaf 2) (.node 9682236 (.node 6462012 (.leaf 64) (.node 1796 (.node 1800 (.leaf 4) (.node 6454824 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 2694 (.node 1797 (.node 3592 (.leaf 23) (.node 2 (.node 3231006 (.leaf 10) (.node 3594 (.leaf 14) (.node 1798 (.node 3596 (.leaf 11) (.node 5394 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 21552 (.node 7188 (.node 6 (.leaf 27) (.node 10782 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 86208 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 172416 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 344832 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 689664 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 1379328 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 2758656 (.node 768 (.leaf 56) (.node 1024 (.leaf 57) (.node 5517312 (.node 1536 (.leaf 58) (.node 2048 (.leaf 62) (.node 1 (.node 1797 (.leaf 5) (.node 9682236 (.node 2 (.node 3592 (.leaf 0) (.node 1728 (.leaf 7) (.node 3456 (.leaf 13) (.leaf 18)))) (.node 3231006 (.node 3594 (.node 1798 (.leaf 61) (.node 3596 (.node 5394 (.node 6462012 (.leaf 64) (.node 1796 (.node 1800 (.leaf 4) (.node 6454824 (.leaf 60) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 21552 (.leaf 27) (.node 4 (.node 10782 (.leaf 24) (.node 7188 (.leaf 25) (.node 12 (.node 16 (.node 86208 (.leaf 31) (.node 24 (.node 32 (.node 172416 (.leaf 35) (.node 48 (.node 64 (.node 344832 (.leaf 39) (.node 96 (.node 128 (.node 689664 (.leaf 43) (.node 192 (.node 256 (.node 1379328 (.leaf 47) (.node 384 (.node 512 (.node 2758656 (.leaf 51) (.node 768 (.node 1024 (.node 5517312 (.leaf 55) (.node 1536 (.node 2048 (.node 1 (.leaf 3) (.node 2694 (.node 1797 (.node 3592 (.leaf 23) (.node 2 (.node 3231006 (.leaf 10) (.node 3594 (.leaf 14) (.node 1798 (.node 3596 (.leaf 11) (.node 5394 (.leaf 12) (.leaf 20))) (.leaf 61)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 62)) (.leaf 58))) (.leaf 57)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 3594 (.leaf 14) (.node 6 (.node 10782 (.leaf 28) (.node 1797 (.node 1 (.leaf 5) (.node 2694 (.node 3231006 (.leaf 10) (.node 1798 (.node 3596 (.leaf 11) (.node 5394 (.leaf 12) (.leaf 20))) (.leaf 61))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 1797 9687627 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(1797) = 9687627 -/
theorem f2 (N : ℕ) : Forces 1797 N ↔ 9687627 ≤ N := by
  have := iff_of_upper 1797 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K1797
