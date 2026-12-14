import WangCore

def wangMissingData : List (ℕ × Fin 3 × ℕ) :=
  [(237, 2, 168),
  (245, 2, 161),
  (252, 0, 156),
  (253, 0, 157),
  (357, 2, 288),
  (365, 0, 269),
  (373, 0, 273),
  (380, 0, 276),
  (381, 0, 277),
  (429, 0, 269),
  (437, 0, 276),
  (444, 0, 280),
  (445, 0, 280),
  (453, 2, 261),
  (460, 0, 268),
  (461, 0, 269),
  (465, 0, 273),
  (468, 0, 276),
  (469, 0, 276),
  (473, 0, 280),
  (476, 0, 280),
  (477, 0, 280),
  (480, 0, 288),
  (481, 0, 288),
  (484, 0, 288),
  (485, 0, 288),
  (488, 0, 288),
  (489, 0, 288),
  (492, 0, 288),
  (493, 0, 288),
  (496, 0, 320),
  (497, 0, 321),
  (500, 0, 292),
  (501, 0, 385),
  (504, 0, 296),
  (505, 0, 296),
  (508, 0, 296),
  (509, 0, 296)]

open Finset

def wangMissingCheck (s : Finset (Fin 9)) (g : Fin 9) (w : ℕ × Fin 3 × ℕ) : Bool :=
  let (mask, i, c) := w
  let d := wangMask c
  let cut := min (wangValue i (s ∩ d)) (wangValue i (s \ d))
  decide (wangMask mask = s ∧ i ≠ 1 ∧ 0 < cut ∧
    88293 * wangValue i (univ \ (insert g s)) ≤ 87151 * cut)

private theorem wangMissingVerified (g : Fin 9) (s : Finset (Fin 9)) :
    g ∉ s →
      1142 * wangValue 1 s ≤ 87151 * wangWeights 1 g ∨
        wangMissingData.any (wangMissingCheck s g) = true := by
  fin_cases g
  all_goals
    revert s
    decide +kernel

theorem wangMissingUpper (g : Fin 9) (s : Finset (Fin 9)) (h : g ∉ s) :
    1142 * wangValue 1 s ≤ 87151 * wangWeights 1 g ∨
      ∃ i : Fin 3, ∃ d : Finset (Fin 9),
        i ≠ 1 ∧
        0 < min (wangValue i (s ∩ d)) (wangValue i (s \ d)) ∧
        88293 * wangValue i (univ \ insert g s)
          ≤ 87151 * min (wangValue i (s ∩ d)) (wangValue i (s \ d)) := by
  rcases wangMissingVerified g s h with h | h
  · exact Or.inl h
  · obtain ⟨⟨m,i,c⟩, _, check⟩ := List.any_eq_true.mp h
    have facts := of_decide_eq_true check
    exact Or.inr ⟨i, wangMask c, facts.2⟩
