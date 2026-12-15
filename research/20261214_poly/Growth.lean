/-
  The geometric inequalities are hypotheses. At scale R = 1 use
  floors of the two largest curvatures of the three obstacles.
  One section consists of k continuation steps followed by one exit.
-/

def weight (k : Nat) : Nat := (k+1)*(k+1)

structure Section (b c k d e : Nat) : Prop where
  ordered : b ≤ c
  progress : ∃ u : Nat, c ≤ u ∧ weight k * b ≤ u ∧ u ≤ d ∧ u + 3*b ≤ e

theorem exit_doubles {b c k d e : Nat} (h : Section b c k d e) :
    2*(b+c) ≤ d+e := by
  obtain ⟨u, hu, _, hd, he⟩ := h.progress
  omega

theorem exit_size {b c k d e : Nat} (h : Section b c k d e) :
    weight k * b ≤ d := by
  obtain ⟨_, _, hw, hd, _⟩ := h.progress
  exact Nat.le_trans hw hd

inductive Path : Nat → Nat → List Nat → Nat → Nat → Prop where
  | done (b c : Nat) : Path b c [] b c
  | step {b c k d e f g ks} : Section b c k d e →
      Path d e ks f g → Path b c (k :: ks) f g

def sizeCost : List Nat → Nat
  | [] => 1
  | k :: ks => sizeCost ks * weight k

theorem cost_bound {b c f g : Nat} {ks : List Nat} (p : Path b c ks f g) :
    sizeCost ks * b ≤ f ∧ 2 ^ ks.length * (b+c) ≤ f+g := by
  induction p with
  | done b c => simp [sizeCost]
  | @step b c k d e f g ks h _ ih =>
    constructor
    · rw [sizeCost, Nat.mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_left _ (exit_size h)) ih.left
    · rw [List.length_cons, Nat.pow_succ, Nat.mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_left _ (exit_doubles h)) ih.right

#print axioms exit_doubles
#print axioms exit_size
#print axioms cost_bound
