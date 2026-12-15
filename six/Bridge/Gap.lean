import Definitions.Greedy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
The first side-gap next to a corner disc of radius x² has radius (x/(1+x))².
We compare square roots. No assumption about the order of the three angles is needed.
-/
namespace MelissenBridge
open Malfatti

noncomputable def gap (x : ℝ) := x / (1 + x)

lemma gap_pos {x : ℝ} (hx : 0 < x) : 0 < gap x := by
  unfold gap
  positivity

lemma gap_lt {x : ℝ} (hx : 0 < x) : gap x < x := by
  rw [gap, div_lt_iff₀ (by linarith : 0 < 1 + x)]
  nlinarith

private lemma both_small {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hx' : x < 4/5) (ys : y ≤ gap x) (zs : z ≤ gap x)
    (angle : x*y + y*z + z*x = 1) : False := by
  have hg : gap x ≤ 4/9 := by
    rw [gap, div_le_iff₀ (by linarith : 0 < 1 + x)]
    linarith
  have a := mul_le_mul hx'.le (ys.trans hg) hy.le (by norm_num)
  have b := mul_le_mul (ys.trans hg) (zs.trans hg) hz.le (by norm_num)
  have c := mul_le_mul (zs.trans hg) hx'.le hx.le (by norm_num)
  linarith

private lemma two_seconds {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (xs : x^2 ≤ gap x) (ys : y^2 ≤ gap x) (zs : z ≤ gap x)
    (angle : x*y + y*z + z*x = 1) : False := by
  have xe : x^2 + x ≤ 1 := by
    rw [gap, le_div_iff₀ (by linarith : 0 < 1+x)] at xs
    apply le_of_mul_le_mul_left _ hx
    linarith
  have xb : x ≤ 5/8 := by nlinarith
  have hg : gap x ≤ 5/13 := by
    rw [gap, div_le_iff₀ (by linarith : 0 < 1+x)]
    linarith
  have yb : y ≤ 5/8 := by nlinarith
  have a := mul_le_mul xb yb hy.le (by norm_num)
  have b := mul_le_mul yb (zs.trans hg) hz.le (by norm_num)
  have c := mul_le_mul (zs.trans hg) xb hx.le (by norm_num)
  linarith

theorem three_heads {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (angle : x*y + y*z + z*x = 1) (a b c : ℕ) (budget : a+b+c ≤ 2) :
    gap x < x^(a+1) ∨ gap x < y^(b+1) ∨ gap x < z^(c+1) := by
  by_contra! h
  obtain ⟨ha,hb,hc⟩ := h
  have ap : 0 < a := by
    by_contra! hh
    have : a = 0 := by omega
    simp [this, (gap_lt hx).not_ge] at ha
  have al : a ≤ 2 := by omega
  have xb : x < 4/5 := by
    by_contra! hi
    have xq : 1 < x^2 + x := by nlinarith
    have xc : 1 < x^3 + x^2 := by
      have h2 : (4/5 : ℝ)^2 ≤ x^2 := by nlinarith
      nlinarith [mul_le_mul hi h2 (sq_nonneg _) hx.le]
    have dis : a = 1 ∨ a = 2 := by omega
    rw [gap, le_div_iff₀ (by linarith : 0 < 1+x)] at ha
    rcases dis with rfl | rfl
    · norm_num at ha
      nlinarith [mul_lt_mul_of_pos_left xq hx]
    · norm_num at ha
      nlinarith [mul_lt_mul_of_pos_left xc hx]
  have cases : (a=1 ∧ b=1 ∧ c=0) ∨ (a=1 ∧ b=0 ∧ c=1) ∨ (b=0 ∧ c=0) := by omega
  rcases cases with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl⟩
  · norm_num at hc
    exact two_seconds hx hy hz ha hb hc angle
  · norm_num at hb
    exact two_seconds hx hz hy ha hc hb (by linarith)
  · norm_num at hb hc
    exact both_small hx hy hz xb hb hc angle

/-- Strict even at ties between different chains.  The radius is the square of a head. -/
theorem gap_lt_some_head (T : Triangle) (m : Fin 3 → ℕ) (h : ∑ i, m i ≤ 2) (i : Fin 3) :
    ∃ j, gap (T.t i) < T.t j ^ (m j + 1) := by
  rw [Fin.sum_univ_three] at h
  have eq := T.angle_sum
  fin_cases i
  · rcases three_heads (T.pos 0) (T.pos 1) (T.pos 2) eq (m 0) (m 1) (m 2) h with p|p|p
    · exact ⟨0,p⟩
    · exact ⟨1,p⟩
    · exact ⟨2,p⟩
  · rcases three_heads (T.pos 1) (T.pos 2) (T.pos 0) (by linarith) (m 1) (m 2) (m 0)
        (by omega) with p|p|p
    · exact ⟨1,p⟩
    · exact ⟨2,p⟩
    · exact ⟨0,p⟩
  · rcases three_heads (T.pos 2) (T.pos 0) (T.pos 1) (by linarith) (m 2) (m 0) (m 1)
        (by omega) with p|p|p
    · exact ⟨2,p⟩
    · exact ⟨0,p⟩
    · exact ⟨1,p⟩

end MelissenBridge
