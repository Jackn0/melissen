import T.Sharp

/-! Gap inside three tangent discs. Work with unnormalised barycentric
coefficients so no division and no choice of circumcentre is needed. -/
namespace MelissenBridge.Further
open Malfatti Triangle Six Model Ties

lemma variance {a b c r x y h u v w z : ℝ}
    (pu : 0 ≤ u) (pv : 0 ≤ v) (pw : 0 ≤ w)
    (ab : (a+b)^2 = x^2+(a-b)^2)
    (ac : (a+c)^2 = y^2+(a-c)^2)
    (bc : (b+c)^2 = (x-y)^2+(b-c)^2)
    (l : (a+r)^2 ≤ z^2+(h-a)^2)
    (m : (b+r)^2 ≤ (x-z)^2+(h-b)^2)
    (n : (c+r)^2 ≤ (y-z)^2+(h-c)^2)
    (X : (u+v+w)*z = v*x+w*y)
    (H : (u+v+w)*h = u*a+v*b+w*c) :
    (u*a-v*b-w*c+(u+v+w)*r)^2 + 4*((u+v+w)*r)*(v*b+w*c) ≤ 4*(v*b)*(w*c) := by
  have L := mul_le_mul_of_nonneg_left l (mul_nonneg (add_nonneg (add_nonneg pu pv) pw) pu)
  have M := mul_le_mul_of_nonneg_left m (mul_nonneg (add_nonneg (add_nonneg pu pv) pw) pv)
  have N := mul_le_mul_of_nonneg_left n (mul_nonneg (add_nonneg (add_nonneg pu pv) pw) pw)
  have rX : ((u+v+w)*z - (v*x+w*y))^2 = 0 := by rw [X,sub_self];norm_num
  have rH : ((u+v+w)*h - (u*a+v*b+w*c))^2 = 0 := by rw [H,sub_self];norm_num
  linear_combination L + M + N + rX + rH - u*v*ab - u*w*ac - v*w*bc

lemma inside_small {a b c r x y h u v w z : ℝ}
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pu : 0 ≤ u) (pv : 0 ≤ v) (pw : 0 ≤ w)
    (positive : 0 < u+v+w)
    (ab : (a+b)^2 = x^2+(a-b)^2)
    (ac : (a+c)^2 = y^2+(a-c)^2)
    (bc : (b+c)^2 = (x-y)^2+(b-c)^2)
    (l : (a+r)^2 ≤ z^2+(h-a)^2)
    (m : (b+r)^2 ≤ (x-z)^2+(h-b)^2)
    (n : (c+r)^2 ≤ (y-z)^2+(h-c)^2)
    (X : (u+v+w)*z = v*x+w*y)
    (H : (u+v+w)*h = u*a+v*b+w*c)
    (br : b < 9*r) (cr : 4*c < 9*r) : False := by
  have d := variance pu pv pw ab ac bc l m n X H
  have rp : 0 < r := by linarith only [pb,br]
  have e : v*b + 4*(w*c) < 9*((u+v+w)*r) := by
    rcases lt_or_eq_of_le pu with p|p
    · linarith only [mul_pos p rp,mul_le_mul_of_nonneg_left br.le pv,mul_le_mul_of_nonneg_left cr.le pw]
    rcases lt_or_eq_of_le pv with q|q
    · linarith only [mul_lt_mul_of_pos_left br q,mul_le_mul_of_nonneg_left cr.le pw,
        mul_nonneg pu rp.le]
    · have wpos : 0 < w := by linarith
      subst u v
      linarith only [mul_lt_mul_of_pos_left cr wpos]
  rcases eq_or_lt_of_le (add_nonneg (mul_nonneg pv pb.le) (mul_nonneg pw pc.le)) with h0|hp
  · have vb : v*b = 0 := by linarith only [h0,mul_nonneg pv pb.le,mul_nonneg pw pc.le]
    have wc : w*c = 0 := by linarith only [h0,vb]
    rw [vb,wc] at d
    have u0 := mul_nonneg pu pa.le
    have p := sq_pos_of_pos (add_pos_of_nonneg_of_pos u0 (mul_pos positive rp))
    linarith only [p,d]
  · linarith only [mul_lt_mul_of_pos_right e hp,d,sq_nonneg (v*b-2*(w*c)),
      sq_nonneg (u*a-v*b-w*c+(u+v+w)*r)]

end MelissenBridge.Further
