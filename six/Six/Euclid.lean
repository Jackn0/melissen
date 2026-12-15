import Six.AllChoices
import Bridge.Euclidean

/-! Statement of the greedy problem in the Euclidean plane.
A list is written newest first. The competitor in 'Biggest' is any closed
disc in the triangle disjoint in interior from every earlier disc. -/

namespace MelissenBridge.PlaneProblem
open Malfatti Statement Real EuclideanGeometry

structure Circle where
  centre : Plane
  r : ℝ

def Apart (D E : Circle) :=
  Disjoint (Metric.ball D.centre D.r) (Metric.ball E.centre E.r)

def Allowed (A B C : Plane) (l : List Circle) (D : Circle) : Prop :=
  0 ≤ D.r ∧ Metric.closedBall D.centre D.r ⊆ convexHull ℝ {A,B,C} ∧
    ∀ E ∈ l, Apart D E

def Biggest (A B C : Plane) (l : List Circle) (D : Circle) : Prop :=
  Allowed A B C l D ∧ ∀ E, Allowed A B C l E → E.r ≤ D.r

inductive Greedy (A B C : Plane) : List Circle → Prop
  | empty : Greedy A B C []
  | step {l D} (prev : Greedy A B C l) (best : Biggest A B C l D) : Greedy A B C (D::l)

noncomputable def total (l : List Circle) := (l.map (fun D => π * D.r^2)).sum

variable {A B C : Plane} {l : List Circle} {D : Circle}

theorem Greedy.legal (w : Greedy A B C l) :
    (∀ D ∈ l, 0 ≤ D.r ∧ Metric.closedBall D.centre D.r ⊆ convexHull ℝ {A,B,C}) ∧
      l.Pairwise Apart := by
  induction w with
  | empty => simp
  | step _ best ih =>
    rw [List.forall_mem_cons,List.pairwise_cons]
    exact ⟨⟨⟨best.1.1,best.1.2.1⟩,ih.1⟩,best.1.2.2,ih.2⟩

theorem Greedy.mem (w : Greedy A B C l) : total l ∈ areas A B C l.length := by
  obtain ⟨ok,pw⟩ := w.legal
  refine ⟨fun i => (l.get i).centre, fun i => (l.get i).r,
    fun i => (ok _ (List.get_mem _ i)).1, fun i => (ok _ (List.get_mem _ i)).2,?_,?_⟩
  · intro i j ne
    rcases lt_or_gt_of_ne ne with e|e
    · exact List.pairwise_iff_get.mp pw i j e
    · exact Disjoint.symm (List.pairwise_iff_get.mp pw j i e)
  · have h := List.map_ofFn (f:=l.get) (g:=fun D : Circle => π*D.r^2)
    rw [List.ofFn_get] at h
    rw [total,h,List.sum_ofFn]
    rfl

structure Frame (A B C : Plane) where
  T : Triangle
  R : ℝ
  f : Plane → ℝ × ℝ
  pos : 0 < R
  shape_eq : T.t = shape A B C
  isometry : ∀ p q, R^2 * (((f p).1-(f q).1)^2+((f p).2-(f q).2)^2) = dist p q ^ 2
  into : ∀ c r, 0 ≤ r → Metric.closedBall c r ⊆ convexHull ℝ {A,B,C} →
    (⟨(f c).1,(f c).2,r/R⟩ : Disc).Inside T
  back : ∀ x y r, 0 ≤ r → (⟨x,y,r⟩ : Disc).Inside T →
    ∃ c, f c = (x,y) ∧ Metric.closedBall c (R*r) ⊆ convexHull ℝ {A,B,C}

theorem has_frame (h : AffineIndependent ℝ ![A,B,C]) :
    ∃ F : Frame A B C, radius A B C h = F.R := by
  obtain ⟨T,R,f,pos,hr,ang,iso,into,back⟩ := exists_normalForm A B C h
  exact ⟨⟨T,R,f,pos,ang,iso,into,back⟩,hr⟩

namespace Frame
variable (F : Frame A B C)

noncomputable def proj (D : Circle) : Disc :=
  if D.r = 0 then touchPoint else ⟨(F.f D.centre).1,(F.f D.centre).2,D.r/F.R⟩

lemma proj_r (D : Circle) : (F.proj D).r = D.r/F.R := by
  by_cases h : D.r = 0 <;> simp [proj,h,touchPoint]

