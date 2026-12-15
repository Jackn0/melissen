import Independent.Positive

/-! A finite test for alternative placements. A placement passes the greedy
rule iff it is feasible and matches the area formula at every prefix.
No candidate list and no guesses for the active constraints appear here. -/
namespace IndexedPacking
open MelissenBridge MelissenBridge.PlaneProblem
variable {A B C : Point} {n : ℕ}
variable {c : Fin n → Point} {r : Fin n → ℝ}

noncomputable def prefixArea (r : Fin n → ℝ) (k : ℕ) :=
  ((List.ofFn fun i => Real.pi * r i ^ 2).take k).sum

def past (c : Fin n → Point) (r : Fin n → ℝ) (k : ℕ) :=
  ((chronological c r).take k).reverse

lemma past_sum (k : ℕ) : total (past c r k) = prefixArea r k := by
  rw [total,past,List.map_reverse,List.sum_reverse,List.map_take,chronological,List.map_ofFn]
  rfl

lemma past_len {k : ℕ} (hk : k ≤ n) : (past c r k).length = k := by
  simp [past,chronological,List.length_take,min_eq_left hk]

lemma past_cons {k : ℕ} (hk : k < n) :
    past c r (k+1) = ⟨c ⟨k,hk⟩,r ⟨k,hk⟩⟩ :: past c r k := by
  have lt : k < (chronological c r).length := by simpa [chronological]
  rw [past,past,List.take_succ_eq_append_getElem lt,List.reverse_append]
  simp [chronological]

lemma past_allowed (h : Feasible A B C c r) (i : Fin n) :
    Allowed A B C (past c r i.val) ⟨c i,r i⟩ :=
  ⟨h.1 i,h.2.1 i,(prev_iff i c r).mpr (fun j lt => h.2.2 i j lt.ne')⟩

lemma past_greedy (w : Rule A B C c r) {k : ℕ} (hk : k ≤ n) :
    Greedy A B C (past c r k) := by
  induction k with
  | zero => simpa [past] using (Greedy.empty (A:=A) (B:=B) (C:=C))
  | succ k ih =>
    have lt : k < n := hk
    rw [past_cons lt]
    let i : Fin n := ⟨k,lt⟩
    refine .step (ih lt.le) ⟨past_allowed w.1 i,?_⟩
    intro E test
    exact w.2 i E.centre E.r test.1 test.2.1 ((prev_iff i c r).mp test.2.2)

lemma certify_step {l : List PlaneProblem.Circle} {D : PlaneProblem.Circle}
    (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l) (size : l.length < 6)
    (free : Allowed A B C l D)
    (eq : total (D::l) = Real.pi * radius A B C h ^ 2 * formula (shape A B C) (l.length+1)) :
    Biggest A B C l D := by
  obtain ⟨E,best⟩ := PlaneProblem.next h w size
  have z := exact_area h (w.step best) (by simp) (by simpa using size)
  rw [List.length_cons] at z
  rw [← z,total,total,List.map_cons,List.map_cons,List.sum_cons,List.sum_cons,
    add_left_inj,mul_right_inj' Real.pi_ne_zero] at eq
  have same : D.r = E.r := (sq_eq_sq₀ free.1 best.1.1).mp eq
  exact ⟨free, fun X hx => (best.2 X hx).trans_eq same.symm⟩

theorem greedy_iff_prefix (h : AffineIndependent ℝ ![A,B,C]) (b : n ≤ 6)
    (c : Fin n → Point) (r : Fin n → ℝ) :
    Rule A B C c r ↔ Feasible A B C c r ∧
      ∀ k : ℕ, 1 ≤ k → k ≤ n → prefixArea r k =
        Real.pi * radius A B C h ^ 2 * formula (shape A B C) k := by
  constructor
  · intro w
    refine ⟨w.1,?_⟩
    intro k pos le
    have len := past_len (c:=c) (r:=r) le
    have value := exact_area h (past_greedy w le) (by omega) (by omega)
    rwa [past_sum,len] at value
  · rintro ⟨safe,values⟩
    have all (k : ℕ) (le : k ≤ n) : Greedy A B C (past c r k) := by
      induction k with
      | zero => simpa [past] using (Greedy.empty (A:=A) (B:=B) (C:=C))
      | succ k ih =>
        have lt : k < n := le
        have len := past_len (c:=c) (r:=r) lt.le
        have prev := ih lt.le
        rw [past_cons lt]
        refine .step prev (certify_step h prev (by omega) (past_allowed safe ⟨k,lt⟩) ?_)
        rw [← past_cons lt,past_sum,len]
        exact values _ (by omega) le
    rw [indexed_equivalence]
    have fin := all n le_rfl
    simpa only [past,List.take_of_length_le
      (show (chronological c r).length ≤ n by simp [chronological])] using fin

end IndexedPacking
