import WangCore

open Finset

abbrev LiftAgent (k : ℕ) := Fin 3 ⊕ Fin k
abbrev LiftGood (k : ℕ) := Fin 9 ⊕ Fin k

def liftRow {k : ℕ} (i : LiftAgent k) : Fin 3 :=
  i.elim id (fun _ => 1)

def liftWeights {k : ℕ} (i : LiftAgent k) (g : LiftGood k) : ℕ :=
  g.elim (wangWeights (liftRow i)) (fun _ => if liftRow i = 1 then 2000000 else 1)

def liftBundle {k : ℕ} (a : LiftGood k → LiftAgent k) (i : LiftAgent k) :
    Finset (LiftGood k) :=
  univ.filter (fun g => a g = i)

def liftValue {k : ℕ} (i : LiftAgent k) (s : Finset (LiftGood k)) : ℕ :=
  s.sum (liftWeights i)

def liftOldPart {k : ℕ} (s : Finset (LiftGood k)) : Finset (Fin 9) :=
  univ.filter (fun g => Sum.inl g ∈ s)

def liftOldSet {k : ℕ} (s : Finset (Fin 9)) : Finset (LiftGood k) :=
  s.map ⟨Sum.inl, Sum.inl_injective⟩

theorem liftWeights_pos {k : ℕ} (i : LiftAgent k) (g : LiftGood k) :
    0 < liftWeights i g := by
  cases g with
  | inl g => exact wangWeights_pos _ g
  | inr g =>
    unfold liftWeights
    dsimp only [Sum.elim_inr]
    split <;> decide

@[simp] theorem mem_liftBundle {k : ℕ} {a : LiftGood k → LiftAgent k} {i g} :
    g ∈ liftBundle a i ↔ a g = i := by simp [liftBundle]

@[simp] theorem inl_mem_liftOldSet {k : ℕ} (g : Fin 9) (s : Finset (Fin 9)) :
    Sum.inl g ∈ (liftOldSet s : Finset (LiftGood k)) ↔ g ∈ s := by
  simp [liftOldSet]

@[simp] theorem inr_notMem_liftOldSet {k : ℕ} (g : Fin k) (s : Finset (Fin 9)) :
    Sum.inr g ∉ (liftOldSet s : Finset (LiftGood k)) := by
  simp [liftOldSet]

@[simp] theorem mem_liftOldPart {k : ℕ} (g : Fin 9) (s : Finset (LiftGood k)) :
    g ∈ liftOldPart s ↔ Sum.inl g ∈ s := by simp [liftOldPart]

@[simp] theorem liftOldSet_value {k : ℕ} (i : LiftAgent k) (s : Finset (Fin 9)) :
    liftValue i (liftOldSet s) = wangValue (liftRow i) s := by
  simp [liftValue, liftOldSet, wangValue, liftWeights]

theorem liftOldSet_subset {k : ℕ} (s : Finset (LiftGood k)) :
    liftOldSet (liftOldPart s) ⊆ s := by
  intro g hg
  cases g <;> simpa using hg

theorem liftOldSet_eq_of_no_special {k : ℕ} (s : Finset (LiftGood k))
    (h : ∀ g : Fin k, Sum.inr g ∉ s) : liftOldSet (liftOldPart s) = s := by
  ext g
  cases g with
  | inl g => simp
  | inr g => simp [h]

theorem liftValue_mono {k : ℕ} (i : LiftAgent k) {s t : Finset (LiftGood k)} (h : s ⊆ t) :
    liftValue i s ≤ liftValue i t := sum_le_sum_of_subset h

theorem liftValue_oldPart_le {k : ℕ} (i : LiftAgent k) {s : Finset (LiftGood k)}
    (h : ∀ g : Fin k, Sum.inr g ∉ s) : liftValue i s < 1200000 := by
  rw [← liftOldSet_eq_of_no_special s h, liftOldSet_value]
  exact (sum_le_sum_of_subset (subset_univ _)).trans_lt (wangRowTotal _)

def liftPool {k : ℕ} (a : LiftGood k → LiftAgent k) (i j : LiftAgent k) :
    Finset (LiftGood k) := liftBundle a i ∪ liftBundle a j

def liftCutValue {k : ℕ} (a : LiftGood k → LiftAgent k)
    (i j : LiftAgent k) (cut : Finset (LiftGood k)) : ℕ :=
  min (liftValue i (liftPool a i j ∩ cut)) (liftValue i (liftPool a i j \ cut))

