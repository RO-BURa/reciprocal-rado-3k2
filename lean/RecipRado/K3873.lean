import RecipRado.Lower

/-! Certificate for k = 3873: every 2-colouring of [1, 45000387] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3873

def cls : List Iden := [
  ⟨1, 7744, [(1, 2), (3872, 7744)]⟩,
  ⟨1, 5808, [(1, 3), (3872, 5808)]⟩,
  ⟨1, 23244, [(7, 12), (1953, 7748), (1913, 11622)]⟩,
  ⟨1, 4096, [(223, 2048), (3650, 4096)]⟩,
  ⟨1, 3751968, [(2904, 3872), (969, 3876)]⟩,
  ⟨1, 3873, [(3873, 3873)]⟩,
  ⟨2, 23232, [(1, 3), (3872, 23232)]⟩,
  ⟨2, 4461696, [(864, 3456), (2592, 11619), (417, 15492)]⟩,
  ⟨2, 29047747872, [(968, 3872), (968, 3873), (1937, 30008004)]⟩,
  ⟨2, 9687581376, [(968, 3873), (969, 3876), (1936, 29992512)]⟩,
  ⟨2, 15004002, [(1936, 3873), (1937, 15004002)]⟩,
  ⟨2, 7748, [(1, 3874), (3872, 7748)]⟩,
  ⟨2, 11622, [(969, 3874), (2904, 11622)]⟩,
  ⟨2, 8923392, [(2880, 6912), (894, 11619), (99, 15492)]⟩,
  ⟨2, 7746, [(3873, 7746)]⟩,
  ⟨3, 46464, [(1, 4), (3872, 46464)]⟩,
  ⟨3, 23232, [(1, 6), (3872, 23232)]⟩,
  ⟨3, 44988768, [(1, 12), (968, 3873), (2904, 44988768)]⟩,
  ⟨3, 11520099072, [(450, 3456), (717, 3873), (124, 6912), (2582, 45000387)]⟩,
  ⟨3, 23238, [(1, 3873), (1934, 7746), (1938, 23238)]⟩,
  ⟨3, 23244, [(2, 7748), (3871, 11622)]⟩,
  ⟨3, 11619, [(3873, 11619)]⟩,
  ⟨4, 46464, [(1, 6), (3872, 46464)]⟩,
  ⟨4, 23232, [(1, 5808), (966, 7744), (2906, 23232)]⟩,
  ⟨4, 89977536, [(1936, 11619), (1936, 23232), (1, 23238)]⟩,
  ⟨4, 15492, [(3873, 15492)]⟩,
  ⟨6, 92928, [(1, 8), (3872, 92928)]⟩,
  ⟨6, 46464, [(3871, 23232), (2, 46464)]⟩,
  ⟨6, 23238, [(3873, 23238)]⟩,
  ⟨8, 92928, [(1, 12), (3872, 92928)]⟩,
  ⟨8, 46464, [(1935, 23232), (1938, 46464)]⟩,
  ⟨12, 185856, [(1, 16), (3872, 185856)]⟩,
  ⟨12, 92928, [(3871, 46464), (2, 92928)]⟩,
  ⟨16, 185856, [(1, 24), (3872, 185856)]⟩,
  ⟨16, 92928, [(1935, 46464), (1938, 92928)]⟩,
  ⟨24, 371712, [(1, 32), (3872, 371712)]⟩,
  ⟨24, 185856, [(3871, 92928), (2, 185856)]⟩,
  ⟨32, 371712, [(1, 48), (3872, 371712)]⟩,
  ⟨32, 185856, [(1935, 92928), (1938, 185856)]⟩,
  ⟨48, 743424, [(1, 64), (3872, 743424)]⟩,
  ⟨48, 371712, [(3871, 185856), (2, 371712)]⟩,
  ⟨64, 743424, [(1, 96), (3872, 743424)]⟩,
  ⟨64, 371712, [(1935, 185856), (1938, 371712)]⟩,
  ⟨96, 1486848, [(1, 128), (3872, 1486848)]⟩,
  ⟨96, 743424, [(3871, 371712), (2, 743424)]⟩,
  ⟨128, 1486848, [(1, 192), (3872, 1486848)]⟩,
  ⟨128, 743424, [(1935, 371712), (1938, 743424)]⟩,
  ⟨192, 2973696, [(1, 256), (3872, 2973696)]⟩,
  ⟨192, 1486848, [(3871, 743424), (2, 1486848)]⟩,
  ⟨256, 2973696, [(1, 384), (3872, 2973696)]⟩,
  ⟨256, 1486848, [(1935, 743424), (1938, 1486848)]⟩,
  ⟨384, 5947392, [(1, 512), (3872, 5947392)]⟩,
  ⟨384, 2973696, [(3871, 1486848), (2, 2973696)]⟩,
  ⟨512, 5947392, [(1, 768), (3872, 5947392)]⟩,
  ⟨512, 2973696, [(1935, 1486848), (1938, 2973696)]⟩,
  ⟨768, 11894784, [(1, 1024), (3872, 11894784)]⟩,
  ⟨768, 5947392, [(3871, 2973696), (2, 5947392)]⟩,
  ⟨1024, 11894784, [(1, 1536), (3872, 11894784)]⟩,
  ⟨1024, 5947392, [(1935, 2973696), (1938, 5947392)]⟩,
  ⟨1536, 23789568, [(1, 2048), (3872, 23789568)]⟩,
  ⟨1536, 11894784, [(3871, 5947392), (2, 11894784)]⟩,
  ⟨2048, 11894784, [(1935, 5947392), (1938, 11894784)]⟩,
  ⟨3072, 23789568, [(3871, 11894784), (2, 23789568)]⟩,
  ⟨3456, 13385088, [(3873, 13385088)]⟩,
  ⟨3872, 89977536, [(4, 23232), (8, 29992512), (3861, 44988768)]⟩,
  ⟨3874, 15004002, [(3873, 15004002)]⟩,
  ⟨4096, 23789568, [(1935, 11894784), (1938, 23789568)]⟩,
  ⟨6912, 26770176, [(3873, 26770176)]⟩,
  ⟨7746, 30008004, [(1, 15004002), (3872, 30008004)]⟩,
  ⟨11619, 45000387, [(3873, 45000387)]⟩
]

