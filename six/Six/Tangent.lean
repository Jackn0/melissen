import Six.Motion
namespace MelissenBridge.Cells
open Malfatti Six Model

/-! Supporting affine functions for powers, the third angular coordinate,
and the side gap. All slopes and intercepts use natural numbers. -/

def alpha (u : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => alpha u k + (4*(k+1))*u^(4*(k+1)-1)*grid^(20-4*(k+1))
def beta (u : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => beta u k + (4*(k+1)-1)*u^(4*(k+1))*grid^(20-4*(k+1))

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

lemma power_line {x : ℝ} (hx : 0 ≤ x) (u p : ℕ) (pos : 1 ≤ p) (lim : p ≤ 20) :
    ((p*u^(p-1)*grid^(20-p):ℕ):ℝ)*(grid*x) ≤
      (grid:ℝ)^20*x^p + (((p-1)*u^p*grid^(20-p):ℕ):ℝ) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show p ≠ 0 by omega)
  have t := tangent (mul_nonneg gpos.le hx) (Nat.cast_nonneg (α:=ℝ) u) k
  have b := mul_le_mul_of_nonneg_left t (pow_nonneg gpos.le (20-(k+1)))
  rw [mul_pow,mul_add,← mul_assoc _ ((grid:ℝ)^(k+1)) _,← pow_add, Nat.sub_add_cancel lim] at b
  simp only [Nat.succ_sub_one]
  push_cast
  rw [show 20 - (k+1) = 19-k by omega] at b
  simp only [Nat.succ_eq_add_one]
  linarith only [b]

lemma score_line (T : Triangle) (i : Fin 3) (u k : ℕ) (lim : k ≤ 5) :
    (alpha u k:ℝ)*(grid*T.t i) ≤ (grid:ℝ)^20 * score T i k + beta u k := by
  induction k with
  | zero => simp [alpha,beta,score]
  | succ k ih =>
    have h := ih (by omega)
    have e := power_line (T.pos i).le u (4*(k+1)) (by omega) (by omega)
    rw [alpha,beta,Nat.cast_add,Nat.cast_add,stepScore,value,← pow_mul]
    linarith only [h,e]

theorem z_line (T : Triangle) (u v : ℕ) :
    2*(grid:ℝ)^2*(u+v) ≤ ((u:ℝ)+v)^2*Z T +
        ((grid:ℝ)^2+v^2)*X T + ((grid:ℝ)^2+u^2)*Y T := by
  have xp : 0 < X T := mul_pos gpos (T.pos _)
  have yp : 0 < Y T := mul_pos gpos (T.pos _)
  apply le_of_mul_le_mul_left _ (add_pos xp yp)
  have eq := congrArg (fun z => ((u:ℝ)+v)^2*z) (xyz T)
  linarith only [eq, mul_nonneg (sq_nonneg (grid:ℝ)) (sq_nonneg (X T+Y T-u-v)),
    sq_nonneg (v*X T-u*Y T)]

theorem gap_line {T : Triangle} {r : Rect} (h : Here r T) :
    (r.l:ℝ)^4 ≤ ((grid:ℝ)+r.l)^4 * gapR T ^ 2 := by
  have p := T.pos 2
  have g := gpos
  have a : (r.l:ℝ) ≤ ((grid:ℝ)+r.l) * gap (T.t 2) := by
    rw [gap,← mul_div_assoc,le_div_iff₀ (by positivity)]
    have l : (r.l:ℝ) ≤ (grid:ℝ)*T.t 2 := h.1
    linarith only [l]
  have f := pow_le_pow_left₀ (Nat.cast_nonneg _) a 4
  rw [mul_pow] at f
  apply f.trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have e := pow_le_pow_left₀ (wpos p).le (gap_upper T 2) 2
  rw [w,← pow_mul] at e
  exact e

end MelissenBridge.Cells