theorem liftBlock_of_parts {k : ℕ} {a : LiftGood k → LiftAgent k} {i j : LiftAgent k}
    {s t : Finset (LiftGood k)} (h : i ≠ j) (hd : Disjoint s t)
    (hs : s ⊆ liftPool a i j) (ht : t ⊆ liftPool a i j)
    (hpos : 0 < min (liftValue i s) (liftValue i t))
    (hle : 88293 * liftValue i (liftBundle a i) ≤ 87151 * min (liftValue i s) (liftValue i t)) :
    ∃ i j : LiftAgent k, ∃ cut : Finset (LiftGood k),
      i ≠ j ∧ 0 < liftCutValue a i j cut ∧
        88293 * liftValue i (liftBundle a i) ≤ 87151 * liftCutValue a i j cut := by
  have hleft : s ⊆ liftPool a i j ∩ s := fun g hg => mem_inter.mpr ⟨hs hg, hg⟩
  have hright : t ⊆ liftPool a i j \ s := by
    intro g hg
    exact mem_sdiff.mpr ⟨ht hg, fun hgs => Finset.disjoint_left.mp hd hgs hg⟩
  dsimp [liftCutValue]
  have hv := min_le_min (liftValue_mono i hleft) (liftValue_mono i hright)
  exact ⟨i, j, s, h, hpos.trans_le hv, hle.trans (Nat.mul_le_mul_left _ hv)⟩

def liftAllocation {k : ℕ} : LiftGood k → LiftAgent k :=
  Sum.map wangAllocation id

theorem liftAllocation_oldBundle {k : ℕ} (i : Fin 3) :
    liftBundle (liftAllocation : LiftGood k → LiftAgent k) (.inl i) =
      liftOldSet (wangBundle wangAllocation i) := by
  ext g
  cases g <;> simp [liftAllocation, wangBundle]

theorem liftAllocation_specialBundle {k : ℕ} (i : Fin k) :
    liftBundle liftAllocation (.inr i) = {Sum.inr i} := by
  ext g
  cases g <;> simp [liftAllocation]

theorem liftCutValue_le_of_singleton {k : ℕ} (i : LiftAgent k)
    (s cut : Finset (LiftGood k)) (g : LiftGood k) :
    min (liftValue i ((s ∪ {g}) ∩ cut)) (liftValue i ((s ∪ {g}) \ cut)) ≤ liftValue i s := by
  by_cases hg : g ∈ cut
  · refine min_le_of_right_le (liftValue_mono i ?_)
    intro x hx
    simp only [mem_sdiff, mem_union, mem_singleton] at hx
    exact hx.1.resolve_right (by rintro rfl; exact hx.2 hg)
  · refine min_le_of_left_le (liftValue_mono i ?_)
    intro x hx
    simp only [mem_inter, mem_union, mem_singleton] at hx
    exact hx.1.resolve_right (by rintro rfl; exact hg hx.2)

theorem liftLower {k : ℕ} (i j : LiftAgent k) (hij : i ≠ j)
    (cut : Finset (LiftGood k)) :
    87151 * liftCutValue liftAllocation i j cut ≤
      88293 * liftValue i (liftBundle liftAllocation i) := by
  unfold liftCutValue liftPool
  cases i with
  | inl i =>
    cases j with
    | inl j =>
      rw [liftAllocation_oldBundle, liftAllocation_oldBundle]
      have hpool :
          (liftOldSet (wangBundle wangAllocation i) ∪ liftOldSet (wangBundle wangAllocation j) :
            Finset (LiftGood k)) =
          liftOldSet (wangBundle wangAllocation i ∪ wangBundle wangAllocation j) := by
        ext g
        cases g <;> simp
      rw [hpool]
      have left (p : Finset (Fin 9)) :
          liftOldSet p ∩ cut = liftOldSet (p ∩ liftOldPart cut) := by
        ext g
        cases g <;> simp
      have right (p : Finset (Fin 9)) :
          liftOldSet p \ cut = liftOldSet (p \ liftOldPart cut) := by
        ext g
        cases g <;> simp
      simp only [left, right, liftOldSet_value]
      exact wangLower i j (by simpa using hij) (liftOldPart cut)
    | inr j =>
      rw [liftAllocation_specialBundle]
      have h := liftCutValue_le_of_singleton (.inl i) (liftBundle liftAllocation (.inl i)) cut (.inr j)
      omega
  | inr i =>
    rw [liftAllocation_specialBundle]
    have h := liftCutValue_le_of_singleton (.inr i) (liftBundle liftAllocation j) cut (.inr i)
    rw [union_comm] at h
    have hown : liftValue (.inr i) {Sum.inr i} = 2000000 := by simp [liftValue, liftWeights, liftRow]
    have hj : liftValue (.inr i) (liftBundle liftAllocation j) ≤ 2000000 := by
      cases j with
      | inl j =>
        rw [liftAllocation_oldBundle, liftOldSet_value]
        exact ((sum_le_sum_of_subset (subset_univ _)).trans_lt (wangRowTotal _)).le.trans (by decide)
      | inr j =>
        simp [liftAllocation_specialBundle, liftValue, liftWeights, liftRow]
    omega
