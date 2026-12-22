import RecipRado.Lower

/-! Certificate for k = 3977: every 2-colouring of [1, 47449587] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3977

def cls : List Iden := [
  ⟨1, 7952, [(1, 2), (3976, 7952)]⟩,
  ⟨1, 5964, [(1, 3), (3976, 5964)]⟩,
  ⟨1, 23868, [(7, 12), (2005, 7956), (1965, 11934)]⟩,
  ⟨1, 4096, [(119, 2048), (3858, 4096)]⟩,
  ⟨1, 95448, [(1930, 2328), (2018, 11931), (29, 15908)]⟩,
  ⟨1, 3956120, [(2982, 3976), (995, 3980)]⟩,
  ⟨1, 3977, [(3977, 3977)]⟩,
  ⟨2, 23856, [(1, 3), (3976, 23856)]⟩,
  ⟨2, 31451165928, [(994, 3976), (994, 3977), (1989, 31641012)]⟩,
  ⟨2, 31466978480, [(994, 3977), (995, 3980), (1988, 31625104)]⟩,
  ⟨2, 15820506, [(1988, 3977), (1989, 15820506)]⟩,
  ⟨2, 7956, [(1, 3978), (3976, 7956)]⟩,
  ⟨2, 11934, [(995, 3978), (2982, 11934)]⟩,
  ⟨2, 190896, [(1276, 4656), (2680, 11931), (21, 15908)]⟩,
  ⟨2, 1956684, [(1476, 5043), (2391, 11931), (110, 15908)]⟩,
  ⟨2, 7954, [(3977, 7954)]⟩,
  ⟨3, 47712, [(1, 4), (3976, 47712)]⟩,
  ⟨3, 23856, [(1, 6), (3976, 23856)]⟩,
  ⟨3, 47437656, [(1, 12), (994, 3977), (2982, 47437656)]⟩,
  ⟨3, 759193392, [(680, 2328), (176, 4656), (17, 5043), (3104, 47449587)]⟩,
  ⟨3, 23862, [(1, 3977), (1986, 7954), (1990, 23862)]⟩,
  ⟨3, 23868, [(2, 7956), (3975, 11934)]⟩,
  ⟨3, 11931, [(3977, 11931)]⟩,
  ⟨4, 47712, [(1, 6), (3976, 47712)]⟩,
  ⟨4, 23856, [(1, 5964), (992, 7952), (2984, 23856)]⟩,
  ⟨4, 94875312, [(1988, 11931), (1988, 23856), (1, 23862)]⟩,
  ⟨4, 15908, [(3977, 15908)]⟩,
  ⟨6, 95424, [(1, 8), (3976, 95424)]⟩,
  ⟨6, 47712, [(3975, 23856), (2, 47712)]⟩,
  ⟨6, 23862, [(3977, 23862)]⟩,
  ⟨8, 95424, [(1, 12), (3976, 95424)]⟩,
  ⟨8, 47712, [(1987, 23856), (1990, 47712)]⟩,
  ⟨12, 190848, [(1, 16), (3976, 190848)]⟩,
  ⟨12, 95424, [(3975, 47712), (2, 95424)]⟩,
  ⟨16, 190848, [(1, 24), (3976, 190848)]⟩,
  ⟨16, 95424, [(1987, 47712), (1990, 95424)]⟩,
  ⟨24, 381696, [(1, 32), (3976, 381696)]⟩,
  ⟨24, 190848, [(3975, 95424), (2, 190848)]⟩,
  ⟨32, 381696, [(1, 48), (3976, 381696)]⟩,
  ⟨32, 190848, [(1987, 95424), (1990, 190848)]⟩,
  ⟨48, 763392, [(1, 64), (3976, 763392)]⟩,
  ⟨48, 381696, [(3975, 190848), (2, 381696)]⟩,
  ⟨64, 763392, [(1, 96), (3976, 763392)]⟩,
  ⟨64, 381696, [(1987, 190848), (1990, 381696)]⟩,
  ⟨96, 1526784, [(1, 128), (3976, 1526784)]⟩,
  ⟨96, 763392, [(3975, 381696), (2, 763392)]⟩,
  ⟨128, 1526784, [(1, 192), (3976, 1526784)]⟩,
  ⟨128, 763392, [(1987, 381696), (1990, 763392)]⟩,
  ⟨192, 3053568, [(1, 256), (3976, 3053568)]⟩,
  ⟨192, 1526784, [(3975, 763392), (2, 1526784)]⟩,
  ⟨256, 3053568, [(1, 384), (3976, 3053568)]⟩,
  ⟨256, 1526784, [(1987, 763392), (1990, 1526784)]⟩,
  ⟨384, 6107136, [(1, 512), (3976, 6107136)]⟩,
  ⟨384, 3053568, [(3975, 1526784), (2, 3053568)]⟩,
  ⟨512, 6107136, [(1, 768), (3976, 6107136)]⟩,
  ⟨512, 3053568, [(1987, 1526784), (1990, 3053568)]⟩,
  ⟨768, 12214272, [(1, 1024), (3976, 12214272)]⟩,
  ⟨768, 6107136, [(3975, 3053568), (2, 6107136)]⟩,
  ⟨1024, 12214272, [(1, 1536), (3976, 12214272)]⟩,
  ⟨1024, 6107136, [(1987, 3053568), (1990, 6107136)]⟩,
  ⟨1536, 24428544, [(1, 2048), (3976, 24428544)]⟩,
  ⟨1536, 12214272, [(3975, 6107136), (2, 12214272)]⟩,
  ⟨2048, 12214272, [(1987, 6107136), (1990, 12214272)]⟩,
  ⟨2328, 9258456, [(3977, 9258456)]⟩,
  ⟨3072, 24428544, [(3975, 12214272), (2, 24428544)]⟩,
  ⟨3976, 94875312, [(4, 23856), (8, 31625104), (3965, 47437656)]⟩,
  ⟨3978, 15820506, [(3977, 15820506)]⟩,
  ⟨4096, 24428544, [(1987, 12214272), (1990, 24428544)]⟩,
  ⟨4656, 18516912, [(3977, 18516912)]⟩,
  ⟨5043, 20056011, [(3977, 20056011)]⟩,
  ⟨7954, 31641012, [(1, 15820506), (3976, 31641012)]⟩,
  ⟨11931, 47449587, [(3977, 47449587)]⟩
]

