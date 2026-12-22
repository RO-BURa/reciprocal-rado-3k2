import RecipRado.General.Double
import RecipRado.PrimePower.Fam.FamA1
import RecipRado.PrimePower.Fam.FamA7
import RecipRado.PrimePower.Fam.FamA13
import RecipRado.PrimePower.Fam.FamA19
import RecipRado.PrimePower.Fam.FamA25
import RecipRado.PrimePower.Fam.FamA31
import RecipRado.PrimePower.Fam.FamC9
import RecipRado.PrimePower.Fam.FamD5
import RecipRado.PrimePower.Fam.FamD11
import RecipRado.PrimePower.Fam.FamD17
import RecipRado.PrimePower.Fam.FamD23
import RecipRado.PrimePower.Fam.FamD27
import RecipRado.PrimePower.Fam.FamD29
import RecipRado.PrimePower.Fam.FamD35

/-! Upper bounds `f₂(k) ≤ w(k)` for odd k in residue classes mod 36 (from the case-H family certificates
and the reduction theorem).  Author: AI Assistant -/

namespace RecipRado.PrimePower
open RecipRado

theorem forces_of_caseH {k w : ℕ} (hk : 49 ≤ k) (hodd : k % 2 = 1) (hw : 3 * k ^ 2 ≤ w)
    (hH : ∀ c : ℕ → Bool, Gen.NoSol c k w → c 1 = true → c 2 = true → c 3 = false →
      c 4 = false → False) : Forces k w := by
  apply Gen.forces_of_noSol
  intro c h
  obtain ⟨a, b, d⟩ := Gen.reduce hk hodd (h.mono hw)
  by_cases e1 : c 1 = true
  · have e3 : c 3 = false := by cases h3 : c 3 <;> simp_all
    have e4 : c 4 = false := by cases h4 : c 4 <;> simp_all
    exact hH c h e1 (a.trans e1) e3 e4
  · have e1' : c 1 = false := by simpa using e1
    have e3 : c 3 = true := by cases h3 : c 3 <;> simp_all
    have e4 : c 4 = true := by cases h4 : c 4 <;> simp_all
    exact hH (fun x => !c x) h.neg (by simp [e1']) (by simp [a, e1']) (by simp [e3]) (by simp [e4])

theorem upper_FamA1 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 1) (hk0 : 37 ≤ k) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 1 := ⟨(k - 37) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 1) ^ 2 + ((36 * (s + 1) + 1) - 1) / 2 = (3888 * s ^ 2 + 8010 * s + 4125) := by
    have hp : (36 * (s + 1) + 1 - 1) / 2 = 18 * s + 18 := by omega
    rw [hp]; ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamA1.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamA7 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 7) (hk0 : 43 ≤ k) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 7 := ⟨(k - 43) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 7) ^ 2 + ((36 * (s + 1) + 7) - 1) / 2 = (3888 * s ^ 2 + 9306 * s + 5568) := by
    have hp : (36 * (s + 1) + 7 - 1) / 2 = 18 * s + 21 := by omega
    rw [hp]; ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamA7.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamA13 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 13) (hk0 : 49 ≤ k) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 13 := ⟨(k - 49) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 13) ^ 2 + ((36 * (s + 1) + 13) - 1) / 2 = (3888 * s ^ 2 + 10602 * s + 7227) := by
    have hp : (36 * (s + 1) + 13 - 1) / 2 = 18 * s + 24 := by omega
    rw [hp]; ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamA13.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamA19 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 19) (hk0 : 55 ≤ k) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 19 := ⟨(k - 55) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 19) ^ 2 + ((36 * (s + 1) + 19) - 1) / 2 = (3888 * s ^ 2 + 11898 * s + 9102) := by
    have hp : (36 * (s + 1) + 19 - 1) / 2 = 18 * s + 27 := by omega
    rw [hp]; ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamA19.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamA25 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 25) (hk0 : 61 ≤ k) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 25 := ⟨(k - 61) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 25) ^ 2 + ((36 * (s + 1) + 25) - 1) / 2 = (3888 * s ^ 2 + 13194 * s + 11193) := by
    have hp : (36 * (s + 1) + 25 - 1) / 2 = 18 * s + 30 := by omega
    rw [hp]; ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamA25.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamA31 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 31) (hk0 : 67 ≤ k) :
    Forces k (3 * k ^ 2 + (k - 1) / 2) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 31 := ⟨(k - 67) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 31) ^ 2 + ((36 * (s + 1) + 31) - 1) / 2 = (3888 * s ^ 2 + 14490 * s + 13500) := by
    have hp : (36 * (s + 1) + 31 - 1) / 2 = 18 * s + 33 := by omega
    rw [hp]; ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamA31.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamC9 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 9) (hk0 : 45 ≤ k) :
    Forces k (3 * k ^ 2 + k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 9 := ⟨(k - 45) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 9) ^ 2 + (36 * (s + 1) + 9) = (3888 * s ^ 2 + 9756 * s + 6120) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamC9.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD5 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 5) (hk0 : 41 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 5 := ⟨(k - 41) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 5) ^ 2 + 3 * (36 * (s + 1) + 5) = (3888 * s ^ 2 + 8964 * s + 5166) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD5.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD11 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 11) (hk0 : 47 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 11 := ⟨(k - 47) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 11) ^ 2 + 3 * (36 * (s + 1) + 11) = (3888 * s ^ 2 + 10260 * s + 6768) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD11.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD17 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 17) (hk0 : 53 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 17 := ⟨(k - 53) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 17) ^ 2 + 3 * (36 * (s + 1) + 17) = (3888 * s ^ 2 + 11556 * s + 8586) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD17.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD23 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 23) (hk0 : 59 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 23 := ⟨(k - 59) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 23) ^ 2 + 3 * (36 * (s + 1) + 23) = (3888 * s ^ 2 + 12852 * s + 10620) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD23.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD27 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 27) (hk0 : 63 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 27 := ⟨(k - 63) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 27) ^ 2 + 3 * (36 * (s + 1) + 27) = (3888 * s ^ 2 + 13716 * s + 12096) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD27.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD29 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 29) (hk0 : 29 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 0) + 29 := ⟨(k - 29) / 36, by omega⟩
  have hw : 3 * (36 * (s + 0) + 29) ^ 2 + 3 * (36 * (s + 0) + 29) = (3888 * s ^ 2 + 6372 * s + 2610) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD29.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

theorem upper_FamD35 (k : ℕ) (hk : 49 ≤ k) (hm : k % 36 = 35) (hk0 : 71 ≤ k) :
    Forces k (3 * k ^ 2 + 3 * k) := by
  obtain ⟨s, rfl⟩ : ∃ s, k = 36 * (s + 1) + 35 := ⟨(k - 71) / 36, by omega⟩
  have hw : 3 * (36 * (s + 1) + 35) ^ 2 + 3 * (36 * (s + 1) + 35) = (3888 * s ^ 2 + 15444 * s + 15336) := by
    ring
  rw [hw]
  refine forces_of_caseH hk (by omega) ?_ (fun c h e1 e2 e3 e4 => FamD35.caseH (s := s) h e1 e2 e3 e4)
  rw [← hw]; exact Nat.le_add_right _ _

end RecipRado.PrimePower
