import Bridge.Extend
import Mathlib.Tactic.LinearCombination

/-! Two extra discs in a corner. They coexist with every chain allocation. -/
namespace MelissenBridge.Six
open Malfatti Malfatti.Triangle

noncomputable section
variable (T : Triangle) (i : Fin 3)

def side (i : Fin 3) (b : Bool) : Fin 3 := if b then i+2 else i+1

def w (x : ℝ) : ℝ := gap x ^ 2
def coeff (x : ℝ) := x - w x

def extra (b : Bool) : Disc where
  x := coeff (T.t i) * (T.normal (side i b)).1 + (T.chainDisc i 1).x / (1+T.t i)
  y := coeff (T.t i) * (T.normal (side i b)).2 + (T.chainDisc i 1).y / (1+T.t i)
  r := w (T.t i)

@[simp] lemma extra_r (b : Bool) : (extra T i b).r = w (T.t i) := rfl

lemma wpos {x : ℝ} (h : 0 < x) : 0 < w x := pow_pos (gap_pos h) 2

lemma coeff_pos {x : ℝ} (hx : 0 < x) (h : x < 1) : 0 < coeff x := by
  have p := gap_pos hx
  have l := gap_lt hx
  unfold coeff w
  nlinarith

lemma dot_bound (k j : Fin 3) : dot (T.normal k) (T.normal j) ≤ 1 := by
  have a := T.dot_normal_self k
  have b := T.dot_normal_self j
  unfold dot at *
  nlinarith [sq_nonneg ((T.normal k).1 - (T.normal j).1),
             sq_nonneg ((T.normal k).2 - (T.normal j).2)]

lemma extra_dot (b : Bool) (u : ℝ × ℝ) :
    dot u (extra T i b).centre = coeff (T.t i) * dot u (T.normal (side i b)) +
      dot u (T.chainDisc i 1).centre / (1 + T.t i) := by
  simp only [extra, Disc.centre, dot]
  ring

lemma extra_inside (b : Bool) : (extra T i b).Inside T := by
  have p := T.pos i
  have h := T.lt_one i
  intro k
  rw [extra_dot,extra_r]
  have a : (T.chainDisc i 1).Inside T :=
    T.cornerDisc_inside i (pow_le_one₀ p.le h.le)
  have bnd : dot (T.normal k) (T.chainDisc i 1).centre / (1+T.t i) ≤ 1 - T.t i := by
    rw [div_le_iff₀ (by positivity)]
    have v := a k
    rw [chainDisc_r] at v
    norm_num at v
    linarith
  have d := mul_le_mul_of_nonneg_left (dot_bound T k (side i b)) (coeff_pos p h).le
  unfold coeff at *
  linarith

/-- Left and right signed distances to the radial cuts. -/
def cut (T : Triangle) (i : Fin 3) (b : Bool) (D : Disc) :=
  if b then cross D.centre (T.normal (i+2)) else cross (T.normal (i+1)) D.centre

lemma chain_cut (b : Bool) (r : ℝ) :
    cut T i b (T.cornerDisc i r) = T.cornerScale i r * sin4 (T.t i) := by
  rw [← T.cross_normal_corner i]
  cases b <;> simp only [cut, ite_true, ite_false, Bool.false_eq_true, cornerDisc, Disc.centre, cross] <;> ring

lemma head_cut (b : Bool) : cut T i b (T.chainDisc i 1) = 2 * T.t i := by
  have p := T.pos i
  have l := T.lt_one i
  have h : 0 < 1 - T.t i ^ 2 := by nlinarith
  rw [chainDisc, chain_cut]
  norm_num [cornerScale,cos2,sin4]
  field_simp
  ring

lemma extra_cut (a b : Bool) : cut T i a (extra T i b) =
    (if a = b then 0 else coeff (T.t i) * sin4 (T.t i)) + 2 * gap (T.t i) := by
  have e : cut T i a (extra T i b) =
      (if a = b then 0 else coeff (T.t i) * sin4 (T.t i)) +
        cut T i a (T.chainDisc i 1) / (1+T.t i) := by
    rw [← T.cross_normal_corner i]
    cases a <;> cases b <;> simp [cut,side,extra,cross,Disc.centre] <;> ring
  rw [e, head_cut, gap]
  ring

