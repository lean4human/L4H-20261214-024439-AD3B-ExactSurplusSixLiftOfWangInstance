import Mathlib

open Finset

def wangWeights : Fin 3 → Fin 9 → ℕ :=
  ![![4703, 39948, 16687, 48865, 89337, 171359, 177245, 187496, 264359],
    ![58827, 9195, 99687, 40617, 49755, 144753, 199135, 194389, 203642],
    ![63340, 9132, 99455, 58774, 67906, 122166, 190130, 171985, 217114]]

def wangValue (i : Fin 3) (s : Finset (Fin 9)) : ℕ :=
  s.sum (wangWeights i)

def wangMask (m : ℕ) : Finset (Fin 9) :=
  univ.filter fun g => m.testBit g.val

def wangBundle (a : Fin 9 → Fin 3) (i : Fin 3) : Finset (Fin 9) :=
  univ.filter fun g => a g = i

def wangAllocation : Fin 9 → Fin 3 :=
  ![2, 2, 1, 2, 1, 0, 0, 1, 2]

theorem wangWeights_pos (i : Fin 3) (g : Fin 9) : 0 < wangWeights i g := by
  fin_cases i <;> fin_cases g <;> decide

theorem wangRowTotal (i : Fin 3) : wangValue i univ < 1200000 := by
  fin_cases i <;> decide

theorem wangRowOneMinimum (g : Fin 9) : 9195 ≤ wangWeights 1 g := by
  fin_cases g <;> decide

theorem wangSmallRowMinimum (i : Fin 3) (g : Fin 9) : 2 ≤ wangWeights i g := by
  fin_cases i <;> fin_cases g <;> decide

theorem wangLower (i j : Fin 3) (hij : i ≠ j) (t : Finset (Fin 9)) :
    let p := wangBundle wangAllocation i ∪ wangBundle wangAllocation j
    87151 * min (wangValue i (p ∩ t)) (wangValue i (p \ t))
      ≤ 88293 * wangValue i (wangBundle wangAllocation i) := by
  fin_cases i <;> fin_cases j <;> try contradiction
  all_goals
    revert t
    decide +kernel

inductive WangCertificate where
  | block (i j : Fin 3) (cut : ℕ)
  | split (good : Fin 9) (zero one two : WangCertificate)

def wangPossibleOwn (p : Fin 9 → Option (Fin 3)) (i : Fin 3) :
    Finset (Fin 9) := univ.filter fun g => p g = none ∨ p g = some i

def wangAssignedPool (p : Fin 9 → Option (Fin 3)) (i j : Fin 3) :
    Finset (Fin 9) := univ.filter fun g => p g = some i ∨ p g = some j

def WangCertificate.check (p : Fin 9 → Option (Fin 3)) : WangCertificate → Bool
  | .block i j cut =>
    let pool := wangAssignedPool p i j
    let t := wangMask cut
    let v := min (wangValue i (pool ∩ t)) (wangValue i (pool \ t))
    decide (i ≠ j ∧ 0 < v ∧ 88293 * wangValue i (wangPossibleOwn p i) ≤ 87151 * v)
  | .split g c0 c1 c2 =>
    c0.check (Function.update p g (some 0)) &&
      (c1.check (Function.update p g (some 1)) &&
        c2.check (Function.update p g (some 2)))

theorem WangCertificate.sound (c : WangCertificate)
    (a : Fin 9 → Fin 3) (p : Fin 9 → Option (Fin 3))
    (extendsPrefix : ∀ g i, p g = some i → a g = i)
    (valid : c.check p = true) :
    ∃ i j : Fin 3, ∃ s t : Finset (Fin 9),
      i ≠ j ∧ Disjoint s t ∧ s ⊆ wangBundle a i ∪ wangBundle a j ∧
      t ⊆ wangBundle a i ∪ wangBundle a j ∧
      0 < min (wangValue i s) (wangValue i t) ∧
      88293 * wangValue i (wangBundle a i) ≤ 87151 * min (wangValue i s) (wangValue i t) := by
  induction c generalizing p with
  | block i j cut =>
    have facts := of_decide_eq_true valid
    change i ≠ j ∧
      0 < min (wangValue i (wangAssignedPool p i j ∩ wangMask cut))
        (wangValue i (wangAssignedPool p i j \ wangMask cut)) ∧
      88293 * wangValue i (wangPossibleOwn p i) ≤
        87151 * min (wangValue i (wangAssignedPool p i j ∩ wangMask cut))
          (wangValue i (wangAssignedPool p i j \ wangMask cut)) at facts
    have poolSub : wangAssignedPool p i j ⊆ wangBundle a i ∪ wangBundle a j := by
      intro g h
      rw [wangAssignedPool, mem_filter] at h
      simpa only [mem_union, wangBundle, mem_filter, mem_univ, true_and] using
        h.2.imp (extendsPrefix g i) (extendsPrefix g j)
    have ownSub : wangBundle a i ⊆ wangPossibleOwn p i := by
      intro g hg
      simp only [wangBundle, mem_filter, mem_univ, true_and] at hg
      simp only [wangPossibleOwn, mem_filter, mem_univ, true_and]
      cases eq : p g with
      | none => exact Or.inl rfl
      | some k =>
        have hk := extendsPrefix g k eq
        exact Or.inr (congrArg some (hk.symm.trans hg))
    refine ⟨i,j,_,_,facts.1, ?_, inter_subset_left.trans poolSub,
      sdiff_subset.trans poolSub, facts.2.1, ?_⟩
    · rw [Finset.disjoint_left]
      intro g hg h
      exact (mem_sdiff.mp h).2 (mem_inter.mp hg).2
    · exact (Nat.mul_le_mul_left _ (sum_le_sum_of_subset ownSub)).trans facts.2.2
  | split g c0 c1 c2 ih0 ih1 ih2 =>
    simp only [check, Bool.and_eq_true] at valid
    have extend (x : Fin 3) (hx : a g = x) :
        ∀ h i, Function.update p g (some x) h = some i → a h = i := by
      intro h i hi
      by_cases eq : h = g
      · subst h
        simpa [Function.update_self, hx] using hi
      · rw [Function.update_of_ne eq] at hi
        exact extendsPrefix h i hi
    generalize eq : a g = x
    fin_cases x
    · exact ih0 _ (extend 0 eq) valid.1
    · exact ih1 _ (extend 1 eq) valid.2.1
    · exact ih2 _ (extend 2 eq) valid.2.2