def tree : Tree := (.node 3 (.node 11931 (.leaf 22) (.node 47449587 (.node 23856 (.node 2 (.leaf 7) (.node 7954 (.node 6 (.leaf 17) (.node 23862 (.node 3977 (.leaf 20) (.node 1 (.node 5964 (.leaf 1) (.node 15820506 (.node 3978 (.leaf 66) (.node 7956 (.node 11934 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 95424 (.node 6 (.leaf 27) (.node 47712 (.node 4 (.leaf 16) (.node 23862 (.node 15908 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 190848 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 381696 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 763392 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1526784 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3053568 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 6107136 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 12214272 (.node 1536 (.leaf 61) (.node 2048 (.leaf 62) (.node 24428544 (.node 3072 (.leaf 64) (.node 4096 (.leaf 67) (.node 1 (.node 5964 (.leaf 1) (.node 3977 (.leaf 6) (.node 7952 (.node 2 (.leaf 0) (.node 15820506 (.node 7954 (.node 3978 (.leaf 66) (.node 7956 (.node 11934 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 3)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 47712 (.leaf 16) (.node 15908 (.leaf 26) (.node 6 (.node 23862 (.leaf 29) (.node 12 (.node 16 (.node 190848 (.leaf 32) (.node 24 (.node 32 (.node 381696 (.leaf 36) (.node 48 (.node 64 (.node 763392 (.leaf 40) (.node 96 (.node 128 (.node 1526784 (.leaf 44) (.node 192 (.node 256 (.node 3053568 (.leaf 48) (.node 384 (.node 512 (.node 6107136 (.leaf 52) (.node 768 (.node 1024 (.node 12214272 (.leaf 56) (.node 1536 (.node 2048 (.node 24428544 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 2328 (.node 3977 (.node 47437656 (.leaf 18) (.node 9258456 (.leaf 63) (.node 2 (.node 15820506 (.leaf 10) (.node 7954 (.leaf 15) (.node 3978 (.node 7956 (.leaf 11) (.node 11934 (.leaf 12) (.node 31641012 (.node 3976 (.leaf 8) (.node 3980 (.node 31625104 (.leaf 9) (.leaf 65)) (.leaf 5))) (.leaf 70)))) (.leaf 66)))) (.node 7952 (.node 4656 (.node 5043 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 4))) (.leaf 67)) (.leaf 64))) (.leaf 62)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 23862 (.node 15908 (.node 6 (.leaf 29) (.node 47712 (.node 1 (.node 5964 (.leaf 1) (.node 3977 (.leaf 6) (.node 7952 (.node 2 (.leaf 0) (.node 15820506 (.node 7954 (.node 3978 (.leaf 66) (.node 7956 (.node 11934 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 3977 (.node 7954 (.leaf 20) (.node 2 (.node 15820506 (.leaf 10) (.node 3978 (.node 7956 (.leaf 11) (.node 11934 (.leaf 12) (.node 12 (.node 47437656 (.leaf 18) (.node 31641012 (.node 3976 (.leaf 8) (.node 3980 (.node 31625104 (.leaf 9) (.leaf 65)) (.leaf 5))) (.leaf 70))) (.leaf 2)))) (.leaf 66))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 47712 (.node 4 (.leaf 16) (.node 23862 (.node 15908 (.node 6 (.leaf 29) (.node 95424 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 190848 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 381696 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 763392 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1526784 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3053568 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 6107136 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 12214272 (.node 1536 (.leaf 61) (.node 2048 (.leaf 62) (.node 24428544 (.node 3072 (.leaf 64) (.node 4096 (.leaf 67) (.node 1 (.node 5964 (.leaf 1) (.node 3977 (.leaf 6) (.node 7952 (.node 2 (.leaf 0) (.node 15820506 (.node 7954 (.node 3978 (.leaf 66) (.node 7956 (.node 11934 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 3)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 71))) (.node 11931 (.node 47449587 (.leaf 71) (.node 23856 (.node 8 (.node 47712 (.leaf 31) (.node 4 (.node 23862 (.leaf 25) (.node 15908 (.leaf 26) (.node 6 (.node 95424 (.leaf 27) (.node 12 (.node 16 (.node 190848 (.leaf 32) (.node 24 (.node 32 (.node 381696 (.leaf 36) (.node 48 (.node 64 (.node 763392 (.leaf 40) (.node 96 (.node 128 (.node 1526784 (.leaf 44) (.node 192 (.node 256 (.node 3053568 (.leaf 48) (.node 384 (.node 512 (.node 6107136 (.leaf 52) (.node 768 (.node 1024 (.node 12214272 (.leaf 56) (.node 1536 (.node 2048 (.node 24428544 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5964 (.node 3977 (.node 7952 (.leaf 24) (.node 2 (.node 15820506 (.leaf 10) (.node 7954 (.leaf 15) (.node 3978 (.node 7956 (.leaf 11) (.node 11934 (.leaf 12) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 67)) (.leaf 64))) (.leaf 62)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 95424 (.node 4 (.node 23862 (.leaf 25) (.node 15908 (.leaf 26) (.node 6 (.node 47712 (.leaf 23) (.node 1 (.node 3977 (.leaf 6) (.node 7954 (.node 2 (.leaf 15) (.node 15820506 (.node 3978 (.leaf 66) (.node 7956 (.node 11934 (.node 12 (.leaf 2) (.node 47437656 (.node 31641012 (.leaf 70) (.node 3976 (.node 3980 (.leaf 5) (.node 31625104 (.leaf 65) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 5964 (.node 3977 (.node 7952 (.leaf 24) (.node 2 (.node 15820506 (.leaf 10) (.node 7954 (.leaf 15) (.node 3978 (.node 7956 (.leaf 11) (.node 11934 (.leaf 12) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 47712 (.node 15908 (.node 6 (.leaf 28) (.node 23862 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 190848 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 381696 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 763392 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1526784 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3053568 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 6107136 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 12214272 (.node 1536 (.leaf 61) (.node 2048 (.leaf 62) (.node 24428544 (.node 3072 (.leaf 64) (.node 4096 (.leaf 67) (.node 1 (.node 2328 (.leaf 4) (.node 3977 (.leaf 6) (.node 47437656 (.node 9258456 (.node 2 (.node 7952 (.leaf 0) (.node 4656 (.leaf 13) (.node 5043 (.leaf 14) (.leaf 19)))) (.node 15820506 (.node 7954 (.node 3978 (.leaf 66) (.node 7956 (.node 11934 (.node 31641012 (.leaf 70) (.node 3976 (.node 3980 (.leaf 5) (.node 31625104 (.leaf 65) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 63)) (.leaf 18)))) (.leaf 3)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 47712 (.leaf 28) (.node 4 (.node 23862 (.leaf 25) (.node 15908 (.leaf 26) (.node 12 (.node 16 (.node 190848 (.leaf 32) (.node 24 (.node 32 (.node 381696 (.leaf 36) (.node 48 (.node 64 (.node 763392 (.leaf 40) (.node 96 (.node 128 (.node 1526784 (.leaf 44) (.node 192 (.node 256 (.node 3053568 (.leaf 48) (.node 384 (.node 512 (.node 6107136 (.leaf 52) (.node 768 (.node 1024 (.node 12214272 (.leaf 56) (.node 1536 (.node 2048 (.node 24428544 (.leaf 60) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5964 (.node 3977 (.node 7952 (.leaf 24) (.node 2 (.node 15820506 (.leaf 10) (.node 7954 (.leaf 15) (.node 3978 (.node 7956 (.leaf 11) (.node 11934 (.leaf 12) (.leaf 21))) (.leaf 66)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 67)) (.leaf 64))) (.leaf 62)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 7954 (.leaf 15) (.node 6 (.node 23862 (.leaf 29) (.node 3977 (.node 1 (.leaf 6) (.node 5964 (.node 15820506 (.leaf 10) (.node 3978 (.node 7956 (.leaf 11) (.node 11934 (.leaf 12) (.leaf 21))) (.leaf 66))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 3977 47449587 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3977) = 47449587 -/
theorem f2 (N : ℕ) : Forces 3977 N ↔ 47449587 ≤ N := by
  have := iff_of_upper 3977 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3977