lemma extra_cut_ge (a b : Bool) : (extra T i b).r ≤ cut T i a (extra T i b) := by
  have p := T.pos i
  have h := T.lt_one i
  have non := mul_nonneg (coeff_pos p h).le (sin4_pos p h).le
  rw [extra_cut, extra_r, w]
  have u := gap_pos p
  have v := gap_lt p
  split <;> nlinarith

lemma frame (u : ℝ × ℝ) (h : dot u u = 1) (D E : Disc) :
    (dot u D.centre - dot u E.centre)^2 + (cross u D.centre - cross u E.centre)^2 =
      (D.x - E.x)^2 + (D.y - E.y)^2 := by
  simp only [dot, cross, Disc.centre] at *
  linear_combination ((D.x-E.x)^2+(D.y-E.y)^2) * h

lemma side_touch (b : Bool) (r : ℝ) :
    dot (T.normal (side i b)) (T.cornerDisc i r).centre = 1-r := by
  rw [dot_cornerDisc]
  cases b
  · simp only [side,Bool.false_eq_true,ite_false,T.dot_normal_self,T.dot_normal_corner]
    exact T.cornerScale_mul i r
  · simp only [side,ite_true,T.dot_normal_self]
    rw [dot_comm (T.normal (i+2)) (T.normal (i+1)),T.dot_normal_corner,add_comm (cos4 _)]
    exact T.cornerScale_mul i r

lemma extra_touch (b : Bool) :
    dot (T.normal (side i b)) (extra T i b).centre = 1 - w (T.t i) := by
  rw [extra_dot,T.dot_normal_self,chainDisc,side_touch,coeff]
  have p := T.pos i
  norm_num
  field_simp
  ring

lemma cut_frame (b : Bool) (D E : Disc) :
    (dot (T.normal (side i b)) D.centre - dot (T.normal (side i b)) E.centre)^2 +
      (cut T i b D - cut T i b E)^2 = (D.x-E.x)^2 + (D.y-E.y)^2 := by
  rw [← frame _ (T.dot_normal_self (side i b))]
  cases b <;> simp [side,cut,cross]
  ring

lemma extra_inc (b : Bool) : (extra T i b).NoOverlap incircle := by
  unfold Disc.NoOverlap
  rw [← cut_frame T i b, extra_touch, extra_cut, ite_eq_left rfl, extra_r]
  have a : cut T i b incircle = 0 := by cases b <;> simp [cut,cross,incircle,Disc.centre]
  have e : dot (T.normal (side i b)) incircle.centre = 0 := by simp [incircle, Disc.centre, dot]
  rw [a,e]
  simp only [incircle,w]
  exact le_of_eq (by ring)

lemma extra_same (b : Bool) (r : ℝ) (hr : r ≤ T.t i ^ 2) :
    (extra T i b).NoOverlap (T.cornerDisc i r) := by
  have p := T.pos i
  have l := T.lt_one i
  have h1 := cos2_pos p l
  have scale : T.cornerScale i (T.t i ^ 2) ≤ T.cornerScale i r := by
    unfold cornerScale
    exact div_le_div_of_nonneg_right (by linarith) (by positivity)
  have size : 2 * T.t i ≤ cut T i b (T.cornerDisc i r) := by
    rw [← head_cut T i b, chainDisc, chain_cut, chain_cut]
    exact mul_le_mul_of_nonneg_right scale (sin4_pos p l).le
  have eq : (2 * gap (T.t i) - 2 * T.t i)^2 = 4 * w (T.t i) * T.t i^2 := by
    rw [w,gap]
    field_simp
    ring
  have gaple : 2 * gap (T.t i) ≤ 2 * T.t i := by linarith [gap_lt p]
  have ge : (2 * gap (T.t i) - 2 * T.t i)^2 ≤
      (2 * gap (T.t i) - cut T i b (T.cornerDisc i r))^2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr size)
      (show 0 ≤ cut T i b (T.cornerDisc i r) + 2 * T.t i - 4 * gap (T.t i) by linarith)]
  unfold Disc.NoOverlap
  rw [← cut_frame T i b, extra_touch, side_touch, extra_cut, ite_eq_left rfl,zero_add,
      extra_r,cornerDisc_r]
  linarith only [ge,eq,mul_le_mul_of_nonneg_left hr (wpos p).le]