lemma proj_valid (a : 0 ≤ D.r) (ins : Metric.closedBall D.centre D.r ⊆ convexHull ℝ {A,B,C}) :
    0 ≤ (F.proj D).r ∧ (F.proj D).Inside F.T := by
  refine ⟨by rw [proj_r]; exact div_nonneg a F.pos.le,?_⟩
  unfold proj
  split
  · exact touchPoint_inside F.T
  · exact F.into _ _ a ins

theorem project (w : Greedy A B C l) (h : Allowed A B C l D) :
    Six.Free F.T (l.map F.proj) (F.proj D) := by
  obtain ⟨r,ins⟩ := F.proj_valid h.1 h.2.1
  refine ⟨r,ins,?_⟩
  intro s hs
  obtain ⟨E,mem,rfl⟩ := List.mem_map.mp hs
  obtain ⟨nn,inside⟩ := w.legal.1 _ mem
  obtain ⟨q,t⟩ := F.proj_valid nn inside
  by_cases d : D.r = 0
  · rw [show F.proj D = touchPoint by simp [proj,d]]
    exact touchPoint_noOverlap t q
  by_cases e : E.r = 0
  · rw [show F.proj E = touchPoint by simp [proj,e]]
    exact (touchPoint_noOverlap ins r).symm
  have hd := add_le_dist_of_disjoint (lt_of_le_of_ne h.1 (Ne.symm d))
    (lt_of_le_of_ne nn (Ne.symm e)) (h.2.2 _ mem)
  have hd2 := pow_le_pow_left₀ (add_nonneg h.1 nn) hd 2
  rw [← F.isometry] at hd2
  have pos := F.pos
  simp only [Disc.NoOverlap,proj,e,d,↓reduceIte]
  rw [← add_div, div_pow, div_le_iff₀ (by positivity)]
  linarith only [hd2]

theorem pull {d : Disc} (w : Greedy A B C l) (h : Six.Free F.T (l.map F.proj) d) :
    ∃ D : Circle, Allowed A B C l D ∧ D.r = F.R*d.r := by
  obtain ⟨c,hc,ins⟩ := F.back d.x d.y d.r h.1 h.2.1
  have pos := F.pos
  have r := mul_nonneg pos.le h.1
  refine ⟨⟨c,F.R*d.r⟩,⟨r,ins,?_⟩,rfl⟩
  intro E mem
  have q := (w.legal.1 _ mem).1
  unfold Apart
  by_cases e : E.r = 0
  · simp [e]
  apply Metric.ball_disjoint_ball
  have sep := h.2.2 _ (List.mem_map_of_mem mem)
  have he := F.isometry c E.centre
  rw [hc] at he
  simp only [Disc.NoOverlap,proj,e,↓reduceIte] at sep
  change F.R*d.r+E.r ≤ dist c E.centre
  apply (sq_le_sq₀ (add_nonneg r q) dist_nonneg).mp
  rw [← he,show F.R*d.r+E.r = F.R*(d.r+E.r/F.R) by field_simp,mul_pow]
  exact mul_le_mul_of_nonneg_left sep (sq_nonneg _)

theorem walk (w : Greedy A B C l) : Six.Walk F.T (l.map F.proj) := by
  induction w with
  | empty => exact .start
  | @step l D prev h ih =>
    rw [List.map_cons]
    refine .step ih ⟨F.project prev h.1,?_⟩
    intro d hd
    obtain ⟨E,free,eq⟩ := F.pull prev hd
    rw [proj_r,le_div_iff₀ F.pos,mul_comm,← eq]
    exact h.2 _ free

include F in
theorem extend (w : Greedy A B C l) (len : l.length < 6) : ∃ D, Biggest A B C l D := by
  obtain ⟨d,best⟩ := Ties.extend (F.walk w) (by simpa using len)
  obtain ⟨D,free,eq⟩ := F.pull w best.1
  refine ⟨D,free,?_⟩
  intro E hE
  have e := best.2 _ (F.project w hE)
  rw [proj_r,div_le_iff₀ F.pos,mul_comm,← eq] at e
  exact e

lemma sum_scale (l : List Circle) :
    total l = π * F.R^2 * Six.area (l.map F.proj) := by
  induction l with
  | nil => simp [total,Six.area]
  | cons D l ih =>
    have pos := F.pos
    have eq : total (D::l) = π * D.r^2 + total l := by simp [total]
    rw [eq,List.map_cons,Six.area_cons,proj_r,ih]
    field_simp
    ring

end Frame
end MelissenBridge.PlaneProblem
