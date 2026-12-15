import T.Accounts
namespace MelissenBridge.Further.Rich
open Malfatti Triangle Six Model Graphs Cells
variable {T : Triangle} {B : ℝ} {n : ℕ} {r : Rect} {q : Budget}

def alpha (u : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => alpha u k + (4*(k+1))*u^(4*(k+1)-1)*grid^(48-4*(k+1))
def beta (u : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => beta u k + (4*(k+1)-1)*u^(4*(k+1))*grid^(48-4*(k+1))

lemma tangent {x u : ℝ} (hx : 0 ≤ x) (hu : 0 ≤ u) (k : ℕ) :
    ((k:ℝ)+1)*u^k*x ≤ x^(k+1)+k*u^(k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have p : 0 ≤ ((k:ℝ)+1)*u^k*(x-u)^2 := by positivity
    push_cast
    rw [pow_succ x (k+1),pow_succ u (k+1),pow_succ u k]
    rw [pow_succ u k] at ih
    linarith only [p,mul_le_mul_of_nonneg_left ih hx]

lemma power_line {x : ℝ} (hx : 0 ≤ x) (u p : ℕ) (pos : 1 ≤ p) (lim : p ≤ 48) :
    ((p*u^(p-1)*grid^(48-p):ℕ):ℝ)*(grid*x) ≤
      (grid:ℝ)^48*x^p + (((p-1)*u^p*grid^(48-p):ℕ):ℝ) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show p ≠ 0 by omega)
  have t := tangent (mul_nonneg gpos.le hx) (Nat.cast_nonneg (α:=ℝ) u) k
  have b := mul_le_mul_of_nonneg_left t (pow_nonneg gpos.le (48-(k+1)))
  rw [mul_pow,mul_add,← mul_assoc _ ((grid:ℝ)^(k+1)) _,← pow_add, Nat.sub_add_cancel lim] at b
  simp only [Nat.succ_sub_one]
  push_cast
  rw [show 48 - (k+1) = 47-k by omega] at b
  simp only [Nat.succ_eq_add_one]
  linarith only [b]

lemma score_line (T : Triangle) (i : Fin 3) (u k : ℕ) (lim : k ≤ 12) :
    (alpha u k:ℝ)*(grid*T.t i) ≤ (grid:ℝ)^48 * score T i k + beta u k := by
  induction k with
  | zero => simp [alpha,beta,score]
  | succ k ih =>
    have h := ih (by omega)
    have e := power_line (T.pos i).le u (4*(k+1)) (by omega) (by omega)
    rw [alpha,beta,Nat.cast_add,Nat.cast_add,stepScore,value,← pow_mul]
    linarith only [h,e]

noncomputable def credit (T : Triangle) (k : ℕ) : ℝ :=
  (min k 2 : ℕ) * w (T.t 2) ^ 2 + (k-2 : ℕ) * w (T.t 1) ^ 2

theorem funded (h : Paid T n B) (q : Budget) (total : q.a+q.b+q.c+q.k+1 = n)
    (k : q.k ≤ 4) :
    1 + (score T 0 q.c + score T 1 q.b + score T 2 q.a) + credit T q.k ≤ B := by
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
  have cases : q.k = 0 ∨ q.k = 1 ∨ q.k = 2 ∨ q.k = 3 ∨ q.k = 4 := by omega
  rcases cases with z|z|z|z|z
  · simpa [z,score_eq,credit] using h (trunk m) (by omega) nd valid
  · have u := h (.aux 2 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    simp only [price_cons,score_eq,rad] at u
    norm_num [credit,z]
    linarith only [u]
  · have u := h (.aux 2 0 true :: .aux 2 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    simp only [price_cons,score_eq,rad] at u
    norm_num [credit,z]
    linarith only [u]
  · have u := h (.aux 1 0 false :: .aux 2 0 true :: .aux 2 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    simp only [price_cons,score_eq,rad] at u
    norm_num [credit,z]
    linarith only [u]
  · have u := h (.aux 1 0 true :: .aux 1 0 false :: .aux 2 0 true :: .aux 2 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    simp only [price_cons,score_eq,rad] at u
    norm_num [credit,z]
    linarith only [u]

theorem quarter {i : Fin 3} {l : ℕ} (h : (l:ℝ) ≤ (grid:ℝ)*T.t i) :
    (l:ℝ)^4 ≤ ((grid:ℝ)+l)^4 * w (T.t i) ^ 2 := by
  have p := T.pos i
  have g := gpos
  have a : (l:ℝ) ≤ ((grid:ℝ)+l) * gap (T.t i) := by
    rw [gap,← mul_div_assoc,le_div_iff₀ (by positivity)]
    linarith only [h]
  have f := pow_le_pow_left₀ (Nat.cast_nonneg _) a 4
  rw [mul_pow] at f
  rw [w,← pow_mul]
  exact f

theorem gap_support (h : Here r T) (k : ℕ) :
    ((min k 2 : ℕ):ℝ)*r.l^4*((grid:ℝ)+r.d)^4 + ((k-2 : ℕ):ℝ)*r.d^4*((grid:ℝ)+r.l)^4 ≤
    ((grid:ℝ)+r.l)^4 * ((grid:ℝ)+r.d)^4 * credit T k := by
  have x := quarter (T:=T) (i:=2) (l:=r.l) h.1
  have y := quarter (T:=T) (i:=1) (l:=r.d) h.2.2.1
  have a := mul_le_mul_of_nonneg_left x
    (show 0 ≤ ((min k 2 : ℕ):ℝ)*((grid:ℝ)+r.d)^4 by positivity)
  have b := mul_le_mul_of_nonneg_left y
    (show 0 ≤ ((k-2 : ℕ):ℝ)*((grid:ℝ)+r.l)^4 by positivity)
  unfold credit
  linarith only [a,b]

end MelissenBridge.Further.Rich
