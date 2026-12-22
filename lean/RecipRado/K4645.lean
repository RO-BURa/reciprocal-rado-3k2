import RecipRado.Lower

/-! Certificate for k = 4645: every 2-colouring of [1, 64728075] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K4645

def cls : List Iden := [
  ⟨1, 9288, [(1, 2), (4644, 9288)]⟩,
  ⟨1, 6966, [(1, 3), (4644, 6966)]⟩,
  ⟨1, 27876, [(7, 12), (2339, 9292), (2299, 13938)]⟩,
  ⟨1, 2229600, [(1960, 2400), (2164, 13935), (521, 18580)]⟩,
  ⟨1, 8192, [(3547, 4096), (1098, 8192)]⟩,
  ⟨1, 5396328, [(3483, 4644), (1162, 4648)]⟩,
  ⟨1, 4645, [(4645, 4645)]⟩,
  ⟨2, 27864, [(1, 3), (4644, 27864)]⟩,
  ⟨2, 50110315740, [(1161, 4644), (1161, 4645), (2323, 43161340)]⟩,
  ⟨2, 25065943560, [(1161, 4645), (1162, 4648), (2322, 43142760)]⟩,
  ⟨2, 21580670, [(2322, 4645), (2323, 21580670)]⟩,
  ⟨2, 9292, [(1, 4646), (4644, 9292)]⟩,
  ⟨2, 13938, [(1162, 4646), (3483, 13938)]⟩,
  ⟨2, 4459200, [(1280, 4800), (2911, 13935), (454, 18580)]⟩,
  ⟨2, 55740, [(1549, 5574), (3092, 13935), (4, 18580)]⟩,
  ⟨2, 9290, [(4645, 9290)]⟩,
  ⟨3, 55728, [(1, 4), (4644, 55728)]⟩,
  ⟨3, 27864, [(1, 6), (4644, 27864)]⟩,
  ⟨3, 64714140, [(1, 12), (1161, 4645), (3483, 64714140)]⟩,
  ⟨3, 4142596800, [(681, 2400), (174, 4800), (74, 5574), (3716, 64728075)]⟩,
  ⟨3, 27870, [(1, 4645), (2320, 9290), (2324, 27870)]⟩,
  ⟨3, 27876, [(2, 9292), (4643, 13938)]⟩,
  ⟨3, 13935, [(4645, 13935)]⟩,
  ⟨4, 55728, [(1, 6), (4644, 55728)]⟩,
  ⟨4, 27864, [(1, 6966), (1159, 9288), (3485, 27864)]⟩,
  ⟨4, 129428280, [(2322, 13935), (2322, 27864), (1, 27870)]⟩,
  ⟨4, 18580, [(4645, 18580)]⟩,
  ⟨6, 111456, [(1, 8), (4644, 111456)]⟩,
  ⟨6, 55728, [(4643, 27864), (2, 55728)]⟩,
  ⟨6, 27870, [(4645, 27870)]⟩,
  ⟨8, 111456, [(1, 12), (4644, 111456)]⟩,
  ⟨8, 55728, [(2321, 27864), (2324, 55728)]⟩,
  ⟨12, 222912, [(1, 16), (4644, 222912)]⟩,
  ⟨12, 111456, [(4643, 55728), (2, 111456)]⟩,
  ⟨16, 222912, [(1, 24), (4644, 222912)]⟩,
  ⟨16, 111456, [(2321, 55728), (2324, 111456)]⟩,
  ⟨24, 445824, [(1, 32), (4644, 445824)]⟩,
  ⟨24, 222912, [(4643, 111456), (2, 222912)]⟩,
  ⟨32, 445824, [(1, 48), (4644, 445824)]⟩,
  ⟨32, 222912, [(2321, 111456), (2324, 222912)]⟩,
  ⟨48, 891648, [(1, 64), (4644, 891648)]⟩,
  ⟨48, 445824, [(4643, 222912), (2, 445824)]⟩,
  ⟨64, 891648, [(1, 96), (4644, 891648)]⟩,
  ⟨64, 445824, [(2321, 222912), (2324, 445824)]⟩,
  ⟨96, 1783296, [(1, 128), (4644, 1783296)]⟩,
  ⟨96, 891648, [(4643, 445824), (2, 891648)]⟩,
  ⟨128, 1783296, [(1, 192), (4644, 1783296)]⟩,
  ⟨128, 891648, [(2321, 445824), (2324, 891648)]⟩,
  ⟨192, 3566592, [(1, 256), (4644, 3566592)]⟩,
  ⟨192, 1783296, [(4643, 891648), (2, 1783296)]⟩,
  ⟨256, 3566592, [(1, 384), (4644, 3566592)]⟩,
  ⟨256, 1783296, [(2321, 891648), (2324, 1783296)]⟩,
  ⟨384, 7133184, [(1, 512), (4644, 7133184)]⟩,
  ⟨384, 3566592, [(4643, 1783296), (2, 3566592)]⟩,
  ⟨512, 7133184, [(1, 768), (4644, 7133184)]⟩,
  ⟨512, 3566592, [(2321, 1783296), (2324, 3566592)]⟩,
  ⟨768, 14266368, [(1, 1024), (4644, 14266368)]⟩,
  ⟨768, 7133184, [(4643, 3566592), (2, 7133184)]⟩,
  ⟨1024, 14266368, [(1, 1536), (4644, 14266368)]⟩,
  ⟨1024, 7133184, [(2321, 3566592), (2324, 7133184)]⟩,
  ⟨1536, 28532736, [(1, 2048), (4644, 28532736)]⟩,
  ⟨1536, 14266368, [(4643, 7133184), (2, 14266368)]⟩,
  ⟨2048, 28532736, [(1, 3072), (4644, 28532736)]⟩,
  ⟨2048, 14266368, [(2321, 7133184), (2324, 14266368)]⟩,
  ⟨2400, 11148000, [(4645, 11148000)]⟩,
  ⟨3072, 57065472, [(1, 4096), (4644, 57065472)]⟩,
  ⟨3072, 28532736, [(4643, 14266368), (2, 28532736)]⟩,
  ⟨4096, 28532736, [(2321, 14266368), (2324, 28532736)]⟩,
  ⟨4644, 129428280, [(4, 27864), (8, 43142760), (4633, 64714140)]⟩,
  ⟨4646, 21580670, [(4645, 21580670)]⟩,
  ⟨4800, 22296000, [(4645, 22296000)]⟩,
  ⟨5574, 25891230, [(4645, 25891230)]⟩,
  ⟨6144, 57065472, [(4643, 28532736), (2, 57065472)]⟩,
  ⟨8192, 57065472, [(2321, 28532736), (2324, 57065472)]⟩,
  ⟨9290, 43161340, [(1, 21580670), (4644, 43161340)]⟩,
  ⟨13935, 64728075, [(4645, 64728075)]⟩
]

