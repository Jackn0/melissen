import Six.Euclid
/-! User-facing theorems on arbitrary nondegenerate Euclidean triangles.
'Greedy' is the actual largest-remaining-disc rule. Ties are unrestricted.
'areas' quantifies over all families of discs in the triangle. -/

namespace MelissenBridge.PlaneProblem
open Malfatti Statement Six Real
variable {A B C : Plane} {l : List Circle} {n : ℕ}

theorem next (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l)
    (len : l.length < 6) : ∃ D, Biggest A B C l D := by
  obtain ⟨F,_⟩ := has_frame h
  exact F.extend w len

theorem exists_run (h : AffineIndependent ℝ ![A,B,C]) (len : n ≤ 6) :
    ∃ l : List Circle, l.length = n ∧ Greedy A B C l := by
  induction n with
  | zero => exact ⟨[],rfl,.empty⟩
  | succ n ih =>
    obtain ⟨s,ls,w⟩ := ih (by omega)
    obtain ⟨D,best⟩ := next h w (by omega)
    exact ⟨D::s,by simp [ls],.step w best⟩

/-- A formula for the maximum total area divided by π times the squared
inradius. Valid for 1 through 6, with both side-gap terms retained. -/
noncomputable def formula (t : Fin 3 → ℝ) (n : ℕ) : ℝ :=
  let g := Finset.univ.sup' Finset.univ_nonempty (fun i => w (t i))
  let f := max (greedyValue t 5) (greedyValue t 4 + g^2)
  if n = 6 then max (greedyValue t 6) (f+g^2)
  else if n = 5 then f else greedyValue t n

lemma formula_eq (T : Triangle) (n : ℕ) : formula T.t n = Model.goal T n := by
  simp only [formula,greedyValue_eq,Model.goal,six,five,gapR]

theorem exact_area (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l)
    (lo : 1 ≤ l.length) (hi : l.length ≤ 6) :
    total l = π * (radius A B C h)^2 * formula (shape A B C) l.length := by
  obtain ⟨F,eq⟩ := has_frame h
  have d := Ties.exact_value (F.walk w) (by rw [List.length_map]; omega) (by simpa using hi)
  rw [List.length_map] at d
  rw [F.sum_scale,eq,d,← F.shape_eq,formula_eq]

theorem greatest (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l)
    (lo : 1 ≤ l.length) (hi : l.length ≤ 6) :
    IsGreatest (areas A B C l.length) (total l) := by
  refine ⟨w.mem,?_⟩
  intro x hx
  obtain ⟨T,eq,move⟩ := area_set A B C h l.length
  obtain ⟨P,rfl⟩ := (move _).mp hx
  rw [exact_area h w lo hi,← eq,formula_eq]
  exact mul_le_mul_of_nonneg_left (Global.upper T lo hi P) (by positivity)

/-- Expanded upper bound on a competing family. No assumption that its
members were placed greedily, are tangent, or have positive radius. -/
theorem comparison (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l)
    (lo : 1 ≤ n) (hi : n ≤ 6) (len : l.length = n)
    (c : Fin n → Plane) (r : Fin n → ℝ) (hr : ∀ i, 0 ≤ r i)
    (inside : ∀ i, Metric.closedBall (c i) (r i) ⊆ convexHull ℝ {A,B,C})
    (sep : Pairwise fun i j => Disjoint (Metric.ball (c i) (r i)) (Metric.ball (c j) (r j))) :
    ∑ i, π * r i ^ 2 ≤ total l := by
  subst n
  exact (greatest h w lo hi).2 ⟨c,r,hr,inside,sep,rfl⟩

/-- Melissen's actual greedy rule, through six discs, in the Euclidean
plane. Every partial greedy choice can be continued, every requested
length is achieved, and every way of resolving ties is globally optimal. -/
theorem melissen_through_six (A B C : Plane) (h : AffineIndependent ℝ ![A,B,C]) :
    (∀ l, Greedy A B C l → l.length < 6 → ∃ D, Biggest A B C l D) ∧
    (∀ n : ℕ, 1 ≤ n → n ≤ 6 → ∃ l, l.length = n ∧ Greedy A B C l) ∧
    (∀ l, Greedy A B C l → 1 ≤ l.length → l.length ≤ 6 →
      IsGreatest (areas A B C l.length) (total l)) :=
  ⟨fun _ => next h,fun _ _ => exists_run h,fun _ => greatest h⟩

theorem melissen_five (A B C : Plane) (h : AffineIndependent ℝ ![A,B,C]) :
    (∃ l, l.length = 5 ∧ Greedy A B C l) ∧
    ∀ l, l.length = 5 → Greedy A B C l → IsGreatest (areas A B C 5) (total l) := by
  refine ⟨exists_run h (by decide),?_⟩
  intro l e w
  rw [← e]
  exact greatest h w (by omega) (by omega)

theorem melissen_six (A B C : Plane) (h : AffineIndependent ℝ ![A,B,C]) :
    (∃ l, l.length = 6 ∧ Greedy A B C l) ∧
    ∀ l, l.length = 6 → Greedy A B C l → IsGreatest (areas A B C 6) (total l) := by
  refine ⟨exists_run h (by decide),?_⟩
  intro l e w
  rw [← e]
  exact greatest h w (by omega) (by omega)

end MelissenBridge.PlaneProblem