def tree : Tree := (.node 3 (.node 11619 (.leaf 21) (.node 45000387 (.node 23232 (.node 2 (.leaf 6) (.node 7746 (.node 6 (.leaf 16) (.node 23238 (.node 3873 (.leaf 19) (.node 1 (.node 5808 (.leaf 1) (.node 15004002 (.node 3874 (.leaf 65) (.node 7748 (.node 11622 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 92928 (.node 6 (.leaf 26) (.node 46464 (.node 4 (.leaf 15) (.node 23238 (.node 15492 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 185856 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 371712 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 743424 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1486848 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2973696 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5947392 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11894784 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23789568 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5808 (.leaf 1) (.node 3873 (.leaf 5) (.node 7744 (.node 2 (.leaf 0) (.node 15004002 (.node 7746 (.node 3874 (.leaf 65) (.node 7748 (.node 11622 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 46464 (.leaf 15) (.node 15492 (.leaf 25) (.node 6 (.node 23238 (.leaf 28) (.node 12 (.node 16 (.node 185856 (.leaf 31) (.node 24 (.node 32 (.node 371712 (.leaf 35) (.node 48 (.node 64 (.node 743424 (.leaf 39) (.node 96 (.node 128 (.node 1486848 (.leaf 43) (.node 192 (.node 256 (.node 2973696 (.leaf 47) (.node 384 (.node 512 (.node 5947392 (.leaf 51) (.node 768 (.node 1024 (.node 11894784 (.leaf 55) (.node 1536 (.node 2048 (.node 23789568 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3873 (.node 44988768 (.leaf 17) (.node 2 (.node 15004002 (.leaf 10) (.node 7746 (.leaf 14) (.node 3874 (.node 7748 (.leaf 11) (.node 11622 (.leaf 12) (.node 30008004 (.node 3872 (.leaf 8) (.node 3876 (.node 29992512 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7744 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 23238 (.node 15492 (.node 6 (.leaf 28) (.node 46464 (.node 1 (.node 5808 (.leaf 1) (.node 3873 (.leaf 5) (.node 7744 (.node 2 (.leaf 0) (.node 15004002 (.node 7746 (.node 3874 (.leaf 65) (.node 7748 (.node 11622 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3873 (.node 7746 (.leaf 19) (.node 2 (.node 15004002 (.leaf 10) (.node 3874 (.node 7748 (.leaf 11) (.node 11622 (.leaf 12) (.node 12 (.node 44988768 (.leaf 17) (.node 30008004 (.node 3872 (.leaf 8) (.node 3876 (.node 29992512 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 46464 (.node 4 (.leaf 15) (.node 23238 (.node 15492 (.node 6 (.leaf 28) (.node 92928 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 185856 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 371712 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 743424 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1486848 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2973696 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5947392 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11894784 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23789568 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5808 (.leaf 1) (.node 3873 (.leaf 5) (.node 7744 (.node 2 (.leaf 0) (.node 15004002 (.node 7746 (.node 3874 (.leaf 65) (.node 7748 (.node 11622 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 11619 (.node 45000387 (.leaf 69) (.node 23232 (.node 8 (.node 46464 (.leaf 30) (.node 4 (.node 23238 (.leaf 24) (.node 15492 (.leaf 25) (.node 6 (.node 92928 (.leaf 26) (.node 12 (.node 16 (.node 185856 (.leaf 31) (.node 24 (.node 32 (.node 371712 (.leaf 35) (.node 48 (.node 64 (.node 743424 (.leaf 39) (.node 96 (.node 128 (.node 1486848 (.leaf 43) (.node 192 (.node 256 (.node 2973696 (.leaf 47) (.node 384 (.node 512 (.node 5947392 (.leaf 51) (.node 768 (.node 1024 (.node 11894784 (.leaf 55) (.node 1536 (.node 2048 (.node 23789568 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5808 (.node 3873 (.node 7744 (.leaf 23) (.node 2 (.node 15004002 (.leaf 10) (.node 7746 (.leaf 14) (.node 3874 (.node 7748 (.leaf 11) (.node 11622 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 92928 (.node 4 (.node 23238 (.leaf 24) (.node 15492 (.leaf 25) (.node 6 (.node 46464 (.leaf 22) (.node 1 (.node 3873 (.leaf 5) (.node 7746 (.node 2 (.leaf 14) (.node 15004002 (.node 3874 (.leaf 65) (.node 7748 (.node 11622 (.node 12 (.leaf 2) (.node 44988768 (.node 30008004 (.leaf 68) (.node 3872 (.node 3876 (.leaf 4) (.node 29992512 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5808 (.node 3873 (.node 7744 (.leaf 23) (.node 2 (.node 15004002 (.leaf 10) (.node 7746 (.leaf 14) (.node 3874 (.node 7748 (.leaf 11) (.node 11622 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 46464 (.node 15492 (.node 6 (.leaf 27) (.node 23238 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 185856 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 371712 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 743424 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1486848 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2973696 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5947392 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11894784 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 23789568 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3873 (.leaf 5) (.node 44988768 (.node 2 (.node 7744 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 15004002 (.node 7746 (.node 3874 (.leaf 65) (.node 7748 (.node 11622 (.node 30008004 (.leaf 68) (.node 3872 (.node 3876 (.leaf 4) (.node 29992512 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 46464 (.leaf 27) (.node 4 (.node 23238 (.leaf 24) (.node 15492 (.leaf 25) (.node 12 (.node 16 (.node 185856 (.leaf 31) (.node 24 (.node 32 (.node 371712 (.leaf 35) (.node 48 (.node 64 (.node 743424 (.leaf 39) (.node 96 (.node 128 (.node 1486848 (.leaf 43) (.node 192 (.node 256 (.node 2973696 (.leaf 47) (.node 384 (.node 512 (.node 5947392 (.leaf 51) (.node 768 (.node 1024 (.node 11894784 (.leaf 55) (.node 1536 (.node 2048 (.node 23789568 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5808 (.node 3873 (.node 7744 (.leaf 23) (.node 2 (.node 15004002 (.leaf 10) (.node 7746 (.leaf 14) (.node 3874 (.node 7748 (.leaf 11) (.node 11622 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7746 (.leaf 14) (.node 6 (.node 23238 (.leaf 28) (.node 3873 (.node 1 (.leaf 5) (.node 5808 (.node 15004002 (.leaf 10) (.node 3874 (.node 7748 (.leaf 11) (.node 11622 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3873 45000387 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3873) = 45000387 -/
theorem f2 (N : ℕ) : Forces 3873 N ↔ 45000387 ≤ N := by
  have := iff_of_upper 3873 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3873
