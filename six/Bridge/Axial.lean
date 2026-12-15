import Bridge.Reduction
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
Direct axis estimate, independent of contact graphs and of the four-disc result.
s is the sine of the apex half-angle. Write x in the direction from the apex to
the base. At x the available radius on the axis is 1+s*x. d is the unused radius.
-/
namespace MelissenBridge.Axial
open Malfatti

variable {s q : ℝ} {n : ℕ}

lemma prior_step (d : Fin (n+1) → ℝ) (i : Fin n) :
    ∑ j ∈ Finset.Iio i.succ, d j =
      ∑ j ∈ Finset.Iio i.castSucc, d j + d i.castSucc := by
  have e : Finset.Iio i.succ = insert i.castSucc (Finset.Iio i.castSucc) := by
    ext j
    simp only [Finset.mem_Iio, Finset.mem_insert]
    rw [Fin.ext_iff, Fin.lt_def, Fin.lt_def, Fin.val_succ, Fin.val_castSucc]
    omega
  rw [e, Finset.sum_insert (by simp), add_comm]

/-- The total drift of a projected chain is paid for by its off-axis losses. -/
lemma telescope (r d : Fin (n+1) → ℝ) (hs : 0 < s) (hq : 0 < q) (hl : q ≤ 1)
    (hd : ∀ i, 0 ≤ d i)
    (base : r 0 + (1-3*s)*d 0 ≤ 1)
    (step : ∀ i : Fin n, r i.succ + (1-3*s)*d i.succ ≤
      q*(r i.castSucc + (1-3*s)*d i.castSucc) + 6*s*d i.castSucc) (i : Fin (n+1)) :
    r i + (1-3*s)*d i ≤ q^i.val + 6*s*(∑ j ∈ Finset.Iio i, d j) := by
  induction i using Fin.induction with
  | zero =>
    have h : Finset.Iio (0 : Fin (n+1)) = ∅ := by ext j; simp
    simpa [h] using base
  | succ i ih =>
    have hnn : 0 ≤ 6*s*(∑ j ∈ Finset.Iio i.castSucc, d j) :=
      mul_nonneg (by positivity) (Finset.sum_nonneg fun j _ => hd j)
    rw [prior_step, Fin.val_succ, pow_succ]
    simp only [Fin.val_castSucc] at ih
    linarith only [step i, mul_le_mul_of_nonneg_left ih hq.le,
      mul_le_mul_of_nonneg_right hl hnn]

lemma energy (r d : Fin (n+1) → ℝ) (hs : 0 < s) (budget : 24*((n:ℝ)+1)*s ≤ 1)
    (hr : ∀ i, 1/2 ≤ r i ∧ r i ≤ 1) (hd : ∀ i, 0 ≤ d i)
    (hp : ∀ i : Fin (n+1), 1/2 ≤ q^i.val ∧ q^i.val ≤ 1)
    (drift : ∀ i, r i + (1-3*s)*d i ≤ q^i.val + 6*s*(∑ j ∈ Finset.Iio i, d j)) :
    ∑ i, r i ^ 2 ≤ ∑ i : Fin (n+1), (q^i.val)^2 := by
  let D := ∑ j, d j
  have hD : 0 ≤ D := Finset.sum_nonneg fun j _ => hd j
  have hs' : 1/2 ≤ 1-3*s := by nlinarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) n) hs.le]
  have one (i : Fin (n+1)) : r i ^ 2 + d i / 2 ≤ (q^i.val)^2 + 12*s*D := by
    have sub : ∑ j ∈ Finset.Iio i, d j ≤ D :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun j _ _ => hd j)
    have e : r i - q^i.val ≤ 6*s*D - d i / 2 := by
      linarith only [drift i, mul_le_mul_of_nonneg_left sub (by positivity : 0 ≤ 6*s),
        mul_le_mul_of_nonneg_right hs' (hd i)]
    have a : 1 ≤ r i + q^i.val := by linarith [(hr i).1, (hp i).1]
    have b : r i + q^i.val ≤ 2 := by linarith [(hr i).2, (hp i).2]
    linarith only [mul_le_mul_of_nonneg_right e (by linarith : 0 ≤ r i + q^i.val),
      mul_le_mul_of_nonneg_left a (hd i), mul_le_mul_of_nonneg_left b (by positivity : 0 ≤ 6*s*D)]
  have total := Finset.sum_le_sum (s := Finset.univ) (fun i _ => one i)
  simp only [Finset.sum_add_distrib, div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at total
  simp only [← div_eq_mul_inv] at total
  have charge := mul_le_mul_of_nonneg_right budget hD
  dsimp [D] at total charge
  linarith only [total,charge]

lemma power_bounds (hs : 0 < s) (hq : 0 < q) (rel : (1+s)*q = 1-s)
    (budget : 24*((n:ℝ)+1)*s ≤ 1) (i : Fin (n+1)) : 1/2 ≤ q^i.val ∧ q^i.val ≤ 1 := by
  have hl : q ≤ 1 := by nlinarith
  have lo : -2*s ≤ q-1 := by nlinarith
  have hi : (i.val : ℝ) ≤ (n:ℝ)+1 := by exact_mod_cast i.isLt.le
  have hp := one_add_mul_le_pow (a := q-1) (by linarith) i.val
  rw [show 1+(q-1) = q by ring] at hp
  refine ⟨?_, pow_le_one₀ hq.le hl⟩
  linarith only [budget, hp, mul_le_mul_of_nonneg_left lo (Nat.cast_nonneg i.val),
    mul_le_mul_of_nonneg_right hi hs.le]

end MelissenBridge.Axial
