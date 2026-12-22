import RecipRado.Lower

/-! Certificate for k = 3597: every 2-colouring of [1, 38815227] has a monochromatic solution.
Author: AI Assistant -/

set_option maxHeartbeats 4000000
set_option maxRecDepth 200000

namespace RecipRado.K3597

def cls : List Iden := [
  ⟨1, 7192, [(1, 2), (3596, 7192)]⟩,
  ⟨1, 5394, [(1, 3), (3596, 5394)]⟩,
  ⟨1, 21588, [(7, 12), (1815, 7196), (1775, 10794)]⟩,
  ⟨1, 4096, [(499, 2048), (3098, 4096)]⟩,
  ⟨1, 3236400, [(2697, 3596), (900, 3600)]⟩,
  ⟨1, 3597, [(3597, 3597)]⟩,
  ⟨2, 21576, [(1, 3), (3596, 21576)]⟩,
  ⟨2, 4143744, [(864, 3456), (2592, 10791), (141, 14388)]⟩,
  ⟨2, 23269726788, [(899, 3596), (899, 3597), (1799, 25884012)]⟩,
  ⟨2, 3880443600, [(899, 3597), (900, 3600), (1798, 25869624)]⟩,
  ⟨2, 12942006, [(1798, 3597), (1799, 12942006)]⟩,
  ⟨2, 7196, [(1, 3598), (3596, 7196)]⟩,
  ⟨2, 10794, [(900, 3598), (2697, 10794)]⟩,
  ⟨2, 8287488, [(3264, 6912), (200, 10791), (133, 14388)]⟩,
  ⟨2, 7194, [(3597, 7194)]⟩,
  ⟨3, 43152, [(1, 4), (3596, 43152)]⟩,
  ⟨3, 21576, [(1, 6), (3596, 21576)]⟩,
  ⟨3, 38804436, [(1, 12), (899, 3597), (2697, 38804436)]⟩,
  ⟨3, 9936698112, [(982, 3456), (133, 3597), (84, 6912), (2398, 38815227)]⟩,
  ⟨3, 21582, [(1, 3597), (1796, 7194), (1800, 21582)]⟩,
  ⟨3, 21588, [(2, 7196), (3595, 10794)]⟩,
  ⟨3, 10791, [(3597, 10791)]⟩,
  ⟨4, 43152, [(1, 6), (3596, 43152)]⟩,
  ⟨4, 21576, [(1, 5394), (897, 7192), (2699, 21576)]⟩,
  ⟨4, 77608872, [(1798, 10791), (1798, 21576), (1, 21582)]⟩,
  ⟨4, 14388, [(3597, 14388)]⟩,
  ⟨6, 86304, [(1, 8), (3596, 86304)]⟩,
  ⟨6, 43152, [(3595, 21576), (2, 43152)]⟩,
  ⟨6, 21582, [(3597, 21582)]⟩,
  ⟨8, 86304, [(1, 12), (3596, 86304)]⟩,
  ⟨8, 43152, [(1797, 21576), (1800, 43152)]⟩,
  ⟨12, 172608, [(1, 16), (3596, 172608)]⟩,
  ⟨12, 86304, [(3595, 43152), (2, 86304)]⟩,
  ⟨16, 172608, [(1, 24), (3596, 172608)]⟩,
  ⟨16, 86304, [(1797, 43152), (1800, 86304)]⟩,
  ⟨24, 345216, [(1, 32), (3596, 345216)]⟩,
  ⟨24, 172608, [(3595, 86304), (2, 172608)]⟩,
  ⟨32, 345216, [(1, 48), (3596, 345216)]⟩,
  ⟨32, 172608, [(1797, 86304), (1800, 172608)]⟩,
  ⟨48, 690432, [(1, 64), (3596, 690432)]⟩,
  ⟨48, 345216, [(3595, 172608), (2, 345216)]⟩,
  ⟨64, 690432, [(1, 96), (3596, 690432)]⟩,
  ⟨64, 345216, [(1797, 172608), (1800, 345216)]⟩,
  ⟨96, 1380864, [(1, 128), (3596, 1380864)]⟩,
  ⟨96, 690432, [(3595, 345216), (2, 690432)]⟩,
  ⟨128, 1380864, [(1, 192), (3596, 1380864)]⟩,
  ⟨128, 690432, [(1797, 345216), (1800, 690432)]⟩,
  ⟨192, 2761728, [(1, 256), (3596, 2761728)]⟩,
  ⟨192, 1380864, [(3595, 690432), (2, 1380864)]⟩,
  ⟨256, 2761728, [(1, 384), (3596, 2761728)]⟩,
  ⟨256, 1380864, [(1797, 690432), (1800, 1380864)]⟩,
  ⟨384, 5523456, [(1, 512), (3596, 5523456)]⟩,
  ⟨384, 2761728, [(3595, 1380864), (2, 2761728)]⟩,
  ⟨512, 5523456, [(1, 768), (3596, 5523456)]⟩,
  ⟨512, 2761728, [(1797, 1380864), (1800, 2761728)]⟩,
  ⟨768, 11046912, [(1, 1024), (3596, 11046912)]⟩,
  ⟨768, 5523456, [(3595, 2761728), (2, 5523456)]⟩,
  ⟨1024, 11046912, [(1, 1536), (3596, 11046912)]⟩,
  ⟨1024, 5523456, [(1797, 2761728), (1800, 5523456)]⟩,
  ⟨1536, 22093824, [(1, 2048), (3596, 22093824)]⟩,
  ⟨1536, 11046912, [(3595, 5523456), (2, 11046912)]⟩,
  ⟨2048, 11046912, [(1797, 5523456), (1800, 11046912)]⟩,
  ⟨3072, 22093824, [(3595, 11046912), (2, 22093824)]⟩,
  ⟨3456, 12431232, [(3597, 12431232)]⟩,
  ⟨3596, 77608872, [(4, 21576), (8, 25869624), (3585, 38804436)]⟩,
  ⟨3598, 12942006, [(3597, 12942006)]⟩,
  ⟨4096, 22093824, [(1797, 11046912), (1800, 22093824)]⟩,
  ⟨6912, 24862464, [(3597, 24862464)]⟩,
  ⟨7194, 25884012, [(1, 12942006), (3596, 25884012)]⟩,
  ⟨10791, 38815227, [(3597, 38815227)]⟩
]

