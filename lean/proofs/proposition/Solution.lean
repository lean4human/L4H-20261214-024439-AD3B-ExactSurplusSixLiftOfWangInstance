import Target
import WangUpper

open Finset

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  let agents : LiftAgent k ≃ Fin (3 + k) := finSumFinEquiv
  let goods : LiftGood k ≃ Fin (9 + k) := finSumFinEquiv
  let weight (i : Fin (3 + k)) (g : Fin (9 + k)) :=
    liftWeights (agents.symm i) (goods.symm g)
  refine ⟨weight, fun _ _ => liftWeights_pos _ _, ?_, ?_⟩
  · intro i g
    show weight (Fin.castAdd k i) (Fin.castAdd k g) = wangWeights i g
    change weight (agents (.inl i)) (goods (.inl g)) = wangWeights i g
    simp [weight, liftWeights, liftRow]
  let lifted (a : Fin (9 + k) → Fin (3 + k)) (g : LiftGood k) := agents.symm (a (goods g))
  let liftedCut (cut : Fin (9 + k) → Bool) : Finset (LiftGood k) :=
    univ.filter fun g => cut (goods g) = true
  intro own part cutValue
  have own_eq (a : Fin (9 + k) → Fin (3 + k)) (i : Fin (3 + k)) :
      own a i = liftValue (agents.symm i) (liftBundle (lifted a) (agents.symm i)) := by
    unfold own liftValue
    apply Finset.sum_equiv goods.symm
    · intro g
      simp [lifted]
    · intro g hg
      rfl
  have part_eq (a : Fin (9 + k) → Fin (3 + k)) (i j : Fin (3 + k))
      (cut : Fin (9 + k) → Bool) (side : Bool) :
      part a i j cut side =
        liftValue (agents.symm i)
          (if side then liftPool (lifted a) (agents.symm i) (agents.symm j) ∩ liftedCut cut
           else liftPool (lifted a) (agents.symm i) (agents.symm j) \ liftedCut cut) := by
    unfold part liftValue
    apply Finset.sum_equiv goods.symm
    · intro g
      cases side <;> simp [lifted, liftedCut, liftPool]
    · intro g hg
      rfl
  have cut_eq (a : Fin (9 + k) → Fin (3 + k)) (i j : Fin (3 + k))
      (cut : Fin (9 + k) → Bool) :
      cutValue a i j cut =
        liftCutValue (lifted a) (agents.symm i) (agents.symm j) (liftedCut cut) := by
    unfold cutValue liftCutValue
    rw [part_eq, part_eq]
    rfl
  constructor
  · let a (g : Fin (9 + k)) : Fin (3 + k) := agents (liftAllocation (goods.symm g))
    have ha : lifted a = liftAllocation := by
      funext g
      simp [lifted, a]
    refine ⟨a, ?_⟩
    intro i j hij cut
    rw [own_eq, cut_eq, ha]
    exact liftLower _ _ (agents.symm.injective.ne hij) _
  · intro a
    obtain ⟨i,j,cut,hij,hpos,hle⟩ := liftUpper (lifted a)
    let cutBool (g : Fin (9 + k)) : Bool := decide (goods.symm g ∈ cut)
    have hc : liftedCut cutBool = cut := by
      ext g
      simp [liftedCut, cutBool]
    refine ⟨agents i, agents j, cutBool, agents.injective.ne hij, ?_, ?_⟩
    · rw [cut_eq, hc]
      simpa using hpos
    · rw [own_eq, cut_eq, hc]
      simpa using hle
