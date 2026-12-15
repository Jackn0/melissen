import Six.Walk
import Modules.Rigidity.Existence

/-! Existence and positivity of arbitrary finite greedy continuations. -/
namespace MelissenBridge.Continuation
open Malfatti Triangle Six Variational

variable {T : Triangle} {s : List Disc} {D : Disc}

lemma smaller (i : Fin 3) (hr : 0 ≤ D.r) (ins : D.Inside T)
    {r : ℝ} (p : 0 ≤ r) (h : r ≤ T.t i ^ 2 * D.r) :
    (T.cornerDisc i r).NoOverlap D := by
  let c := cos2 (T.t i)
  let a := T.normal (i+1)
  let b := T.normal (i+2)
  let u : ℝ × ℝ := ((a.1+b.1)/(2*c),(a.2+b.2)/(2*c))
  have cp : 0 < c := cos2_pos (T.pos i) (T.lt_one i)
  have un : dot u u = 1 := by
    have v : (a.1+b.1)^2 + (a.2+b.2)^2 = 4*c^2 := T.bisector_sq i
    simp only [u,dot]
    field_simp
    linarith only [v]
  have norm (E : Disc) : 2*c*dot u E.centre = dot a E.centre + dot b E.centre := by
    simp only [dot,u]
    field_simp
    ring
  have co : 2*c*dot u (T.cornerDisc i r).centre = 2*(1-r) := by
    rw [norm]
    change dot (T.normal (side i false)) _ + dot (T.normal (side i true)) _ = _
    rw [side_touch,side_touch];ring
  have di : 2*c*dot u D.centre ≤ 2*(1-D.r) := by
    rw [norm]
    change dot (T.normal (i+1)) _ + dot (T.normal (i+2)) _ ≤ _
    linarith only [ins (i+1),ins (i+2)]
  have rat : c*(r+D.r) ≤ D.r-r := by
    dsimp [c,cos2]
    field_simp
    linarith only [h]
  apply Disc.noOverlap_of_separated u un (dot u D.centre+D.r) _ _ p hr
  · rw [cornerDisc_r]
    apply le_of_mul_le_mul_left _ (show 0 < 2*c by positivity)
    linarith only [co,di,rat]
  · linarith

lemma floor_pos (p : ∀ D ∈ s, 0 < D.r) : ∃ r : ℝ, 0 < r ∧ r ≤ 1 ∧ ∀ D ∈ s, r ≤ D.r := by
  induction s with
  | nil => exact ⟨1,zero_lt_one,le_rfl,by simp⟩
  | cons d s ih =>
    rw [List.forall_mem_cons] at p
    obtain ⟨r,a,b,c⟩ := ih p.2
    exact ⟨min r d.r,lt_min a p.1,(min_le_left _ _).trans b,
      List.forall_mem_cons.mpr ⟨min_le_right _ _,fun e h => (min_le_left _ _).trans (c e h)⟩⟩

lemma room (w : Walk T s) (p : ∀ D ∈ s, 0 < D.r) (i : Fin 3) :
    ∃ r, 0 < r ∧ Free T s (T.cornerDisc i r) := by
  obtain ⟨r,a,b,c⟩ := floor_pos p
  have pos := mul_pos (pow_pos (T.pos i) 2) a
  have up := mul_le_of_le_one_left a.le (pow_le_one₀ (T.pos i).le (T.lt_one i).le (n:=2))
  refine ⟨_,pos,pos.le,T.cornerDisc_inside i (up.trans b),?_⟩
  intro E he
  exact smaller i (p E he).le (w.valid.1 E he).2 pos.le
    (mul_le_mul_of_nonneg_left (c E he) (sq_nonneg _))

lemma positive (w : Walk T s) : ∀ D ∈ s, 0 < D.r := by
  induction w with
  | start => simp
  | step w h ih =>
    obtain ⟨r,a,b⟩ := room w ih 0
    exact List.forall_mem_cons.mpr ⟨a.trans_le (h.2 _ b),ih⟩

theorem next (w : Walk T s) : ∃ D, Largest T s D := by
  let V := Fin 1 → ℝ × ℝ × ℝ
  let extra : Set V :=
    ⋂ D ∈ s, {v : V | ((v 0).2.2 + D.r)^2 ≤ ((v 0).1-D.x)^2+((v 0).2.1-D.y)^2}
  have closed : IsClosed extra := by
    exact isClosed_iInter fun D => isClosed_iInter fun _ => isClosed_le (by fun_prop) (by fun_prop)
  have compact := (isCompact_feasible T 1).inter_right closed
  have embed (E : Disc) (h : Free T s E) :
      (fun _ : Fin 1 => E.toVec) ∈ feasible T 1 ∩ extra := by
    refine ⟨⟨fun _ => h.1,fun _ => h.2.1,fun i j ne => (ne (Subsingleton.elim _ _)).elim⟩,?_⟩
    exact Set.mem_iInter.mpr fun D => Set.mem_iInter.mpr fun m => h.2.2 D m
  obtain ⟨_,_,ok⟩ := room w (positive w) 0
  have f : Continuous (fun v : V => (v 0).2.2) := by unfold V;fun_prop
  obtain ⟨v,pass,maximal⟩ := compact.exists_isMaxOn ⟨_,embed _ ok⟩ f.continuousOn
  refine ⟨Disc.ofVec (v 0),⟨pass.1.1 _,pass.1.2.1 _,?_⟩,fun E h => maximal (embed _ h)⟩
  exact fun D m => Set.mem_iInter.mp (Set.mem_iInter.mp pass.2 D) m

theorem exists_length (T : Triangle) (n : ℕ) : ∃ s, s.length = n ∧ Walk T s := by
  induction n with
  | zero => exact ⟨[],rfl,.start⟩
  | succ n ih =>
    obtain ⟨s,h,w⟩ := ih
    obtain ⟨D,best⟩ := next w
    exact ⟨D::s,by simp [h],.step w best⟩

end MelissenBridge.Continuation