def tree : Tree := (.node 3 (.node 10791 (.leaf 21) (.node 38815227 (.node 21576 (.node 2 (.leaf 6) (.node 7194 (.node 6 (.leaf 16) (.node 21582 (.node 3597 (.leaf 19) (.node 1 (.node 5394 (.leaf 1) (.node 12942006 (.node 3598 (.leaf 65) (.node 7196 (.node 10794 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 5))) (.leaf 28))) (.leaf 14))) (.node 8 (.node 86304 (.node 6 (.leaf 26) (.node 43152 (.node 4 (.leaf 15) (.node 21582 (.node 14388 (.node 12 (.leaf 29) (.node 16 (.leaf 34) (.node 172608 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 345216 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 690432 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1380864 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2761728 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5523456 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11046912 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22093824 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5394 (.leaf 1) (.node 3597 (.leaf 5) (.node 7192 (.node 2 (.leaf 0) (.node 12942006 (.node 7194 (.node 3598 (.leaf 65) (.node 7196 (.node 10794 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 25)) (.leaf 24))) (.leaf 27))) (.node 4 (.node 43152 (.leaf 15) (.node 14388 (.leaf 25) (.node 6 (.node 21582 (.leaf 28) (.node 12 (.node 16 (.node 172608 (.leaf 31) (.node 24 (.node 32 (.node 345216 (.leaf 35) (.node 48 (.node 64 (.node 690432 (.leaf 39) (.node 96 (.node 128 (.node 1380864 (.leaf 43) (.node 192 (.node 256 (.node 2761728 (.leaf 47) (.node 384 (.node 512 (.node 5523456 (.leaf 51) (.node 768 (.node 1024 (.node 11046912 (.leaf 55) (.node 1536 (.node 2048 (.node 22093824 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 3597 (.node 38804436 (.leaf 17) (.node 2 (.node 12942006 (.leaf 10) (.node 7194 (.leaf 14) (.node 3598 (.node 7196 (.leaf 11) (.node 10794 (.leaf 12) (.node 25884012 (.node 3596 (.leaf 8) (.node 3600 (.node 25869624 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68)))) (.leaf 65)))) (.node 7192 (.node 3456 (.node 6912 (.leaf 18) (.leaf 13)) (.leaf 7)) (.leaf 0)))) (.leaf 5))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 27)))) (.node 21582 (.node 14388 (.node 6 (.leaf 28) (.node 43152 (.node 1 (.node 5394 (.leaf 1) (.node 3597 (.leaf 5) (.node 7192 (.node 2 (.leaf 0) (.node 12942006 (.node 7194 (.node 3598 (.leaf 65) (.node 7196 (.node 10794 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.node 3597 (.node 7194 (.leaf 19) (.node 2 (.node 12942006 (.leaf 10) (.node 3598 (.node 7196 (.leaf 11) (.node 10794 (.leaf 12) (.node 12 (.node 38804436 (.leaf 17) (.node 25884012 (.node 3596 (.leaf 8) (.node 3600 (.node 25869624 (.leaf 9) (.leaf 64)) (.leaf 4))) (.leaf 68))) (.leaf 2)))) (.leaf 65))) (.leaf 14))) (.leaf 5))) (.leaf 22))) (.leaf 25)) (.leaf 24)))) (.node 43152 (.node 4 (.leaf 15) (.node 21582 (.node 14388 (.node 6 (.leaf 28) (.node 86304 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 172608 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 345216 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 690432 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1380864 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2761728 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5523456 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11046912 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22093824 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 5394 (.leaf 1) (.node 3597 (.leaf 5) (.node 7192 (.node 2 (.leaf 0) (.node 12942006 (.node 7194 (.node 3598 (.leaf 65) (.node 7196 (.node 10794 (.leaf 20) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 23)))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 26))) (.leaf 25)) (.leaf 24))) (.leaf 30)))) (.leaf 69))) (.node 10791 (.node 38815227 (.leaf 69) (.node 21576 (.node 8 (.node 43152 (.leaf 30) (.node 4 (.node 21582 (.leaf 24) (.node 14388 (.leaf 25) (.node 6 (.node 86304 (.leaf 26) (.node 12 (.node 16 (.node 172608 (.leaf 31) (.node 24 (.node 32 (.node 345216 (.leaf 35) (.node 48 (.node 64 (.node 690432 (.leaf 39) (.node 96 (.node 128 (.node 1380864 (.leaf 43) (.node 192 (.node 256 (.node 2761728 (.leaf 47) (.node 384 (.node 512 (.node 5523456 (.leaf 51) (.node 768 (.node 1024 (.node 11046912 (.leaf 55) (.node 1536 (.node 2048 (.node 22093824 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5394 (.node 3597 (.node 7192 (.leaf 23) (.node 2 (.node 12942006 (.leaf 10) (.node 7194 (.leaf 14) (.node 3598 (.node 7196 (.leaf 11) (.node 10794 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 32))) (.leaf 28)))) (.leaf 15))) (.node 86304 (.node 4 (.node 21582 (.leaf 24) (.node 14388 (.leaf 25) (.node 6 (.node 43152 (.leaf 22) (.node 1 (.node 3597 (.leaf 5) (.node 7194 (.node 2 (.leaf 14) (.node 12942006 (.node 3598 (.leaf 65) (.node 7196 (.node 10794 (.node 12 (.leaf 2) (.node 38804436 (.node 25884012 (.leaf 68) (.node 3596 (.node 3600 (.leaf 4) (.node 25869624 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 17))) (.leaf 12)) (.leaf 11))) (.leaf 10))) (.leaf 19))) (.node 5394 (.node 3597 (.node 7192 (.leaf 23) (.node 2 (.node 12942006 (.leaf 10) (.node 7194 (.leaf 14) (.node 3598 (.node 7196 (.leaf 11) (.node 10794 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1)))) (.leaf 28)))) (.node 43152 (.node 14388 (.node 6 (.leaf 27) (.node 21582 (.node 12 (.leaf 32) (.node 16 (.leaf 34) (.node 172608 (.node 24 (.leaf 36) (.node 32 (.leaf 38) (.node 345216 (.node 48 (.leaf 40) (.node 64 (.leaf 42) (.node 690432 (.node 96 (.leaf 44) (.node 128 (.leaf 46) (.node 1380864 (.node 192 (.leaf 48) (.node 256 (.leaf 50) (.node 2761728 (.node 384 (.leaf 52) (.node 512 (.leaf 54) (.node 5523456 (.node 768 (.leaf 56) (.node 1024 (.leaf 58) (.node 11046912 (.node 1536 (.leaf 60) (.node 2048 (.leaf 61) (.node 22093824 (.node 3072 (.leaf 62) (.node 4096 (.leaf 66) (.node 1 (.node 3597 (.leaf 5) (.node 38804436 (.node 2 (.node 7192 (.leaf 0) (.node 3456 (.leaf 7) (.node 6912 (.leaf 13) (.leaf 18)))) (.node 12942006 (.node 7194 (.node 3598 (.leaf 65) (.node 7196 (.node 10794 (.node 25884012 (.leaf 68) (.node 3596 (.node 3600 (.leaf 4) (.node 25869624 (.leaf 64) (.leaf 9))) (.leaf 8))) (.leaf 12)) (.leaf 11))) (.leaf 14)) (.leaf 10))) (.leaf 17))) (.leaf 3)))) (.leaf 59)))) (.leaf 55)))) (.leaf 51)))) (.leaf 47)))) (.leaf 43)))) (.leaf 39)))) (.leaf 35)))) (.leaf 31)))) (.leaf 28))) (.leaf 25)) (.leaf 15))) (.node 6 (.node 43152 (.leaf 27) (.node 4 (.node 21582 (.leaf 24) (.node 14388 (.leaf 25) (.node 12 (.node 16 (.node 172608 (.leaf 31) (.node 24 (.node 32 (.node 345216 (.leaf 35) (.node 48 (.node 64 (.node 690432 (.leaf 39) (.node 96 (.node 128 (.node 1380864 (.leaf 43) (.node 192 (.node 256 (.node 2761728 (.leaf 47) (.node 384 (.node 512 (.node 5523456 (.leaf 51) (.node 768 (.node 1024 (.node 11046912 (.leaf 55) (.node 1536 (.node 2048 (.node 22093824 (.leaf 59) (.node 3072 (.node 4096 (.node 1 (.leaf 3) (.node 5394 (.node 3597 (.node 7192 (.leaf 23) (.node 2 (.node 12942006 (.leaf 10) (.node 7194 (.leaf 14) (.node 3598 (.node 7196 (.leaf 11) (.node 10794 (.leaf 12) (.leaf 20))) (.leaf 65)))) (.leaf 0))) (.leaf 5)) (.leaf 1))) (.leaf 66)) (.leaf 62))) (.leaf 61)) (.leaf 60))) (.leaf 58)) (.leaf 56))) (.leaf 54)) (.leaf 52))) (.leaf 50)) (.leaf 48))) (.leaf 46)) (.leaf 44))) (.leaf 42)) (.leaf 40))) (.leaf 38)) (.leaf 36))) (.leaf 34)) (.leaf 29)))) (.leaf 15))) (.leaf 26)))) (.node 2 (.node 7194 (.leaf 14) (.node 6 (.node 21582 (.leaf 28) (.node 3597 (.node 1 (.leaf 5) (.node 5394 (.node 12942006 (.leaf 10) (.node 3598 (.node 7196 (.leaf 11) (.node 10794 (.leaf 12) (.leaf 20))) (.leaf 65))) (.leaf 1))) (.leaf 19))) (.leaf 16))) (.leaf 6)))) (.leaf 21)))

theorem upper : Forces 3597 38815227 :=
  forces_of_cert cls tree (by decide +kernel) (by decide +kernel)

/-- f₂(3597) = 38815227 -/
theorem f2 (N : ℕ) : Forces 3597 N ↔ 38815227 ≤ N := by
  have := iff_of_upper 3597 (by norm_num) upper N
  norm_num at this ⊢
  exact this

end RecipRado.K3597
