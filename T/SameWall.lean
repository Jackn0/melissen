import T.Bead
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further
noncomputable section
variable {t a s d u : ℝ} {T : Triangle} {i : Fin 3} {b : Bool}

/-- Compare any two points in the wall chart. -/
lemma clear {D E : Disc} (i : Fin 3) (b : Bool)
    (p : dot (T.normal (side i b)) D.centre = 1-D.r)
    (q : dot (T.normal (side i b)) E.centre = 1-E.r)
    (h : 4*D.r*E.r ≤ (cut T i b D - cut T i b E)^2) : D.NoOverlap E := by
  unfold Disc.NoOverlap
  rw [← cut_frame T i b,p,q]
  linarith only [h]

lemma foot_anti (p : 0 < t) (l : t < 1) (h : a ≤ d) : foot t d ≤ foot t a := by
  unfold foot
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (by linarith) (by linarith))
    (by nlinarith)

lemma earlier (b : Bool) (v : Valid (T.t i) a s) (h : a ≤ d) :
    (bead T i b a s).NoOverlap (T.cornerDisc i d) := by
  refine clear i b (face ..) (side_touch ..) ?_
  rw [rad,cornerDisc_r,horizontal,foot_eq]
  have p := v.p
  have q := v.q
  have e : 0 < 1-T.t i^2 := by nlinarith [v.l]
  have rel : (a+d)*s ≤ foot (T.t i) a + 2*a*s - foot (T.t i) d := by
    have g : s*(1-T.t i^2) ≤ 2*T.t i := by nlinarith [v.lt,mul_nonneg q.le (sq_nonneg (T.t i))]
    unfold foot
    field_simp
    linarith only [mul_le_mul_of_nonneg_left g (sub_nonneg.mpr h)]
  have a0 := v.h
  have d0 := a0.trans_le h
  refine le_trans ?_ (pow_le_pow_left₀ (by positivity) rel 2)
  linarith only [sq_nonneg ((a-d)*s)]

lemma later {D : Disc} (v : Valid (T.t i) a s)
    (p : dot (T.normal (side i b)) D.centre = 1-D.r)
    (r : D.r ≤ a*T.t i^2) (z : foot (T.t i) (a*T.t i^2) ≤ cut T i b D) :
    (bead T i b a s).NoOverlap D := by
  refine clear i b (face ..) p ?_
  rw [rad,horizontal,sub_sq_comm]
  rw [Six.advance v.p v.l] at z
  have q := v.q
  have h := v.h
  have t0 := v.p
  have g := v.g
  rw [gap,le_div_iff₀ (by positivity)] at g
  have le : 2*a*s*T.t i ≤ cut T i b D - (foot (T.t i) a+2*a*s) := by
    linarith only [z,mul_le_mul_of_nonneg_left g h.le]
  refine le_trans ?_ (pow_le_pow_left₀ (by positivity) le 2)
  linarith only [mul_le_mul_of_nonneg_left r (show 0 ≤ a*s^2 by positivity)]

lemma far (b : Bool) (v : Valid (T.t i) a s) (h : d ≤ a*T.t i^2) :
    (bead T i b a s).NoOverlap (T.cornerDisc i d) :=
  later v (side_touch ..) h (by rw [foot_eq];exact foot_anti v.p v.l h)

lemma stagger (b : Bool) (v : Valid (T.t i) a s) (w : Valid (T.t i) d u)
    (h : d ≤ a*T.t i^2) : (bead T i b a s).NoOverlap (bead T i b d u) := by
  apply later v (face ..)
  · rw [rad]
    exact (mul_le_of_le_one_right w.h.le (pow_le_one₀ w.q.le (w.lt.trans w.l).le)).trans h
  · rw [horizontal]
    exact (foot_anti v.p v.l h).trans (le_add_of_nonneg_right
      (by have := w.h; have := w.q; positivity))

lemma serial (b : Bool) (v : Valid (T.t i) a s) (w : Valid (T.t i) a u)
    (h : u ≤ gap s) : (bead T i b a s).NoOverlap (bead T i b a u) := by
  refine clear i b (face ..) (face ..) ?_
  rw [horizontal,horizontal,rad,rad]
  have p := v.h
  have q := v.q
  have r := w.q
  rw [gap,le_div_iff₀ (by positivity)] at h
  have hh : 2*a*s*u ≤ foot (T.t i) a+2*a*s-(foot (T.t i) a+2*a*u) := by
    linarith only [mul_le_mul_of_nonneg_left h p.le]
  refine le_trans ?_ (pow_le_pow_left₀ (by positivity) hh 2)
  exact le_of_eq (by ring)

end
end MelissenBridge.Series
