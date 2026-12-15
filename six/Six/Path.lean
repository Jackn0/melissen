import Six.IntervalScan
namespace MelissenBridge.Sweep
variable {n : ℕ} {y : Fin n → ℝ} {i j : Fin n} {s : Row n}

lemma pair_first (hj : j ∈ s) (sort : s.Pairwise fun a b => y a ≤ y b)
    (bound : ∀ k ∈ s, y i ≤ y k)
    (sep : ∀ k ∈ s, y i ≤ y k → y k ≤ y j → k = i ∨ k = j) :
    pair i j ∈ path (some i) s := by
  induction s with
  | nil => contradiction
  | cons a s ih =>
    simp only [path,List.mem_cons]
    obtain ⟨lo,ord⟩ := List.pairwise_cons.mp sort
    rcases List.mem_cons.mp hj with rfl|hj
    · exact .inl rfl
    rcases sep a (by simp) (bound a (by simp)) (lo j hj) with rfl|rfl
    · exact .inr (ih hj ord lo fun k hk => sep k (.tail _ hk))
    · exact .inl rfl

theorem pair_mem (l : Option (Fin n)) (ni : i ≠ j)
    (hi : i ∈ s) (hj : j ∈ s) (sort : s.Pairwise fun a b => y a ≤ y b)
    (sep : ∀ k ∈ s, min (y i) (y j) ≤ y k → y k ≤ max (y i) (y j) → k = i ∨ k = j) :
    pair i j ∈ path l s := by
  induction s generalizing l with
  | nil => contradiction
  | cons a s ih =>
    rw [path]
    apply List.mem_cons_of_mem
    obtain ⟨lo,ord⟩ := List.pairwise_cons.mp sort
    have tail := fun k (hk : k ∈ s) => sep k (.tail _ hk)
    rcases List.mem_cons.mp hi with rfl|hti
    · apply pair_first (List.mem_cons.mp hj |>.resolve_left (Ne.symm ni)) ord lo
      exact fun k h a b => tail k h ((min_le_left ..).trans a) (b.trans (le_max_right ..))
    rcases List.mem_cons.mp hj with rfl|hj
    · rw [pair_comm]
      apply pair_first hti ord lo
      exact fun k h a b => (tail k h ((min_le_right ..).trans a) (b.trans (le_max_left ..))).symm
    · exact ih _ hti hj ord tail

theorem right_mem (l : Option (Fin n)) (hi : i ∈ s)
    (sort : s.Pairwise fun a b => y a ≤ y b)
    (sep : ∀ k ∈ s, y i ≤ y k → k = i) : wall i 1 ∈ path l s := by
  induction s generalizing l with
  | nil => contradiction
  | cons a s ih =>
    rw [path]
    apply List.mem_cons_of_mem
    obtain ⟨lo,ord⟩ := List.pairwise_cons.mp sort
    by_cases h : i ∈ s
    · exact ih _ h ord fun k hk => sep k (.tail _ hk)
    obtain rfl := (List.mem_cons.mp hi).resolve_right h
    cases s with
    | nil => exact .head _
    | cons b t =>
      have hb : b ∈ b::t := .head _
      exact (h ((sep b (.tail _ hb) (lo _ hb)) ▸ hb)).elim

theorem left_mem (hi : i ∈ s) (sort : s.Pairwise fun a b => y a ≤ y b)
    (sep : ∀ k ∈ s, y k ≤ y i → k = i) : wall i 2 ∈ path none s := by
  cases s with
  | nil => contradiction
  | cons a s =>
    have ha : a = i := by
      rcases List.mem_cons.mp hi with h|h
      · exact h.symm
      · exact sep a (.head _) ((List.pairwise_cons.mp sort).1 i h)
    subst a
    exact .head _

end MelissenBridge.Sweep
