import Six.Reverse

/-! A Descartes bound with no topological, orientation or strict convexity
precondition. Measure all curvatures in units of the largest curvature. -/
namespace MelissenBridge.FourContact
open Malfatti Variational

private def det (x y z p q r : ℝ) := x*y*z + 2*p*q*r - x*r^2 - y*q^2 - z*p^2

private lemma plane (a b c d e f : ℝ) :
    det (a^2+b^2) (c^2+d^2) (e^2+f^2) (a*c+b*d) (a*e+b*f) (c*e+d*f) = 0 := by
  unfold det
  ring

set_option maxHeartbeats 1000000 in
private lemma descartes_eq (x y z : ℝ) :
    det ((1+x)^2) ((1+y)^2) ((1+z)^2)
      ((1+x)*(1+y)-2) ((1+x)*(1+z)-2) ((1+y)*(1+z)-2) =
    -4 * ((1-(x+y+z))^2 - 4*(x*y+x*z+y*z)) := by
  unfold det
  ring

noncomputable def u (A D : Disc) : ℝ := (A.x-D.x)/A.r
noncomputable def v (A D : Disc) : ℝ := (A.y-D.y)/A.r
noncomputable def t (A D : Disc) : ℝ := D.r/A.r

variable {A B C D : Disc}

lemma norm (a : 0 < A.r) (ad : Touches A D) :
    u A D ^ 2 + v A D ^ 2 = (1+t A D)^2 := by
  unfold u v t
  field_simp
  unfold Touches at ad
  linarith only [ad]

lemma pair (a : 0 < A.r) (b : 0 < B.r) (ab : Touches A B)
    (ad : Touches A D) (bd : Touches B D) :
    u A D*u B D + v A D*v B D = (1+t A D)*(1+t B D)-2 := by
  unfold u v t
  field_simp
  unfold Touches at *
  linarith only [ad,bd,ab]

theorem descartes (a : 0 < A.r) (b : 0 < B.r) (c : 0 < C.r)
    (ab : Touches A B) (ac : Touches A C) (ad : Touches A D)
    (bc : Touches B C) (bd : Touches B D) (cd : Touches C D) :
    (1-(t A D+t B D+t C D))^2 = 4*(t A D*t B D+t A D*t C D+t B D*t C D) := by
  have e := plane (u A D) (v A D) (u B D) (v B D) (u C D) (v C D)
  rw [norm a ad,norm b bd,norm c cd,pair a b ab ad bd,pair a c ac ad cd,
      pair b c bc bd cd,descartes_eq] at e
  linarith only [e]

lemma branch {x y z : ℝ} (px : 0 < x) (py : 0 < y) (pz : 0 < z)
    (hx : x ≤ 1) (hy : y ≤ 1) (hz : z ≤ 1)
    (eq : (1-(x+y+z))^2 = 4*(x*y+x*z+y*z)) :
    0 < 1-(x+y+z) := by
  by_contra! neg
  linarith only [neg,eq,mul_le_mul_of_nonneg_left hx px.le,
    mul_le_mul_of_nonneg_left hy py.le,mul_le_mul_of_nonneg_left hz pz.le,
    mul_pos px py,mul_pos px pz,mul_pos py pz]

lemma reciprocal {a b d : ℝ} (pa : 0 < a) (pb : 0 < b) (pd : 0 < d) :
    2*d ≤ a*(d/b)+b*(d/a) := by
  field_simp
  nlinarith only [sq_nonneg (a-b)]

lemma am_three {a b c : ℝ} (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) :
    27*a*b*c ≤ (a+b+c)^3 := by
  have h : 0 ≤ (a+b+c)*((a-b)^2+(a-c)^2+(b-c)^2) := by positivity
  linarith only [h,mul_nonneg pa.le (sq_nonneg (b-c)),mul_nonneg pb.le (sq_nonneg (a-c)),
    mul_nonneg pc.le (sq_nonneg (a-b))]

lemma lower_pair {a b c d : ℝ} (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) :
    27*d^2 ≤ (a+b+c)^2*((d/a)*(d/b)+(d/a)*(d/c)+(d/b)*(d/c)) := by
  field_simp
  linarith only [am_three pa pb pc]

lemma sum_lower {a b c d : ℝ} (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) :
    9*d ≤ (a+b+c)*(d/a+d/b+d/c) := by
  have x : a*(d/a) = d := by field_simp
  have y : b*(d/b) = d := by field_simp
  have z : c*(d/c) = d := by field_simp
  linarith only [x,y,z,reciprocal pa pb pd,reciprocal pa pc pd,reciprocal pb pc pd]

theorem four_small (a : 0 < A.r) (b : 0 < B.r) (c : 0 < C.r) (d : 0 < D.r)
    (ha : D.r ≤ A.r) (hb : D.r ≤ B.r) (hc : D.r ≤ C.r)
    (ab : Touches A B) (ac : Touches A C) (ad : Touches A D)
    (bc : Touches B C) (bd : Touches B D) (cd : Touches C D) :
    125 * D.r^2 ≤ A.r^2+B.r^2+C.r^2 := by
  have eq := descartes a b c ab ac ad bc bd cd
  unfold t at eq
  have e := branch (div_pos d a) (div_pos d b) (div_pos d c) ((div_le_one a).mpr ha)
    ((div_le_one b).mpr hb) ((div_le_one c).mpr hc) eq
  let s := A.r+B.r+C.r
  let h := 1-(D.r/A.r+D.r/B.r+D.r/C.r)
  have sp : 0 < s := by unfold s;positivity
  have hp : 0 < h := e
  have big : 1038/100*D.r ≤ s*h := by
    by_contra! g
    have u := pow_lt_pow_left₀ g (mul_pos sp hp).le (by decide : (2:ℕ) ≠ 0)
    rw [mul_pow s h] at u
    unfold h at u
    rw [eq] at u
    unfold s at u
    linarith only [u,lower_pair a b c d,sq_pos_of_pos d]
  have j : 1938/100*D.r ≤ A.r+B.r+C.r := by
    unfold s h at big
    linarith only [big,sum_lower a b c d]
  linarith only [pow_le_pow_left₀ (by positivity) j 2,sq_nonneg (A.r-B.r),
    sq_nonneg (A.r-C.r),sq_nonneg (B.r-C.r),sq_nonneg D.r]

end MelissenBridge.FourContact
