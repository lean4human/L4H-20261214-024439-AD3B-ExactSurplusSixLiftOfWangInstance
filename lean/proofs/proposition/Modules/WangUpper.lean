import WangStructure
import WangBaseCertificate
import WangMissingData

open Finset

def wangRepresentative {k : ℕ} (d : LiftAgent k) (i : Fin 3) : LiftAgent k :=
  if i = 1 then d else .inl i

theorem wangRepresentative_row {k : ℕ} {d : LiftAgent k} (hd : liftRow d = 1) (i : Fin 3) :
    liftRow (wangRepresentative d i) = i := by
  by_cases h : i = 1
  · subst i
    simpa [wangRepresentative] using hd
  · simp [wangRepresentative, h, liftRow]

theorem wangRepresentative_injective {k : ℕ} {d : LiftAgent k} (hd : liftRow d = 1) :
    Function.Injective (wangRepresentative d) := by
  intro i j h
  simpa [wangRepresentative_row hd] using congrArg liftRow h

theorem wangRepresentative_free {k : ℕ} (a : LiftGood k → LiftAgent k) (d : LiftAgent k)
    (h : liftFree a = insert d liftSmall) (i : Fin 3) :
    wangRepresentative d i ∈ liftFree a := by
  rw [h]
  fin_cases i <;> simp [wangRepresentative, liftSmall]

