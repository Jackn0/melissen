import T.ThirteenChoices

namespace IndexedPacking
open MelissenBridge MelissenBridge.PlaneProblem

variable {A B C : Point} {n m : ℕ} {c : Fin n → Point} {r : Fin n → ℝ}
  {d : Fin m → Point} {s : Fin m → ℝ}

theorem prefix_rule (w : Rule A B C c r) {k : ℕ} (h : k ≤ n) :
    Rule A B C (fun i => c (Fin.castLE h i)) (fun i => r (Fin.castLE h i)) := by
  refine ⟨⟨fun _ => w.1.1 _,fun _ => w.1.2.1 _,fun i j ne =>
    w.1.2.2 _ _ (by intro e;apply ne;exact Fin.ext (congrArg (fun a : Fin n => a.val) e))⟩,?_⟩
  intro i x y hy inc dis
  apply w.2 (Fin.castLE h i) x y hy inc
  intro j lt
  have l : j.val < i.val := lt
  exact dis ⟨j.val,l.trans i.isLt⟩ l

theorem same_prefix_area (h : AffineIndependent ℝ ![A,B,C])
    (w : Rule A B C c r) (v : Rule A B C d s) (e : n = m) (hi : n ≤ 13) :
    ∑ i, Real.pi * r i ^ 2 = ∑ j, Real.pi * s j ^ 2 := by
  obtain ⟨F,_⟩ := has_frame h
  rw [← indexed_total c r,← indexed_total d s,F.sum_scale,F.sum_scale]
  have a := F.walk ((indexed_equivalence c r).mp w)
  have b := F.walk ((indexed_equivalence d s).mp v)
  rw [Series.equal_area a b (by simp [chronological,e]) (by simpa [chronological])]

theorem same_radius (h : AffineIndependent ℝ ![A,B,C])
    (w : Rule A B C c r) (v : Rule A B C d s)
    (i : Fin n) (j : Fin m) (eq : i.val = j.val) (hi : i.val < 13) : r i = s j := by
  have hn : i.val+1 ≤ n := i.isLt
  have hm : i.val+1 ≤ m := eq.symm ▸ j.isLt
  have a := same_prefix_area h (prefix_rule w hn) (prefix_rule v hm) rfl hi
  have b := same_prefix_area h (prefix_rule w (Nat.le_of_succ_le hn))
    (prefix_rule v (Nat.le_of_succ_le hm)) rfl (by omega)
  rw [Fin.sum_univ_castSucc,Fin.sum_univ_castSucc] at a
  have ni : Fin.castLE hn (Fin.last i.val) = i := Fin.ext rfl
  have mj : Fin.castLE hm (Fin.last i.val) = j := Fin.ext eq
  rw [ni,mj] at a
  have step := add_left_cancel (b ▸ a)
  have e := mul_left_cancel₀ Real.pi_pos.ne' step
  exact (sq_eq_sq₀ (w.1.1 i) (v.1.1 j)).mp e

theorem all_choices_through_thirteen (h : AffineIndependent ℝ ![A,B,C]) :
    (∀ k : ℕ, ∃ (c : Fin k → Point) (r : Fin k → ℝ),
      Rule A B C c r ∧ ∀ i, 0 < r i) ∧
    (∀ k : ℕ, k ≤ 13 → ∀ (c d : Fin k → Point) (r s : Fin k → ℝ),
      Rule A B C c r → Rule A B C d s → r = s) := by
  refine ⟨all_reachable A B C h,?_⟩
  intro k hi c d r s w v
  funext i
  exact same_radius h w v i i rfl (i.isLt.trans_le hi)

end IndexedPacking
