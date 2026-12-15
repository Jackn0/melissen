import Bridge.Isosceles
import Modules.Euclidean.Converse

/-!
The push-forward below adapts the zero-radius convention and normalisation argument
in Bence Hervay's malfatti, Modules/Euclidean/Bridge.lean, revision 30eb1dc,
Apache-2.0 (see licenses/malfatti-LICENSE). Modified to identify the entire set
of possible areas for a fixed triangle, independently of a target function.
-/
namespace MelissenBridge
open Malfatti Malfatti.Statement EuclideanGeometry Real

def areas (A B C : Plane) (n : ℕ) : Set ℝ :=
  {a | ∃ (c : Fin n → Plane) (r : Fin n → ℝ), (∀ i, 0 ≤ r i) ∧
    (∀ i, Metric.closedBall (c i) (r i) ⊆ convexHull ℝ {A,B,C}) ∧
    (Pairwise fun i j => Disjoint (Metric.ball (c i) (r i)) (Metric.ball (c j) (r j))) ∧
    a = ∑ i, π * r i ^ 2}

noncomputable def radius (A B C : Plane) (h : AffineIndependent ℝ ![A,B,C]) :=
  (⟨![A,B,C],h⟩ : Affine.Triangle ℝ Plane).inradius

noncomputable def shape (A B C : Plane) :=
  ![tanQuarter (∠ B A C), tanQuarter (∠ A B C), tanQuarter (∠ A C B)]

theorem area_set (A B C : Plane) (h : AffineIndependent ℝ ![A,B,C]) (n : ℕ) :
    ∃ T : Triangle, T.t = shape A B C ∧
      ∀ a, a ∈ areas A B C n ↔ ∃ P : Packing T n, a = π * (radius A B C h)^2 * P.area := by
  obtain ⟨T, ρ, f, hρ, hinr, hT, hiso, hInside, hinv⟩ := exists_normalForm A B C h
  refine ⟨T, hT, ?_⟩
  unfold radius
  rw [hinr]
  intro a
  constructor
  · rintro ⟨c,r,hr,hin,hdisj,rfl⟩
    let d : Fin n → Disc := fun i =>
      if r i = 0 then touchPoint else ⟨(f (c i)).1, (f (c i)).2, r i / ρ⟩
    have hdr : ∀ i, (d i).r = r i / ρ := by
      intro i; by_cases h0 : r i = 0 <;> simp [d,h0,touchPoint]
    have hnn : ∀ i, 0 ≤ (d i).r := fun i => by rw [hdr]; exact div_nonneg (hr i) hρ.le
    have hins : ∀ i, (d i).Inside T := by
      intro i
      by_cases h0 : r i = 0
      · simp only [d,h0,↓reduceIte]; exact touchPoint_inside T
      · simp only [d,h0,↓reduceIte]; exact hInside (c i) (r i) (hr i) (hin i)
    have hno : Pairwise fun i j => (d i).NoOverlap (d j) := by
      intro i j hij
      by_cases hi : r i = 0
      · rw [show d i = touchPoint by simp [d,hi]]
        exact touchPoint_noOverlap (hins j) (hnn j)
      by_cases hj : r j = 0
      · rw [show d j = touchPoint by simp [d,hj]]
        exact (touchPoint_noOverlap (hins i) (hnn i)).symm
      have hd := add_le_dist_of_disjoint (lt_of_le_of_ne (hr i) (Ne.symm hi))
        (lt_of_le_of_ne (hr j) (Ne.symm hj)) (hdisj hij)
      have hd2 := pow_le_pow_left₀ (add_nonneg (hr i) (hr j)) hd 2
      rw [← hiso] at hd2
      simp only [Disc.NoOverlap,d,hi,hj,↓reduceIte]
      rw [← add_div, div_pow, div_le_iff₀ (by positivity)]
      linarith
    refine ⟨⟨d,hnn,hins,hno⟩, ?_⟩
    simp only [Packing.area,hdr,Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    field_simp
  · rintro ⟨P,rfl⟩
    obtain ⟨c,hr,hin,hdisj⟩ := pullback_packing hρ hiso hinv P
    exact ⟨c,_,hr,hin,hdisj,(sum_area_pullback P ρ).symm⟩

lemma cos2_half {X : ℝ} (h0 : 0 < X) (hπ : X < π) :
    cos2 (tanQuarter X) = sin (X/2) := by
  have a := cos4_eq (tanQuarter X)
  rw [cos4_tanQuarter h0 hπ] at a
  have b := cos_two_mul_eq_one_sub (X/2)
  rw [show 2*(X/2) = X by ring] at b
  have pos := cos2_pos (tanQuarter_pos h0 hπ) (tanQuarter_lt_one h0 hπ)
  have pos' := sin_pos_of_pos_of_lt_pi (by linarith : 0 < X/2) (by linarith)
  nlinarith

/-- A family of Euclidean triangles, for unbounded n.  The bound is attained
and holds over *all* feasible placements, irrespective of their symmetries. -/
theorem euclidean_isosceles (A B C : Plane) (h : AffineIndependent ℝ ![A,B,C]) (n : ℕ)
    (eq : ∠ A B C = ∠ A C B) (budget : 24*(n:ℝ)*sin ((∠ B A C)/2) ≤ 1) :
    IsGreatest (areas A B C n)
      (π * (radius A B C h)^2 * Axial.total (tanQuarter (∠ B A C)^2) n) := by
  obtain ⟨T,hT,hset⟩ := area_set A B C h n
  have e : T.t 1 = T.t 2 := by rw [hT]; simp [shape,eq]
  have e0 : T.t 0 = tanQuarter (∠ B A C) := by rw [hT]; rfl
  obtain ⟨⟨h0,hπ⟩,_⟩ := angle_mem_Ioo h
  rw [← cos2_half h0 hπ, ← e0] at budget
  obtain ⟨P,_,value,opt⟩ := Axial.optimal T e budget
  rw [← e0, ← value]
  refine ⟨(hset _).mpr ⟨P,rfl⟩, ?_⟩
  intro a ha
  obtain ⟨Q,rfl⟩ := (hset _).mp ha
  exact mul_le_mul_of_nonneg_left (opt Q) (by positivity)

end MelissenBridge
