import T.Choice

namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further
noncomputable section

/-- A wall disc next to the chain disc of radius a. Its radius is a*s². -/
def anchor (t a s : ℝ) := a - a*(s/t)*(1-t^2)

def bead (T : Triangle) (i : Fin 3) (b : Bool) (a s : ℝ) : Disc :=
  let z := anchor (T.t i) a s
  let D := T.cornerDisc i z
  let n := T.normal (side i b)
  ⟨D.x + (z-a*s^2)*n.1, D.y + (z-a*s^2)*n.2, a*s^2⟩

variable {t a s : ℝ} {T : Triangle} {i : Fin 3} {b : Bool}

structure Valid (t a s : ℝ) : Prop where
  p : 0 < t
  l : t < 1
  h : 0 < a
  u : a ≤ 1
  q : 0 < s
  g : s ≤ gap t

lemma Valid.lt (v : Valid t a s) : s < t := v.g.trans_lt (gap_lt v.p)

lemma Valid.limit (v : Valid t a s) : a*t ≤ anchor t a s := by
  have h := v.g
  rw [gap,le_div_iff₀ (by linarith [v.p])] at h
  have f := mul_le_mul_of_nonneg_right h (sub_nonneg.mpr v.l.le)
  unfold anchor
  have p := v.p
  field_simp
  linarith only [mul_le_mul_of_nonneg_left f v.h.le]

lemma Valid.max (v : Valid t a s) : anchor t a s ≤ 1 := by
  have p := v.p
  have h := v.h
  have q := v.q
  have e : 0 < 1-t^2 := by nlinarith [v.l]
  exact (sub_le_self a (by positivity : 0 ≤ a*(s/t)*(1-t^2))).trans v.u

lemma Valid.coefficient (v : Valid t a s) :
    a * coeff t ≤ anchor t a s - a*s^2 := by
  have h : a*s^2 ≤ a*w t := mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ v.q.le v.g _) v.h.le
  unfold coeff
  linarith only [v.limit,h]

lemma Valid.nonneg (v : Valid t a s) : 0 ≤ anchor t a s - a*s^2 :=
  (mul_nonneg v.h.le (coeff_pos v.p v.l).le).trans v.coefficient

@[simp] lemma rad (T : Triangle) (i : Fin 3) (b : Bool) (a s : ℝ) :
    (bead T i b a s).r = a*s^2 := rfl

lemma dot_bead (T : Triangle) (i : Fin 3) (b : Bool) (a s : ℝ) (u : ℝ × ℝ) :
    dot u (bead T i b a s).centre =
      dot u (T.cornerDisc i (anchor (T.t i) a s)).centre +
      (anchor (T.t i) a s-a*s^2)*dot u (T.normal (side i b)) := by
  simp only [bead,Disc.centre,dot]
  ring

lemma face (T : Triangle) (i : Fin 3) (b : Bool) (a s : ℝ) :
    dot (T.normal (side i b)) (bead T i b a s).centre = 1-a*s^2 := by
  rw [dot_bead,side_touch,T.dot_normal_self]
  ring

lemma inside (b : Bool) (v : Valid (T.t i) a s) : (bead T i b a s).Inside T := by
  intro k
  have h := T.cornerDisc_inside i v.max k
  rw [cornerDisc_r] at h
  rw [rad,dot_bead]
  linarith only [h,mul_le_mul_of_nonneg_left (dot_bound T k (side i b)) v.nonneg]

lemma offset (T : Triangle) (i : Fin 3) (a s : ℝ) :
    foot (T.t i) (anchor (T.t i) a s) = foot (T.t i) a + 2*a*s := by
  have p := T.pos i
  have h : 0 < 1-T.t i^2 := by nlinarith [T.lt_one i]
  unfold foot anchor
  field_simp
  ring

lemma projection (T : Triangle) (i : Fin 3) (b c : Bool) (a s : ℝ) :
    cut T i c (bead T i b a s) = foot (T.t i) a + 2*a*s +
      (if c = b then 0 else (anchor (T.t i) a s - a*s^2) * sin4 (T.t i)) := by
  rw [← offset,← foot_eq T i c,← T.cross_normal_corner i]
  cases b <;> cases c <;> simp [bead,side,cut,Disc.centre,cross] <;> ring

lemma horizontal (T : Triangle) (i : Fin 3) (b : Bool) (a s : ℝ) :
    cut T i b (bead T i b a s) = foot (T.t i) a + 2*a*s := by
  rw [projection,ite_eq_left rfl,add_zero]

lemma within (b : Bool) (v : Valid (T.t i) a s) : Within T i (bead T i b a s) := by
  have non : 0 ≤ foot (T.t i) a :=
    div_nonneg (mul_nonneg (sub_nonneg.mpr v.u) (by linarith [v.p])) (by nlinarith [v.p,v.l])
  have m := mul_nonneg v.nonneg (sin4_pos v.p v.l).le
  have s2 : a*s^2 ≤ 2*a*s := by
    have e : s^2 ≤ 2*s := by nlinarith [v.lt,v.l,v.q]
    linarith only [mul_le_mul_of_nonneg_left e v.h.le]
  have aux (c : Bool) : (bead T i b a s).r ≤ cut T i c (bead T i b a s) := by
    rw [rad,projection]
    split <;> linarith only [non,m,s2]
  exact ⟨mul_nonneg v.h.le (sq_nonneg _),aux false,aux true⟩

end
end MelissenBridge.Series
