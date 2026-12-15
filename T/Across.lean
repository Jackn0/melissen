import T.SameWall
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further
noncomputable section
variable {t a s d u : ℝ} {T : Triangle} {i : Fin 3} {b : Bool}

def width (t : ℝ) : ℝ := 2*t/(1+t^2)

lemma width_pos (p : 0 < t) : 0 < width t := by unfold width; positivity

lemma width_def (t : ℝ) : 1 - cos4 t = 2 * width t ^ 2 := by
  unfold cos4 width
  field_simp
  ring

lemma margin (v : Valid t a s) : a*s^2 ≤ (anchor t a s - a*s^2) * width t := by
  have f : w t ≤ coeff t * width t := by
    have p := v.p
    unfold w coeff width w gap
    field_simp
    nlinarith [sq_nonneg t]
  have h := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ v.q.le v.g 2) v.h.le
  refine (h.trans (mul_le_mul_of_nonneg_left f v.h.le)).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right v.coefficient (width_pos v.p).le

def distance (T : Triangle) (i : Fin 3) (b : Bool) (D : Disc) :=
  dot (T.normal (side i b)) D.centre - dot (T.normal (side i (!b))) D.centre

lemma dot_across (T : Triangle) (i : Fin 3) (b : Bool) :
    dot (T.normal (side i (!b))) (T.normal (side i b)) = cos4 (T.t i) := by
  cases b
  · exact (dot_comm _ _).trans (T.dot_normal_corner i)
  · exact T.dot_normal_corner i

lemma half (b : Bool) (v : Valid (T.t i) a s) :
    2*width (T.t i)*(bead T i b a s).r ≤ distance T i b (bead T i b a s) := by
  rw [distance,dot_bead,dot_bead,side_touch,side_touch,T.dot_normal_self,dot_across,rad]
  have e := mul_le_mul_of_nonneg_left (margin v) (width_pos v.p).le
  have h := congrArg (fun z => (anchor (T.t i) a s-a*s^2)*z) (width_def (T.t i))
  linarith only [e,h]

private lemma perpendicular {D E : Disc} {x y : ℝ × ℝ} {r : ℝ} (p : 0 < r)
    (id : (x.1-y.1)^2+(x.2-y.2)^2 = (2*r)^2)
    (nn : 0 ≤ D.r+E.r)
    (h : 2*r*(D.r+E.r) ≤
      dot x D.centre - dot y D.centre + (dot y E.centre - dot x E.centre)) :
    D.NoOverlap E := by
  have h2 := pow_le_pow_left₀ (mul_nonneg (by positivity) nn) h 2
  unfold Disc.NoOverlap
  apply le_of_mul_le_mul_left _ (sq_pos_of_pos (show 0 < 2*r by positivity))
  rw [← mul_pow]
  apply h2.trans
  rw [← id]
  simp only [dot,Disc.centre]
  linarith only [sq_nonneg ((x.1-y.1)*(D.y-E.y)-(x.2-y.2)*(D.x-E.x))]

lemma opposite (b : Bool) (v : Valid (T.t i) a s) (w : Valid (T.t i) d u) :
    (bead T i b a s).NoOverlap (bead T i (!b) d u) := by
  refine perpendicular (x:=T.normal (side i b)) (y:=T.normal (side i (!b)))
    (width_pos v.p) ?_ (add_nonneg (within b v).1 (within (!b) w).1) ?_
  · have h := T.dot_normal_self (side i b)
    have g := T.dot_normal_self (side i (!b))
    have j := dot_across T i b
    unfold dot at h g j
    linarith only [h,g,j,width_def (T.t i)]
  · have h := half b v
    have g := half (!b) w
    unfold distance at h g
    rw [Bool.not_not] at g
    linarith only [h,g]

end
end MelissenBridge.Series
