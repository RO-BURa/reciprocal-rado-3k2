import RecipRado.Lower

/-! Certificate for k = 957: every 2-colouring of [1, 2747547] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K957

def cls : List Iden := [
  ⟨1, 1912, [(1, 2), (956, 1912)]⟩,
  ⟨1, 1434, [(1, 3), (956, 1434)]⟩,
  ⟨1, 5748, [(7, 12), (495, 1916), (455, 2874)]⟩,
  ⟨1, 1024, [(67, 512), (890, 1024)]⟩,
  ⟨1, 229440, [(717, 956), (240, 960)]⟩,
  ⟨1, 957, [(957, 957)]⟩,
  ⟨2, 5736, [(1, 3), (956, 5736)]⟩,
  ⟨2, 275616, [(216, 864), (648, 2871), (93, 3828)]⟩,
  ⟨2, 438233268, [(239, 956), (239, 957), (479, 1833612)]⟩,
  ⟨2, 73191360, [(239, 957), (240, 960), (478, 1829784)]⟩,
  ⟨2, 916806, [(478, 957), (479, 916806)]⟩,
  ⟨2, 1916, [(1, 958), (956, 1916)]⟩,
  ⟨2, 2874, [(240, 958), (717, 2874)]⟩,
  ⟨2, 551232, [(768, 1728), (71, 2871), (118, 3828)]⟩,
  ⟨2, 1914, [(957, 1914)]⟩,
  ⟨3, 11472, [(1, 4), (956, 11472)]⟩,
  ⟨3, 5736, [(1, 6), (956, 5736)]⟩,
  ⟨3, 2744676, [(1, 12), (239, 957), (717, 2744676)]⟩,
  ⟨3, 175843008, [(114, 864), (177, 957), (28, 1728), (638, 2747547)]⟩,
  ⟨3, 5742, [(1, 957), (476, 1914), (480, 5742)]⟩,
  ⟨3, 5748, [(2, 1916), (955, 2874)]⟩,
  ⟨3, 2871, [(957, 2871)]⟩,
  ⟨4, 11472, [(1, 6), (956, 11472)]⟩,
  ⟨4, 5736, [(1, 1434), (237, 1912), (719, 5736)]⟩,
  ⟨4, 5489352, [(478, 2871), (478, 5736), (1, 5742)]⟩,
  ⟨4, 3828, [(957, 3828)]⟩,
  ⟨6, 22944, [(1, 8), (956, 22944)]⟩,
  ⟨6, 11472, [(955, 5736), (2, 11472)]⟩,
  ⟨6, 5742, [(957, 5742)]⟩,
  ⟨8, 22944, [(1, 12), (956, 22944)]⟩,
  ⟨8, 11472, [(477, 5736), (480, 11472)]⟩,
  ⟨12, 45888, [(1, 16), (956, 45888)]⟩,
  ⟨12, 22944, [(955, 11472), (2, 22944)]⟩,
  ⟨16, 45888, [(1, 24), (956, 45888)]⟩,
  ⟨16, 22944, [(477, 11472), (480, 22944)]⟩,
  ⟨24, 91776, [(1, 32), (956, 91776)]⟩,
  ⟨24, 45888, [(955, 22944), (2, 45888)]⟩,
  ⟨32, 91776, [(1, 48), (956, 91776)]⟩,
  ⟨32, 45888, [(477, 22944), (480, 45888)]⟩,
  ⟨48, 183552, [(1, 64), (956, 183552)]⟩,
  ⟨48, 91776, [(955, 45888), (2, 91776)]⟩,
  ⟨64, 183552, [(1, 96), (956, 183552)]⟩,
  ⟨64, 91776, [(477, 45888), (480, 91776)]⟩,
  ⟨96, 367104, [(1, 128), (956, 367104)]⟩,
  ⟨96, 183552, [(955, 91776), (2, 183552)]⟩,
  ⟨128, 367104, [(1, 192), (956, 367104)]⟩,
  ⟨128, 183552, [(477, 91776), (480, 183552)]⟩,
  ⟨192, 734208, [(1, 256), (956, 734208)]⟩,
  ⟨192, 367104, [(955, 183552), (2, 367104)]⟩,
  ⟨256, 734208, [(1, 384), (956, 734208)]⟩,
  ⟨256, 367104, [(477, 183552), (480, 367104)]⟩,
  ⟨384, 1468416, [(1, 512), (956, 1468416)]⟩,
  ⟨384, 734208, [(955, 367104), (2, 734208)]⟩,
  ⟨512, 734208, [(477, 367104), (480, 734208)]⟩,
  ⟨768, 1468416, [(955, 734208), (2, 1468416)]⟩,
  ⟨864, 826848, [(957, 826848)]⟩,
  ⟨956, 5489352, [(4, 5736), (8, 1829784), (945, 2744676)]⟩,
  ⟨958, 916806, [(957, 916806)]⟩,
  ⟨1024, 1468416, [(477, 734208), (480, 1468416)]⟩,
  ⟨1728, 1653696, [(957, 1653696)]⟩,
  ⟨1914, 1833612, [(1, 916806), (956, 1833612)]⟩,
  ⟨2871, 2747547, [(957, 2747547)]⟩
]

