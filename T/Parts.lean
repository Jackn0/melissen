import T.Interior

namespace MelissenBridge.Further
open Malfatti Triangle Six

lemma split_piece {a b c r x y h z : ℝ}
    (pb : 0 < b) (pc : 0 < c) (ba : b < a) (cb : c < b) (py : 0 < y) (yx : y < x)
    (ab : (a+b)^2 = x^2+(a-b)^2)
    (ac : (a+c)^2 = y^2+(a-c)^2)
    (bc : (b+c)^2 = (x-y)^2+(b-c)^2)
    (l : (a+r)^2 ≤ z^2+(h-a)^2)
    (m : (b+r)^2 ≤ (x-z)^2+(h-b)^2)
    (n : (c+r)^2 ≤ (y-z)^2+(h-c)^2)
    (hi : x*h ≤ x*a-(a-b)*z)
    (br : b < 9*r) (cr : 4*c < 9*r) :
    (z ≤ y ∧ y*h ≤ y*a-(a-c)*z) ∨
    (y ≤ z ∧ (x-y)*h ≤ (x-y)*b-(b-c)*(x-z)) := by
  by_contra! fail
  let u := (x-y)*(h-c)-(b-c)*(z-y)
  let v := z*(a-c)-y*(a-h)
  let w := x*(a-h)-z*(a-b)
  have nW : 0 ≤ w := by dsimp [w];linarith
  have pos : 0 < u+v+w := by
    dsimp [u,v,w]
    linarith only [mul_pos (sub_pos.mpr yx) (sub_pos.mpr ba),
      mul_pos (py.trans yx) (sub_pos.mpr cb)]
  have nUV : 0 ≤ u ∧ 0 ≤ v := by
    rcases le_total z y with f|f
    · have hv := fail.1 f
      have hc : c ≤ h := by
        apply le_of_mul_le_mul_left _ py
        linarith only [hv,mul_le_mul_of_nonneg_right f (sub_nonneg.mpr (cb.trans ba).le)]
      exact ⟨sub_nonneg.mpr ((mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr cb.le)
        (sub_nonpos.mpr f)).trans (mul_nonneg (sub_nonneg.mpr yx.le) (sub_nonneg.mpr hc))),
        by dsimp [v];linarith only [hv]⟩
    · have hu := fail.2 f
      have hc : c ≤ h := by
        apply le_of_mul_le_mul_left _ (sub_pos.mpr yx)
        linarith only [hu,mul_nonneg (sub_nonneg.mpr cb.le) (sub_nonneg.mpr f)]
      dsimp [u,v]
      refine ⟨by linarith only [hu],?_⟩
      linarith only [mul_le_mul_of_nonneg_left hc py.le,
        mul_le_mul_of_nonneg_right f (sub_nonneg.mpr (cb.trans ba).le)]
  exact inside_small (pb.trans ba) pb pc nUV.1 nUV.2 nW pos ab ac bc l m n
    (by dsimp [u,v,w];ring) (by dsimp [u,v,w];ring) br cr

noncomputable def child (t : ℝ) := w (gap t)

lemma child_expr {t : ℝ} (p : 0 < t) : child t = (t/(1+2*t))^2 := by
  have h : 0 < 1+2*t := by positivity
  simp only [child,w,gap]
  field_simp
  ring

lemma child_large {t : ℝ} (p : 0 < t) (l : t < 1) :
    t^2 < 9*child t ∧ 4*w t < 9*child t := by
  rw [child_expr p]
  have h : 0 < 1+2*t := by positivity
  have tt := pow_pos p 2
  constructor
  · rw [div_pow,← mul_div_assoc,lt_div_iff₀ (by positivity)]
    rw [mul_comm (9:ℝ)]
    exact mul_lt_mul_of_pos_left (by nlinarith) tt
  · have f : 2*gap t < 3*(t/(1+2*t)) := by
      rw [gap]
      field_simp
      nlinarith
    have e := pow_lt_pow_left₀ f (show 0 ≤ 2*gap t by exact mul_nonneg (by norm_num) (gap_pos p).le)
      (by decide : (2:ℕ) ≠ 0)
    unfold w
    linarith only [e]

lemma right_child {t : ℝ} (p : 0 < t) (l : t < 1) :
    t^2 * w (1/(1+t)) < child t := by
  rw [child_expr p,w,← mul_pow]
  apply pow_lt_pow_left₀ _ (mul_nonneg p.le (gap_pos (by positivity)).le) (by decide)
  rw [gap]
  field_simp
  nlinarith

end MelissenBridge.Further