theorem liftUpper {k : ℕ} (a : LiftGood k → LiftAgent k) : LiftBlocked a := by
  classical
  by_contra unblocked
  obtain ⟨d, drow, free⟩ := liftCore_exists a unblocked
  let rep := wangRepresentative d
  have inj : Function.Injective rep := wangRepresentative_injective drow
  have rrow (i : Fin 3) : liftRow (rep i) = i := wangRepresentative_row drow i
  have rfree (i : Fin 3) : rep i ∈ liftFree a := wangRepresentative_free a d free i
  have rmem (i : LiftAgent k) (hi : i ∈ liftFree a) : ∃ j, rep j = i := by
    rw [free, mem_insert] at hi
    rcases hi with rfl | hi
    · exact ⟨1, by simp [rep, wangRepresentative]⟩
    · simp [liftSmall] at hi
      rcases hi with rfl | rfl
      · exact ⟨0, by simp [rep, wangRepresentative]⟩
      · exact ⟨2, by simp [rep, wangRepresentative]⟩
  let old (i : Fin 3) := liftOldPart (liftBundle a (rep i))
  have rowValue (i : Fin 3) : liftValue (rep i) (liftBundle a (rep i)) = wangValue i (old i) := by
    rw [liftFree_value (rfree i), rrow]
  have repOne : rep 1 = d := by simp [rep, wangRepresentative]
  by_cases closed : ∀ g : Fin 9, a (Sum.inl g) ∈ liftFree a
  · let b (g : Fin 9) : Fin 3 := Classical.choose (rmem _ (closed g))
    have hba (g : Fin 9) : rep (b g) = a (.inl g) := Classical.choose_spec (rmem _ (closed g))
    have heq (i : Fin 3) : old i = wangBundle b i := by
      ext g
      simp only [old, mem_liftOldPart, mem_liftBundle, wangBundle, mem_filter, mem_univ, true_and]
      rw [← hba]
      exact inj.eq_iff
    obtain ⟨i,j,s,t,hij,hdt,hs,ht,hp,hbound⟩ := wangBaseUpper b
    have side (w : Finset (Fin 9)) (hw : w ⊆ wangBundle b i ∪ wangBundle b j) :
        liftOldSet w ⊆ liftPool a (rep i) (rep j) := by
      intro g hg
      cases g with
      | inr g => exact False.elim (inr_notMem_liftOldSet _ _ hg)
      | inl g =>
        have h := mem_union.mp (hw (inl_mem_liftOldSet _ _ |>.mp hg))
        simp only [← heq, old, mem_liftOldPart] at h
        exact mem_union.mpr h
    have hd : Disjoint (liftOldSet s : Finset (LiftGood k)) (liftOldSet t) := by
      rw [Finset.disjoint_left]
      intro g hgs hgt
      cases g with
      | inr g => exact inr_notMem_liftOldSet _ _ hgs
      | inl g =>
        exact Finset.disjoint_left.mp hdt ((inl_mem_liftOldSet _ _).mp hgs)
          ((inl_mem_liftOldSet _ _).mp hgt)
    apply unblocked
    apply liftBlock_of_parts (inj.ne hij) hd (side s hs) (side t ht)
    · simpa only [liftOldSet_value, rrow] using hp
    · simpa only [liftOldSet_value, rrow, rowValue, heq] using hbound
  · push Not at closed
    obtain ⟨g, hg⟩ := closed
    let j := a (.inl g)
    have hgj : ∃ f : Fin k, a (.inr f) = j := by
      simpa [mem_liftFree, j] using hg
    obtain ⟨f, hf⟩ := hgj
    have hgd : g ∉ old 1 := by
      intro h
      have he : a (.inl g) = rep 1 := mem_liftBundle.mp ((mem_liftOldPart _ _).mp h)
      exact hg (he.symm ▸ rfree 1)
    rcases wangMissingUpper g (old 1) hgd with h | ⟨i, cut, hi, hpos, hbound⟩
    · have hdj : rep 1 ≠ j := by
        intro h
        apply hg
        change j ∈ liftFree a
        rw [← h]
        exact rfree 1
      have hr : liftValue (rep 1) {Sum.inr f} = 2000000 := by
        simp [liftValue, liftWeights, rrow]
      have hval : liftWeights (rep 1) (.inl g) = wangWeights 1 g := by
        simp [liftWeights, rrow]
      have hs : ({Sum.inr f} : Finset (LiftGood k)) ⊆ liftPool a (rep 1) j :=
        singleton_subset_iff.mpr (mem_union_right _ (mem_liftBundle.mpr hf))
      have hgOwn : Sum.inl g ∉ liftBundle a (rep 1) := fun hgown =>
        hgd ((mem_liftOldPart _ _).mpr hgown)
      have ht : insert (Sum.inl g) (liftBundle a (rep 1)) ⊆ liftPool a (rep 1) j := by
        intro x hx
        rcases mem_insert.mp hx with rfl | hx
        · exact mem_union_right _ (mem_liftBundle.mpr rfl)
        · exact mem_union_left _ hx
      have hd : Disjoint ({Sum.inr f} : Finset (LiftGood k))
          (insert (Sum.inl g) (liftBundle a (rep 1))) := by
        simp [Finset.disjoint_singleton_left, mem_liftFree.mp (rfree 1) f]
      have hown : liftValue (rep 1) (liftBundle a (rep 1)) < 1200000 := by
        rw [rowValue]
        exact (sum_le_sum_of_subset (subset_univ _)).trans_lt (wangRowTotal 1)
      have hsum : liftValue (rep 1) (insert (Sum.inl g) (liftBundle a (rep 1))) =
          wangWeights 1 g + wangValue 1 (old 1) := by
        rw [show liftValue (rep 1) (insert (Sum.inl g) (liftBundle a (rep 1))) =
            liftWeights (rep 1) (.inl g) + liftValue (rep 1) (liftBundle a (rep 1)) by
          simp [liftValue, sum_insert hgOwn], hval, rowValue]
      have hweight := wangWeights_pos 1 g
      apply unblocked
      apply liftBlock_of_parts hdj hd hs ht
      · rw [hr, hsum, lt_min_iff]
        omega
      · rw [hr, hsum, rowValue]
        rw [rowValue] at hown
        omega
    · have sub : old i ⊆ univ \ insert g (old 1) := by
        intro x hx
        have hx' : a (.inl x) = rep i := mem_liftBundle.mp ((mem_liftOldPart _ _).mp hx)
        refine mem_sdiff.mpr ⟨mem_univ _, ?_⟩
        rcases Classical.em (x = g) with rfl | hne
        · exact fun _ => hg (hx'.symm ▸ rfree i)
        · intro hm
          have hm' : a (.inl x) = rep 1 :=
            mem_liftBundle.mp ((mem_liftOldPart _ _).mp ((mem_insert.mp hm).resolve_left hne))
          exact inj.ne hi (hx'.symm.trans hm')
      have side (s : Finset (Fin 9)) (hs : s ⊆ old 1) :
          liftOldSet s ⊆ liftPool a (rep i) (rep 1) := by
        intro x hx
        cases x with
        | inr x => exact False.elim (inr_notMem_liftOldSet _ _ hx)
        | inl x =>
          exact mem_union_right _ ((mem_liftOldPart _ _).mp (hs ((inl_mem_liftOldSet _ _).mp hx)))
      have hd : Disjoint (liftOldSet (old 1 ∩ cut) : Finset (LiftGood k))
          (liftOldSet (old 1 \ cut)) := by
        rw [Finset.disjoint_left]
        intro x hx hy
        cases x with
        | inr x => exact inr_notMem_liftOldSet _ _ hx
        | inl x =>
          exact (mem_sdiff.mp ((inl_mem_liftOldSet _ _).mp hy)).2
            (mem_inter.mp ((inl_mem_liftOldSet _ _).mp hx)).2
      apply unblocked
      apply liftBlock_of_parts (inj.ne hi) hd (side _ inter_subset_left) (side _ sdiff_subset)
      · simpa only [liftOldSet_value, rrow] using hpos
      · rw [rowValue]
        simp only [liftOldSet_value, rrow]
        exact (Nat.mul_le_mul_left _ (sum_le_sum_of_subset sub)).trans hbound