lemma extra_pair_core (x : ℝ) (p : 0 < x) :
    (w x + w x)^2 ≤ coeff x ^ 2 * (2 - 2 * cos4 x) := by
  have t : 2 * w x ≤ coeff x * (4*x/(1+x^2)) := by
    unfold coeff w gap
    field_simp
    nlinarith [sq_nonneg x]
  have u : 2 - 2*cos4 x = (4*x/(1+x^2))^2 := by
    unfold cos4
    field_simp
    ring
  rw [u, ← mul_pow, ← two_mul]
  exact pow_le_pow_left₀ (by linarith [wpos p]) t 2

lemma extra_pair : (extra T i false).NoOverlap (extra T i true) := by
  have norm : ((T.normal (i+1)).1 - (T.normal (i+2)).1)^2 +
      ((T.normal (i+1)).2 - (T.normal (i+2)).2)^2 = 2 - 2 * cos4 (T.t i) := by
    have a := T.dot_normal_self (i+1)
    have b := T.dot_normal_self (i+2)
    have c := T.dot_normal_corner i
    unfold dot at *
    linear_combination a + b - 2*c
  unfold Disc.NoOverlap
  rw [extra_r,extra_r]
  refine (extra_pair_core _ (T.pos i)).trans ?_
  rw [← norm]
  simp [extra,side]
  exact le_of_eq (by ring)

def Within (i : Fin 3) (D : Disc) : Prop :=
  0 ≤ D.r ∧ D.r ≤ cut T i false D ∧ D.r ≤ cut T i true D

lemma extra_within (b : Bool) : Within T i (extra T i b) :=
  ⟨(wpos (T.pos i)).le, extra_cut_ge T i false b, extra_cut_ge T i true b⟩

lemma chain_within (j : ℕ) : Within T i (T.chainDisc i (j+1)) := by
  have p : 0 ≤ T.t i ^ (2*(j+1)) := pow_nonneg (T.pos i).le _
  have h := T.le_cornerScale_mul_sin4 i p (T.chain_r_le_sq i j)
  unfold Within chainDisc
  rw [chain_cut, chain_cut]
  exact ⟨p,h,h⟩

lemma within_next {D E : Disc} (h : Within T i D) (h' : Within T (i+1) E) :
    D.NoOverlap E := by
  have a := h.2.2
  have b := h'.2.1
  simp only [cut,ite_true,ite_false,Bool.false_eq_true,fin3_add_one_add_one] at a b
  let u := T.normal (i+2)
  have e : dot (u.2,-u.1) (u.2,-u.1) = 1 := by
    have v := T.dot_normal_self (i+2)
    simp only [dot,u] at v ⊢
    linarith
  apply Disc.noOverlap_of_separated _ e 0 _ _ h.1 h'.1
  · simp only [dot, u, cross] at a ⊢
    linarith
  · simp only [dot, u, cross] at b ⊢
    linarith

lemma within_distinct {D E : Disc} {j : Fin 3} (hij : i ≠ j) (h : Within T i D)
    (h' : Within T j E) : D.NoOverlap E := by
  rcases fin3_ne_cases hij with rfl | he
  · exact within_next T i h h'
  · subst i
    exact (within_next T j h' h).symm

theorem extra_fits (b : Bool) (m : Counts) : Fits T m (extra T i b) := by
  refine ⟨(wpos (T.pos i)).le, extra_inside T i b, ?_⟩
  rintro (_ | ⟨j,k⟩)
  · exact extra_inc T i b
  by_cases eq : i = j
  · subst j
    exact extra_same T i b _ (T.chain_r_le_sq i k.val)
  · exact within_distinct T i eq (extra_within T i b) (chain_within T j k.val)

end
end MelissenBridge.Six