def tree : Tree := (.node 3 (.node 13935 (.leaf 22) (.node 64728075 (.node 27864 (.node 2 (.leaf 7) (.node 9290 (.node 6 (.leaf 17) (.node 27870 (.node 4645 (.leaf 20) (.node 1 (.node 6966 (.leaf 1) (.node 21580670 (.node 4646 (.leaf 69) (.node 9292 (.node 13938 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 6))) (.leaf 29))) (.leaf 15))) (.node 8 (.node 111456 (.node 6 (.leaf 27) (.node 55728 (.node 4 (.leaf 16) (.node 27870 (.node 18580 (.node 12 (.leaf 30) (.node 16 (.leaf 35) (.node 222912 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 445824 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 891648 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1783296 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3566592 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 7133184 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 14266368 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 28532736 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 57065472 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 6966 (.leaf 1) (.node 4645 (.leaf 6) (.node 9288 (.node 2 (.leaf 0) (.node 21580670 (.node 9290 (.node 4646 (.leaf 69) (.node 9292 (.node 13938 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 26)) (.leaf 25))) (.leaf 28))) (.node 4 (.node 55728 (.leaf 16) (.node 18580 (.leaf 26) (.node 6 (.node 27870 (.leaf 29) (.node 12 (.node 16 (.node 222912 (.leaf 32) (.node 24 (.node 32 (.node 445824 (.leaf 36) (.node 48 (.node 64 (.node 891648 (.leaf 40) (.node 96 (.node 128 (.node 1783296 (.leaf 44) (.node 192 (.node 256 (.node 3566592 (.leaf 48) (.node 384 (.node 512 (.node 7133184 (.leaf 52) (.node 768 (.node 1024 (.node 14266368 (.leaf 56) (.node 1536 (.node 2048 (.node 28532736 (.leaf 60) (.node 3072 (.node 4096 (.node 57065472 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 2400 (.node 4645 (.node 64714140 (.leaf 18) (.node 11148000 (.leaf 64) (.node 2 (.node 21580670 (.leaf 10) (.node 9290 (.leaf 15) (.node 4646 (.node 9292 (.leaf 11) (.node 13938 (.leaf 12) (.node 43161340 (.node 4644 (.leaf 8) (.node 4648 (.node 43142760 (.leaf 9) (.leaf 68)) (.leaf 5))) (.leaf 74)))) (.leaf 69)))) (.node 9288 (.node 4800 (.node 5574 (.leaf 19) (.leaf 14)) (.leaf 13)) (.leaf 0))))) (.leaf 6)) (.leaf 3))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 28)))) (.node 27870 (.node 18580 (.node 6 (.leaf 29) (.node 55728 (.node 1 (.node 6966 (.leaf 1) (.node 4645 (.leaf 6) (.node 9288 (.node 2 (.leaf 0) (.node 21580670 (.node 9290 (.node 4646 (.leaf 69) (.node 9292 (.node 13938 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.node 4645 (.node 9290 (.leaf 20) (.node 2 (.node 21580670 (.leaf 10) (.node 4646 (.node 9292 (.leaf 11) (.node 13938 (.leaf 12) (.node 12 (.node 64714140 (.leaf 18) (.node 43161340 (.node 4644 (.leaf 8) (.node 4648 (.node 43142760 (.leaf 9) (.leaf 68)) (.leaf 5))) (.leaf 74))) (.leaf 2)))) (.leaf 69))) (.leaf 15))) (.leaf 6))) (.leaf 23))) (.leaf 26)) (.leaf 25)))) (.node 55728 (.node 4 (.leaf 16) (.node 27870 (.node 18580 (.node 6 (.leaf 29) (.node 111456 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 222912 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 445824 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 891648 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1783296 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3566592 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 7133184 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 14266368 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 28532736 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 57065472 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 6966 (.leaf 1) (.node 4645 (.leaf 6) (.node 9288 (.node 2 (.leaf 0) (.node 21580670 (.node 9290 (.node 4646 (.leaf 69) (.node 9292 (.node 13938 (.leaf 21) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 24)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 27))) (.leaf 26)) (.leaf 25))) (.leaf 31)))) (.leaf 75))) (.node 13935 (.node 64728075 (.leaf 75) (.node 27864 (.node 8 (.node 55728 (.leaf 31) (.node 4 (.node 27870 (.leaf 25) (.node 18580 (.leaf 26) (.node 6 (.node 111456 (.leaf 27) (.node 12 (.node 16 (.node 222912 (.leaf 32) (.node 24 (.node 32 (.node 445824 (.leaf 36) (.node 48 (.node 64 (.node 891648 (.leaf 40) (.node 96 (.node 128 (.node 1783296 (.leaf 44) (.node 192 (.node 256 (.node 3566592 (.leaf 48) (.node 384 (.node 512 (.node 7133184 (.leaf 52) (.node 768 (.node 1024 (.node 14266368 (.leaf 56) (.node 1536 (.node 2048 (.node 28532736 (.leaf 60) (.node 3072 (.node 4096 (.node 57065472 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 6966 (.node 4645 (.node 9288 (.leaf 24) (.node 2 (.node 21580670 (.leaf 10) (.node 9290 (.leaf 15) (.node 4646 (.node 9292 (.leaf 11) (.node 13938 (.leaf 12) (.leaf 21))) (.leaf 69)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 33))) (.leaf 29)))) (.leaf 16))) (.node 111456 (.node 4 (.node 27870 (.leaf 25) (.node 18580 (.leaf 26) (.node 6 (.node 55728 (.leaf 23) (.node 1 (.node 4645 (.leaf 6) (.node 9290 (.node 2 (.leaf 15) (.node 21580670 (.node 4646 (.leaf 69) (.node 9292 (.node 13938 (.node 12 (.leaf 2) (.node 64714140 (.node 43161340 (.leaf 74) (.node 4644 (.node 4648 (.leaf 5) (.node 43142760 (.leaf 68) (.leaf 9))) (.leaf 8))) (.leaf 18))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 20))) (.node 6966 (.node 4645 (.node 9288 (.leaf 24) (.node 2 (.node 21580670 (.leaf 10) (.node 9290 (.leaf 15) (.node 4646 (.node 9292 (.leaf 11) (.node 13938 (.leaf 12) (.leaf 21))) (.leaf 69)))) (.leaf 0))) (.leaf 6)) (.leaf 1)))) (.leaf 29)))) (.node 55728 (.node 18580 (.node 6 (.leaf 28) (.node 27870 (.node 12 (.leaf 33) (.node 16 (.leaf 35) (.node 222912 (.node 24 (.leaf 37) (.node 32 (.leaf 39) (.node 445824 (.node 48 (.leaf 41) (.node 64 (.leaf 43) (.node 891648 (.node 96 (.leaf 45) (.node 128 (.leaf 47) (.node 1783296 (.node 192 (.leaf 49) (.node 256 (.leaf 51) (.node 3566592 (.node 384 (.leaf 53) (.node 512 (.leaf 55) (.node 7133184 (.node 768 (.leaf 57) (.node 1024 (.leaf 59) (.node 14266368 (.node 1536 (.leaf 61) (.node 2048 (.leaf 63) (.node 28532736 (.node 3072 (.leaf 66) (.node 4096 (.leaf 67) (.node 57065472 (.node 6144 (.leaf 72) (.node 8192 (.leaf 73) (.node 1 (.node 2400 (.leaf 3) (.node 4645 (.leaf 6) (.node 64714140 (.node 11148000 (.node 2 (.node 9288 (.leaf 0) (.node 4800 (.leaf 13) (.node 5574 (.leaf 14) (.leaf 19)))) (.node 21580670 (.node 9290 (.node 4646 (.leaf 69) (.node 9292 (.node 13938 (.node 43161340 (.leaf 74) (.node 4644 (.node 4648 (.leaf 5) (.node 43142760 (.leaf 68) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 15)) (.leaf 10))) (.leaf 64)) (.leaf 18)))) (.leaf 4)))) (.leaf 65)))) (.leaf 60)))) (.leaf 56)))) (.leaf 52)))) (.leaf 48)))) (.leaf 44)))) (.leaf 40)))) (.leaf 36)))) (.leaf 32)))) (.leaf 29))) (.leaf 26)) (.leaf 16))) (.node 6 (.node 55728 (.leaf 28) (.node 4 (.node 27870 (.leaf 25) (.node 18580 (.leaf 26) (.node 12 (.node 16 (.node 222912 (.leaf 32) (.node 24 (.node 32 (.node 445824 (.leaf 36) (.node 48 (.node 64 (.node 891648 (.leaf 40) (.node 96 (.node 128 (.node 1783296 (.leaf 44) (.node 192 (.node 256 (.node 3566592 (.leaf 48) (.node 384 (.node 512 (.node 7133184 (.leaf 52) (.node 768 (.node 1024 (.node 14266368 (.leaf 56) (.node 1536 (.node 2048 (.node 28532736 (.leaf 60) (.node 3072 (.node 4096 (.node 57065472 (.leaf 65) (.node 6144 (.node 8192 (.node 1 (.leaf 4) (.node 6966 (.node 4645 (.node 9288 (.leaf 24) (.node 2 (.node 21580670 (.leaf 10) (.node 9290 (.leaf 15) (.node 4646 (.node 9292 (.leaf 11) (.node 13938 (.leaf 12) (.leaf 21))) (.leaf 69)))) (.leaf 0))) (.leaf 6)) (.leaf 1))) (.leaf 73)) (.leaf 72))) (.leaf 67)) (.leaf 66))) (.leaf 63)) (.leaf 61))) (.leaf 59)) (.leaf 57))) (.leaf 55)) (.leaf 53))) (.leaf 51)) (.leaf 49))) (.leaf 47)) (.leaf 45))) (.leaf 43)) (.leaf 41))) (.leaf 39)) (.leaf 37))) (.leaf 35)) (.leaf 30)))) (.leaf 16))) (.leaf 27)))) (.node 2 (.node 9290 (.leaf 15) (.node 6 (.node 27870 (.leaf 29) (.node 4645 (.node 1 (.leaf 6) (.node 6966 (.node 21580670 (.leaf 10) (.node 4646 (.node 9292 (.leaf 11) (.node 13938 (.leaf 12) (.leaf 21))) (.leaf 69))) (.leaf 1))) (.leaf 20))) (.leaf 17))) (.leaf 7)))) (.leaf 22)))

theorem upper : Forces 4645 64728075 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(4645) = 64728075 -/
theorem f2 (N : ℕ) : Forces 4645 N ↔ 64728075 ≤ N := by
  have := iff_of_upper 4645 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K4645