def tree : Tree := (.node 3 (.node 2871 (.leaf 21) (.node 2747547 (.node 5736 (.node 2 (.leaf 6) (.node 1914 (.node 6 (.leaf 16) (.node 5742 (.node 957 (.leaf 19) (.node 1 (.node 1434 (.leaf 1) (.node 916806 (.node 958 (.leaf 57) (.node 1916 (.node 2874 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 22944 (.node 6 (.leaf 26) (.node 11472 (.node 4 (.leaf 15) (.node 5742 (.node 3828 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 45888 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 91776 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 183552 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 367104 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 734208 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1468416 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 1434 (.leaf 1) (.node 957 (.leaf 5) (.node 1912 (.node 2 (.leaf 0) (.node 916806 (.node 1914 (.node 958 (.leaf 57) (.node 1916 (.node 2874 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 11472 (.leaf 15) (.node 3828 (.leaf 25) (.node 6 (.node 5742 (.leaf 28) (.node 12 (.node 16 (.node 45888 (.leaf 31) (.node 24 (.node 32 (.node 91776 (.leaf 35) (.node 48 (.node 64 (.node 183552 (.leaf 39) (.node 96 (.node 128 (.node 367104 (.leaf 43) (.node 192 (.node 256 (.node 734208 (.leaf 47) (.node 384 (.node 512 (.node 1468416 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 957 (.node 2744676 (.leaf 17) (.node 2 (.node 916806 (.leaf 10) (.node 1914 (.leaf 14) (.node 958 (.node 1916 (.leaf 11) (.node 2874 (.leaf 12) (.node 1833612 (.node 956 (.leaf 8) (.node 960 (.node 1829784 (.leaf 9) (.leaf 56)) (.leaf 4))) (.leaf 60)))) (.leaf 57)))) (.node 1912 (.node 864 (.node 1728 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 5742 (.node 3828 (.node 6 (.leaf 28) (.node 11472 (.node 1 (.node 1434 (.leaf 1) (.node 957 (.leaf 5) (.node 1912 (.node 2 (.leaf 0) (.node 916806 (.node 1914 (.node 958 (.leaf 57) (.node 1916 (.node 2874 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 957 (.node 1914 (.leaf 19) (.node 2 (.node 916806 (.leaf 10) (.node 958 (.node 1916 (.leaf 11) (.node 2874 (.leaf 12) (.node 12 (.node 2744676 (.leaf 17) (.node 1833612 (.node 956 (.leaf 8) (.node 960 (.node 1829784 (.leaf 9) (.leaf 56)) (.leaf 4))) (.leaf 60))) (.leaf 2)))) (.leaf 57))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 11472 (.node 4 (.leaf 15) (.node 5742 (.node 3828 (.node 6 (.leaf 28) (.node 22944 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 45888 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 91776 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 183552 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 367104 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 734208 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1468416 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 1434 (.leaf 1) (.node 957 (.leaf 5) (.node 1912 (.node 2 (.leaf 0) (.node 916806 (.node 1914 (.node 958 (.leaf 57) (.node 1916 (.node 2874 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 61))) (.node 2871 (.node 2747547 (.leaf 61) (.node 5736 (.node 8 (.node 11472 (.leaf 30) (.node 4 (.node 5742 (.leaf 24) (.node 3828 (.leaf 25) (.node 6 (.node 22944 (.leaf 26) (.node 12 (.node 16 (.node 45888 (.leaf 31) (.node 24 (.node 32 (.node 91776 (.leaf 35) (.node 48 (.node 64 (.node 183552 (.leaf 39) (.node 96 (.node 128 (.node 367104 (.leaf 43) (.node 192 (.node 256 (.node 734208 (.leaf 47) (.node 384 (.node 512 (.node 1468416 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 1434 (.node 957 (.node 1912 (.leaf 23) (.node 2 (.node 916806 (.leaf 10) (.node 1914 (.leaf 14) (.node 958 (.node 1916 (.leaf 11) (.node 2874 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 22944 (.node 4 (.node 5742 (.leaf 24) (.node 3828 (.leaf 25) (.node 6 (.node 11472 (.leaf 22) (.node 1 (.node 957 (.leaf 5) (.node 1914 (.node 2 (.leaf 14) (.node 916806 (.node 958 (.leaf 57) (.node 1916 (.node 2874 (.node 12 (.leaf 2) (.node 2744676 (.node 1833612 (.leaf 60) (.node 956 (.node 960 (.leaf 4) (.node 1829784 (.leaf 56) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 1434 (.node 957 (.node 1912 (.leaf 23) (.node 2 (.node 916806 (.leaf 10) (.node 1914 (.leaf 14) (.node 958 (.node 1916 (.leaf 11) (.node 2874 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 11472 (.node 3828 (.node 6 (.leaf 27) (.node 5742 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 45888 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 91776 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 183552 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 367104 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 734208 (.node 384 (.leaf 52) (.node 512 (.leaf 53) (.node 1468416 (.node 768 (.leaf 54) (.node 1024 (.leaf 58) (.node 1 (.node 957 (.leaf 5) (.node 2744676 (.node 2 (.node 1912 (.leaf 0) (.node 864 (.leaf 7) (.node 1728 (.leaf 13) (.leaf 18)))) (.node 916806 (.node 1914 (.node 958 (.leaf 57) (.node 1916 (.node 2874 (.node 1833612 (.leaf 60) (.node 956 (.node 960 (.leaf 4) (.node 1829784 (.leaf 56) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 11472 (.leaf 27) (.node 4 (.node 5742 (.leaf 24) (.node 3828 (.leaf 25) (.node 12 (.node 16 (.node 45888 (.leaf 31) (.node 24 (.node 32 (.node 91776 (.leaf 35) (.node 48 (.node 64 (.node 183552 (.leaf 39) (.node 96 (.node 128 (.node 367104 (.leaf 43) (.node 192 (.node 256 (.node 734208 (.leaf 47) (.node 384 (.node 512 (.node 1468416 (.leaf 51) (.node 768 (.node 1024 (.node 1 (.leaf 3) (.node 1434 (.node 957 (.node 1912 (.leaf 23) (.node 2 (.node 916806 (.leaf 10) (.node 1914 (.leaf 14) (.node 958 (.node 1916 (.leaf 11) (.node 2874 (.leaf 12) (.leaf 20))) (.leaf 57)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 58)) (.leaf 54))) (.leaf 53)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 1914 (.leaf 14) (.node 6 (.node 5742 (.leaf 28) (.node 957 (.node 1 (.leaf 5) (.node 1434 (.node 916806 (.leaf 10) (.node 958 (.node 1916 (.leaf 11) (.node 2874 (.leaf 12) (.leaf 20))) (.leaf 57))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 957 2747547 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(957) = 2747547 -/
theorem f2 (N : ℕ) : Forces 957 N ↔ 2747547 ≤ N := by
  have := iff_of_upper 957 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K957
