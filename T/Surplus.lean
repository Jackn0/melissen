import T.StripeProof
import T.Ratio

namespace MelissenBridge.Spare
open Malfatti Triangle Six Model Further Cells Further.Rich Graphs Accel
variable {T : Triangle} {B : ℝ} {n : ℕ} {r : Rect} {q : Budget}
variable {u v : ℝ} {l : List Tile} {g : Graph} {c : Raw}

theorem funded (h : Paid T n B) (q : Budget) (total : q.a+q.b+q.c+q.k+1 = n)
    (k : q.k ≤ 6) :
    1 + (score T 0 q.c + score T 1 q.b + score T 2 q.a) + credit T (min q.k 4) + ((q.k-4:ℕ):ℝ)*w (T.t 0)^2 ≤ B := by
  let m := Cells.counts q
  have len : (trunk m).length + q.k = n := by
    rw [trunk_len,Fin.sum_univ_three]
    simp [m,Cells.counts]
    omega
  have score_eq : price T (trunk m) =
      1 + (score T 0 q.c + score T 1 q.b + score T 2 q.a) := by
    rw [trunk_price]
    change (1 + ∑ i, score T i (m i)) = _
    simp [Fin.sum_univ_three,m,Cells.counts]
  have nd := trunk_unique m
  have valid := trunk_basic m
  have rad (i : Fin 3) (b : Bool) : (place T (.aux i 0 b)).r = w (T.t i) := by
    rw [extra_place,extra_r]
  by_cases small : q.k ≤ 4
  · simpa only [min_eq_left small,Nat.sub_eq_zero_of_le small,Nat.cast_zero,zero_mul,add_zero] using
      Rich.funded h q total small
  have cases : q.k = 5 ∨ q.k = 6 := by omega
  rcases cases with z|z
  · have u := h (.aux 0 0 false :: .aux 1 0 true :: .aux 1 0 false :: .aux 2 0 true ::
        .aux 2 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    simp only [price_cons,score_eq,rad] at u
    norm_num [credit,z]
    linarith only [u]
  · have u := h (.aux 0 0 true :: .aux 0 0 false :: .aux 1 0 true :: .aux 1 0 false ::
        .aux 2 0 true :: .aux 2 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    simp only [price_cons,score_eq,rad] at u
    norm_num [credit,z]
    linarith only [u]

private lemma combine {x y z C F H J A B R W L M N sx sy sz g ax ay az : ℝ}
    (c : 0 ≤ C) (h : 0 ≤ H) (j : 0 ≤ J) (f : 0 ≤ F)
    (hx : A*x ≤ F*sx+ax) (hy : B*y ≤ F*sy+ay) (hz : C*z ≤ F*sz+az)
    (gap : W ≤ J*g) (plane : R ≤ H*z+L*x+M*y) (bound : 1+(sz+sy+sx)+g ≤ N) :
    ((F*H+C*R)*J + W*H*F + A*H*J*x + B*H*J*y) -
      ((ax+ay+az)*H*J + C*L*J*x + C*M*J*y) ≤ H*J*F*N := by
  have hj := mul_nonneg h j
  linarith only [mul_le_mul_of_nonneg_left hx hj,mul_le_mul_of_nonneg_left hy hj,
    mul_le_mul_of_nonneg_left hz hj,mul_le_mul_of_nonneg_left gap (mul_nonneg h f),
    mul_le_mul_of_nonneg_left plane (mul_nonneg c j),mul_le_mul_of_nonneg_left bound (mul_nonneg hj f)]


theorem line_sound {T : Triangle} {r : Rect} {q : Budget} (here : Here r T)
    (size : q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) (bound : 1 + (score T 0 q.c + score T 1 q.b + score T 2 q.a) + credit T q.k ≤ B) (u v w : ℕ) :
    affine (Rich.line r.l r.d u v w q) (X T) (Y T) ≤ (Rich.line r.l r.d u v w q).den * B := by
  have hx : (Rich.alpha u q.a:ℝ)*X T ≤ (grid:ℝ)^48*score T 2 q.a + Rich.beta u q.a :=
    Rich.score_line T 2 u _ (by omega)
  have hy : (Rich.alpha v q.b:ℝ)*Y T ≤ (grid:ℝ)^48*score T 1 q.b + Rich.beta v q.b :=
    Rich.score_line T 1 v _ (by omega)
  have hz : (Rich.alpha w q.c:ℝ)*Z T ≤ (grid:ℝ)^48*score T 0 q.c + Rich.beta w q.c :=
    Rich.score_line T 0 w _ (by omega)
  simp only [Rich.line,affine]
  have g := Rich.gap_support here q.k
  push_cast at g ⊢
  exact combine (Nat.cast_nonneg _) (sq_nonneg _) (by positivity) (by positivity)
    hx hy hz g (z_line T u v) bound


def coins (r : Rect) := Threshold.basicLow r (.aux 0 0 true)

lemma coins_price (h : Here r T) :
    ((coins r).num:ℝ)^4 ≤ ((coins r).den:ℝ)^4 * w (T.t 0)^2 := by
  have pos := (Threshold.leftValid h 0).1
  have d : 0 < ((coins r).den:ℝ) := by
    change 0 < (((Threshold.leftEnd r 0).num + (Threshold.leftEnd r 0).den:ℕ):ℝ)
    push_cast;positivity
  have a : (coins r).val^2 ≤ w (T.t 0) := by
    rw [← extra_r T 0 true,← extra_place]
    exact Threshold.low_valid h (by rfl)
  have b := pow_le_pow_left₀ (sq_nonneg _) a 2
  rw [← pow_mul,Threshold.Ratio.val,div_pow,div_le_iff₀ (by positivity)] at b
  rw [mul_comm]
  exact b

def boost (j : Jet) (m d : ℕ) : Jet :=
  ⟨j.den*d,j.base*d+j.den*m,j.pen*d,j.px*d,j.py*d,j.nx*d,j.ny*d⟩

lemma boost_valid (j : Jet) (m d : ℕ) (x y b : ℝ)
    (h : affine j x y ≤ j.den * (B-b)) (e : (m:ℝ) ≤ d * b) :
    affine (boost j m d) x y ≤ (boost j m d).den * B := by
  simp only [affine,boost] at h ⊢
  push_cast
  linarith only [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α:=ℝ) d),
    mul_le_mul_of_nonneg_left e (Nat.cast_nonneg (α:=ℝ) j.den)]

def full (r : Rect) (q : Budget) :=
  boost (Rich.jet r {q with k := min q.k 4}) ((q.k-4)*(coins r).num^4) ((coins r).den^4)

theorem full_sound (here : Here r T)
    (size : q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 6)
    (pay : Paid T n B) (total : q.a+q.b+q.c+q.k+1 = n) :
    affine (full r q) (X T) (Y T) ≤ (full r q).den * B := by
  refine boost_valid _ _ _ _ _ (((q.k-4:ℕ):ℝ)*w (T.t 0)^2) ?_ ?_
  · apply Spare.line_sound (q:={q with k := min q.k 4}) here ⟨size.1,size.2.1,size.2.2.1,min_le_right _ _⟩
    exact le_sub_iff_add_le.mpr (Spare.funded pay q total size.2.2.2)
  · push_cast
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left (coins_price here) (Nat.cast_nonneg _)
end MelissenBridge.Spare
