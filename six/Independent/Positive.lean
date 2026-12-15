import Independent.Review
/-! Strictly positive radii and invariance of the radius sequence.
This supplement is not an assumption in any of the main theorems. -/
namespace MelissenBridge.Ties
open Malfatti Triangle Six Model

lemma newest_positive {T : Triangle} {D : Disc} {s : List Disc}
    (h : Walk T (D::s)) (len : s.length < 6) : 0 < D.r := by
  cases h with
  | step prev best =>
    by_cases e : s.length = 0
    · have z := List.eq_nil_of_length_eq_zero e
      subst s
      rw [first_forced best]
      norm_num [incircle]
    have gp : 0 < gapR T := (wpos (T.pos 0)).trans_le (gap_upper T 0)
    have strict := (lt_add_of_pos_right (goal T s.length) (pow_pos gp 2)).trans_le
      (pay T s.length (by omega) len)
    have a := exact_value prev (by omega) (by omega)
    have b := exact_value (prev.step best) (by simp) (by simpa using len)
    simp only [area_cons,List.length_cons] at b
    by_contra! neg
    rw [best.1.1.antisymm neg |>.symm,zero_pow (by decide),add_zero,a] at b
    exact strict.ne b

end MelissenBridge.Ties

namespace MelissenBridge.PlaneProblem
open Malfatti Statement Six
variable {A B C : Plane} {l m : List Circle}

theorem positive (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l)
    (len : l.length ≤ 6) : ∀ D ∈ l, 0 < D.r := by
  obtain ⟨F,_⟩ := has_frame h
  induction w with
  | empty => simp
  | @step l D prev best ih =>
    rw [List.forall_mem_cons]
    simp only [List.length_cons] at len
    refine ⟨?_,ih (by omega)⟩
    have step := F.walk (prev.step best)
    rw [List.map_cons] at step
    have hp := Ties.newest_positive step (by rw [List.length_map];omega)
    rwa [F.proj_r,lt_div_iff₀ F.pos,zero_mul] at hp

lemma area_equal (h : AffineIndependent ℝ ![A,B,C])
    (w : Greedy A B C l) (v : Greedy A B C m)
    (e : l.length = m.length) (b : l.length ≤ 6) : total l = total m := by
  by_cases z : l.length = 0
  · rw [List.eq_nil_of_length_eq_zero z,List.eq_nil_of_length_eq_zero (e.symm.trans z)]
  rw [exact_area h w (by omega) b,exact_area h v (by omega) (by omega),e]

theorem same_radii (h : AffineIndependent ℝ ![A,B,C])
    (w : Greedy A B C l) (v : Greedy A B C m)
    (e : l.length = m.length) (b : l.length ≤ 6) : l.map Circle.r = m.map Circle.r := by
  induction w generalizing m with
  | empty =>
    rw [List.eq_nil_of_length_eq_zero e.symm]
  | @step l D prev best ih =>
    cases v with
    | empty => simp at e
    | @step m E past last =>
      have eq := area_equal h (prev.step best) (past.step last) e b
      simp only [List.length_cons,Nat.succ.injEq] at b e
      have sub := area_equal h prev past e (by omega)
      simp only [total,List.map_cons,List.sum_cons] at sub eq
      rw [sub,add_left_inj,mul_right_inj' Real.pi_ne_zero] at eq
      have r : D.r = E.r := (sq_eq_sq₀ best.1.1 last.1.1).mp eq
      rw [List.map_cons,List.map_cons,r,ih past e (by omega)]

end MelissenBridge.PlaneProblem

namespace IndexedPacking
open MelissenBridge.PlaneProblem
variable {A B C : Point} {n : ℕ} {c d : Fin n → Point} {r s : Fin n → ℝ}

theorem strictly_positive (h : AffineIndependent ℝ ![A,B,C]) (b : n ≤ 6)
    (w : Rule A B C c r) (i : Fin n) : 0 < r i := by
  have g := (indexed_equivalence c r).mp w
  apply positive h g (by simp [chronological,b]) ⟨c i,r i⟩
  rw [List.mem_reverse,chronological,List.mem_ofFn]
  exact ⟨i,rfl⟩

theorem unique_radii (h : AffineIndependent ℝ ![A,B,C]) (b : n ≤ 6)
    (w : Rule A B C c r) (v : Rule A B C d s) : r = s := by
  have q := same_radii h ((indexed_equivalence c r).mp w) ((indexed_equivalence d s).mp v)
    (by simp [chronological]) (by simp [chronological,b])
  simp only [chronological,List.map_reverse,List.map_ofFn,List.reverse_inj,Function.comp_def] at q
  exact List.ofFn_injective q

theorem nonincreasing (w : Rule A B C c r) : Antitone r := by
  intro i j le
  refine w.2 i (c j) (r j) (w.1.1 j) (w.1.2.1 j) ?_
  intro k lt
  exact w.1.2.2 j k (lt.trans_le le).ne'

/-- Strictly positive placements exist. All greedy runs have the same
(nonincreasing) radius sequence and beat all feasible competitors. -/
theorem positive_result (A B C : Point) (h : AffineIndependent ℝ ![A,B,C])
    (n : ℕ) (a : 1 ≤ n) (b : n ≤ 6) :
    (∃ (c : Fin n → Point) (r : Fin n → ℝ), Rule A B C c r ∧ ∀ i, 0 < r i) ∧
    ∀ (c : Fin n → Point) (r : Fin n → ℝ), Rule A B C c r →
      (∀ i, 0 < r i) ∧ Antitone r ∧
      (∀ (d : Fin n → Point) (s : Fin n → ℝ), Rule A B C d s → r = s) ∧
      ∀ (d : Fin n → Point) (s : Fin n → ℝ), Feasible A B C d s →
        ∑ i, Real.pi * s i ^ 2 ≤ ∑ i, Real.pi * r i ^ 2 := by
  obtain ⟨⟨c,r,w⟩,best⟩ := checked A B C h n a b
  exact ⟨⟨c,r,w,strictly_positive h b w⟩,fun d s v =>
    ⟨strictly_positive h b v,nonincreasing v,fun _ _ u => unique_radii h b v u,best d s v⟩⟩

end IndexedPacking
