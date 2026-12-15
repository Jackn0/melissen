import Six.Blend
namespace MelissenBridge.Cells
open Malfatti

def grid : ℕ := 4096
def scale : ℕ := 67108864
def bias : ℕ := 1073741824

theorem gpos : 0 < (grid : ℝ) := by norm_num [grid]
theorem spos : 0 < (scale : ℝ) := by norm_num [scale]

noncomputable def X (T : Triangle) : ℝ := grid * T.t 2
noncomputable def Y (T : Triangle) : ℝ := grid * T.t 1
noncomputable def Z (T : Triangle) : ℝ := grid * T.t 0

def Sorted (T : Triangle) := T.t 0 ≤ T.t 1 ∧ T.t 1 ≤ T.t 2

lemma xyz (T : Triangle) : X T * Y T + Z T * (X T + Y T) = (grid:ℝ)^2 := by
  unfold X Y Z
  linear_combination (grid:ℝ)^2 * T.angle_sum

structure Rect where
  l : ℕ
  h : ℕ
  d : ℕ
  e : ℕ
  deriving Repr

def domain : Rect := ⟨2048,4096,1536,4096⟩

def Here (r : Rect) (T : Triangle) :=
  (r.l:ℝ) ≤ X T ∧ X T ≤ r.h ∧ (r.d:ℝ) ≤ Y T ∧ Y T ≤ r.e

variable {r : Rect} {T : Triangle}

theorem start (o : Sorted T) : Here domain T := by
  have pos := T.pos
  have lt := T.lt_one
  have l : 1/2 ≤ T.t 2 := by
    by_contra! b
    have a : T.t 2 * T.t 1 ≤ (1/2:ℝ)^2 := by
      rw [sq]; exact mul_le_mul b.le (o.2.trans b.le) (pos _).le (by norm_num)
    have f : T.t 0 * T.t 1 ≤ T.t 2 * T.t 1 :=
      mul_le_mul_of_nonneg_right (o.1.trans o.2) (pos _).le
    have g := mul_le_mul_of_nonneg_left o.1 (pos 2).le
    linarith only [T.angle_sum,a,f,g]
  have d : 3/8 ≤ T.t 1 := by
    by_contra! b
    have a : T.t 0 * T.t 1 ≤ (3/8:ℝ)^2 := by
      rw [sq]; exact mul_le_mul (o.1.trans b.le) b.le (pos _).le (by norm_num)
    have f := mul_le_mul_of_nonneg_left (lt 2).le (pos 1).le
    have g := mul_le_mul (lt 2).le o.1 (pos _).le (show (0:ℝ) ≤ 1 by norm_num)
    linarith only [T.angle_sum,a,f,g,b]
  norm_num [Here,X,Y,domain,grid]
  exact ⟨by linarith only [l],by linarith only [lt 2],by linarith only [d],by linarith only [lt 1]⟩

def outside (r : Rect) : Bool :=
  decide (r.h < r.d ∨ r.e*r.e + 2*r.e*r.h < grid^2)

theorem outside_false (o : Sorted T) (h : Here r T) (bad : outside r = true) : False := by
  have z := mul_le_mul_of_nonneg_left o.1 gpos.le
  have y := mul_le_mul_of_nonneg_left o.2 gpos.le
  change Z T ≤ Y T at z
  change Y T ≤ X T at y
  have xp : 0 ≤ X T := mul_nonneg gpos.le (T.pos _).le
  have yp : 0 ≤ Y T := mul_nonneg gpos.le (T.pos _).le
  obtain ⟨_,xh,dl,yh⟩ := h
  rcases of_decide_eq_true bad with b|b
  · exact (show (r.h:ℝ) < r.d by exact_mod_cast b).not_ge (dl.trans (y.trans xh))
  · have small : (r.e:ℝ)*r.e + 2*r.e*r.h < (grid:ℝ)^2 := by exact_mod_cast b
    have a := mul_le_mul xh yh yp (by positivity)
    have c := mul_le_mul (z.trans yh) (add_le_add xh yh) (add_nonneg xp yp) (by positivity)
    linarith only [a,c,xyz T,small]

def left (r : Rect) := {r with h := (r.l + r.h)/2}
def right (r : Rect) := {r with l := (r.l + r.h)/2}
def bottom (r : Rect) := {r with e := (r.d + r.e)/2}
def top (r : Rect) := {r with d := (r.d + r.e)/2}

lemma splitX (h : Here r T) : Here (left r) T ∨ Here (right r) T := by
  rcases le_total (X T) (((r.l+r.h)/2 : ℕ):ℝ) with a|a
  · exact .inl ⟨h.1,a,h.2.2⟩
  · exact .inr ⟨a,h.2⟩

lemma splitY (h : Here r T) : Here (bottom r) T ∨ Here (top r) T := by
  rcases le_total (Y T) (((r.d+r.e)/2 : ℕ):ℝ) with a|a
  · exact .inl ⟨h.1,h.2.1,h.2.2.1,a⟩
  · exact .inr ⟨h.1,h.2.1,a,h.2.2.2⟩

end MelissenBridge.Cells
