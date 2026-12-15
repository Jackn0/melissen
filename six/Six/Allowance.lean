import Six.Scale

namespace MelissenBridge.Model
open Malfatti Triangle Six
noncomputable section

/-- The same expression as in the greedy traversal, generalized to all its
nonempty prefixes. Only indices through six will be used. -/
def goal (T : Triangle) (n : ℕ) :=
  if n = 6 then six T else if n = 5 then five T else greedyArea T n

lemma lower (T : Triangle) (n : ℕ) : greedyArea T n ≤ goal T n := by
  unfold goal
  split
  · subst n; exact le_max_left _ _
  split
  · subst n; exact le_max_left _ _
  exact le_rfl

lemma chain_bound (T : Triangle) (m : Counts) {k : ℕ} (total : (∑ j, m j) = k) :
    chainArea T m ≤ greedyArea T (k+1) := by
  obtain ⟨u,run⟩ := run_exists T k
  obtain ⟨len,_,cut⟩ := run.inv
  exact (cut_dominates cut m (total.trans len.symm)).trans_eq run.exact_area

lemma early (T : Triangle) (k : ℕ) (h : k ≤ 2) :
    greedyArea T (k+1) + gapR T ^ 2 ≤ greedyArea T (k+2) := by
  obtain ⟨m,run⟩ := run_exists T k
  obtain ⟨a,peak⟩ := peak_exists T
  obtain ⟨i,b⟩ := gap_lt_some_head T m (by rw [run.inv.1];exact h) a
  have v : gapR T^2 ≤ value T i (m i) := by
    rw [peak_val peak,w,← pow_mul,value,← pow_mul, Nat.mul_comm 4,pow_mul (T.t i)]
    exact pow_le_pow_left₀ (gap_pos (T.pos a)).le b.le _
  have c := chain_bound T (inc m i) (k:=k+1) (by rw [inc_sum,run.inv.1])
  rw [inc_area,run.exact_area] at c
  exact (add_le_add_right v _).trans c

theorem pay (T : Triangle) (n : ℕ) (pos : 1 ≤ n) (lt : n < 6) :
    goal T n + gapR T ^ 2 ≤ goal T (n+1) := by
  by_cases s : n = 5
  · subst n; exact le_max_right _ _
  by_cases j : n = 4
  · subst n; exact le_max_right _ _
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  subst n
  have a : goal T (k+1) = greedyArea T (k+1) := by simp only [goal,s,lt.ne,↓reduceIte]
  rw [a]
  exact (early T k (by omega)).trans (lower T _)

/-- Any valid allocation of corner-chain discs, with all other costs bounded
by the largest side gap, can be charged to the greedy prefix. -/
theorem allowance (T : Triangle) (m : Counts) (l : ℕ)
    (size : (∑ i, m i) + 1 + l ≤ 6) :
    chainArea T m + l * gapR T ^ 2 ≤ goal T ((∑ i, m i) + 1 + l) := by
  induction l with
  | zero =>
    simp only [Nat.cast_zero,zero_mul,add_zero]
    exact (chain_bound T m rfl).trans (lower T _)
  | succ l ih =>
    have b := pay T ((∑ i, m i) + 1 + l) (by omega) (by omega)
    rw [Nat.cast_succ,add_mul,one_mul,← add_assoc]
    exact (add_le_add_left (ih (by omega)) _).trans b

lemma gap_upper (T : Triangle) (i : Fin 3) : w (T.t i) ≤ gapR T :=
  Finset.le_sup' (f := fun j => w (T.t j)) (Finset.mem_univ i)

lemma pad_cost (T : Triangle) (i : Fin 3) (j : ℕ) (b : Bool) :
    (pad T i j b).r ^ 2 ≤ gapR T ^ 2 := by
  rw [pad,scale_r,extra_r]
  have p := wpos (T.pos i)
  apply pow_le_pow_left₀ (mul_nonneg (pow_nonneg (sq_nonneg _) _) p.le)
  exact (mul_le_of_le_one_left p.le
    (pow_le_one₀ (sq_nonneg _) (pow_le_one₀ (T.pos i).le (T.lt_one i).le))).trans (gap_upper T i)

lemma node_cost (T : Triangle) (i : Fin 3) (j : ℕ) :
    (node T i (j+1)).r ^ 2 = value T i j := by
  rw [node,scale_r,value]
  simp only [incircle,mul_one,← pow_mul]; ring

end
end MelissenBridge.Model
