# Write Summary.lean: oddNonPP = all odd non-prime-powers in [15, K], K = 549 (the general argument covers k > 549)
import sys
import glob, re, os
from sympy import factorint
ks=sorted(int(re.search(r'K(\d+)\.lean',f).group(1)) for f in glob.glob('../lean/RecipRado/K*.lean'))
allodd=[k for k in range(15,20002,2) if len(factorint(k))>1]
K=549
assert all(k in ks for k in allodd if k<=K)
lst=[k for k in allodd if k<=K]
imports='\n'.join(f'import RecipRado.K{k}' for k in lst)
src=f"""{imports}

/-! Summary: for every odd k with 15 ≤ k ≤ {K} that is not a prime power,
f₂(k) = 3k², i.e. every 2-colouring of [1,N] has a monochromatic solution of
1/x₁+⋯+1/x_k = 1/y iff N ≥ 3k².  Author: AI Assistant -/

set_option maxRecDepth 100000

namespace RecipRado

/-- The odd non-prime-power k in [15, {K}]. -/
def oddNonPP : List ℕ := [{', '.join(map(str,lst))}]

theorem f2_oddNonPP_all :
    oddNonPP.Forall (fun k => ∀ N : ℕ, Forces k N ↔ 3 * k * k ≤ N) :=
  ⟨{', '.join(f'RecipRado.K{k}.f2' for k in lst)}⟩

/-- Small coprime split test (the smaller factor of a coprime split of `k ≤ {K}` is `≤ 23`). -/
def ppFreeSmall (k : ℕ) : Bool :=
  (List.range 24).any (fun a => decide (1 < a) && k % a == 0 && Nat.gcd a (k / a) == 1 &&
    decide (1 < k / a) && decide (a < k / a))

theorem oddNonPP_eq : oddNonPP = (List.range {K+1}).filter
    (fun k => k % 2 == 1 && decide (15 ≤ k) && ppFreeSmall k) := by decide +kernel

theorem f2_oddNonPP (k : ℕ) (hk : k ∈ oddNonPP) (N : ℕ) : Forces k N ↔ 3 * k * k ≤ N :=
  (List.forall_iff_forall_mem.mp f2_oddNonPP_all) k hk N

end RecipRado
"""
open(sys.argv[1] if len(sys.argv) > 1 else '../lean/RecipRado/Summary.lean','w').write(src)
print('K =',K,'count',len(lst))
