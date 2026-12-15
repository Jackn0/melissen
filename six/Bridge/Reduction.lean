import Modules.Rigidity.Reduce
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
The reference is an arbitrary sequence of squared-radius prefix sums.
In particular it is *not* defined by Malfatti.greedyArea for n ≥ 5.
-/
namespace MelissenBridge
open Malfatti
variable {T : Triangle} {n : ℕ}

/-- Delete any one disc. The remaining packing need not be optimal. -/
theorem first_failure {v p : ℝ} (prev : ∀ P : Packing T n, P.area ≤ v)
    (P : Packing T (n+1)) (bad : v + p^2 < P.area) :
    ∀ i, p < (P.disc i).r := by
  intro i
  rw [P.area_erase i] at bad
  nlinarith [prev (P.erase i), P.radius_nonneg i]

/-- The counterexample can be chosen rigid; all n+1 radii are strictly above p. -/
theorem reduce_rigid {v p : ℝ} (prev : ∀ P : Packing T n, P.area ≤ v)
    (hp : 0 ≤ p)
    (check : ∀ Q : Packing T (n+1), Q.RigidOptimal →
      (∀ i, p < (Q.disc i).r) → Q.area ≤ v + p^2) :
    ∀ P : Packing T (n+1), P.area ≤ v + p^2 := by
  intro P
  obtain ⟨Q,hQ⟩ := Packing.exists_optimal T (n+1)
  refine (hQ P).trans ?_
  by_contra! bad
  have big := first_failure prev Q bad
  exact bad.not_ge (check Q (hQ.rigidOptimal (fun i => hp.trans_lt (big i))) big)

/-- The two integer leaf tests in atlas/FAST.md, with exact real semantics.
R is the *lower* bound R₋ in scaled units. The external implementation is
not trusted by this theorem. -/
structure Box (P : Packing T n) (g : Fin n → ℝ) where
  U : ℕ
  R : ℕ
  B : Fin n → ℕ
  l : Fin n → ℕ
  u_pos : 0 < U
  r_pos : 0 < R
  upper : ∀ i, (R : ℝ) * (P.disc i).r ≤ (B i : ℝ)
  lower : ∀ i, (l i : ℝ) ≤ (U : ℝ) * g i

namespace Box
variable {P : Packing T n} {g : Fin n → ℝ} (A : Box P g)

theorem size (i j : Fin n) (h : A.U * A.B i ≤ A.R * A.l j) :
    (P.disc i).r ≤ g j := by
  have hu : 0 < (A.U : ℝ) := by exact_mod_cast A.u_pos
  have hr : 0 < (A.R : ℝ) := by exact_mod_cast A.r_pos
  have h' : (A.U : ℝ) * A.B i ≤ (A.R : ℝ) * A.l j := by exact_mod_cast h
  apply le_of_mul_le_mul_left _ (mul_pos hu hr)
  linarith [mul_le_mul_of_nonneg_left (A.upper i) hu.le,
            mul_le_mul_of_nonneg_left (A.lower j) hr.le]

theorem area (h : A.U^2 * (∑ i, (A.B i)^2) ≤ A.R^2 * (∑ i, (A.l i)^2)) :
    P.area ≤ ∑ i, (g i)^2 := by
  have hu : 0 < (A.U : ℝ) := by exact_mod_cast A.u_pos
  have hr : 0 < (A.R : ℝ) := by exact_mod_cast A.r_pos
  have h' : (A.U : ℝ)^2 * (∑ i, (A.B i : ℝ)^2) ≤
      (A.R : ℝ)^2 * (∑ i, (A.l i : ℝ)^2) := by exact_mod_cast h
  have upper : (A.R : ℝ)^2 * P.area ≤ ∑ i, (A.B i : ℝ)^2 := by
    rw [Packing.area, Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [← mul_pow]
    exact pow_le_pow_left₀ (mul_nonneg hr.le (P.radius_nonneg i)) (A.upper i) 2
  have lower : ∑ i, (A.l i : ℝ)^2 ≤ (A.U : ℝ)^2 * ∑ i, (g i)^2 := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [← mul_pow]
    exact pow_le_pow_left₀ (Nat.cast_nonneg _) (A.lower i) 2
  apply le_of_mul_le_mul_left _ (mul_pos (pow_pos hu 2) (pow_pos hr 2))
  linarith only [h', mul_le_mul_of_nonneg_left upper (sq_nonneg (A.U : ℝ)),
                    mul_le_mul_of_nonneg_left lower (sq_nonneg (A.R : ℝ))]

end Box

/-- The check can use arbitrary splits. Soundness requires coverage at every split
and a proof of all the bounds at every leaf. -/
inductive Cover (T : Triangle) (g : Fin (n+1) → ℝ) :
    (Packing T (n+1) → Prop) → Prop
  | empty {S} (h : ∀ P, S P → False) : Cover T g S
  | split {S L R} (h : ∀ P, S P → L P ∨ R P) (left : Cover T g L)
      (right : Cover T g R) : Cover T g S
  | leaf {S} (boxes : ∀ P, S P → ∃ A : Box P g,
      (∃ i, A.U * A.B i ≤ A.R * A.l (Fin.last n)) ∨
      A.U^2 * (∑ i, (A.B i)^2) ≤ A.R^2 * (∑ i, (A.l i)^2)) : Cover T g S

theorem Cover.sound {g : Fin (n+1) → ℝ} {S : Packing T (n+1) → Prop}
    (cert : Cover T g S) (P : Packing T (n+1)) (hs : S P)
    (big : ∀ i, g (Fin.last n) < (P.disc i).r) : P.area ≤ ∑ i, (g i)^2 := by
  induction cert with
  | empty h => exact (h P hs).elim
  | split h _ _ l r => exact (h P hs).elim l r
  | leaf h =>
    obtain ⟨A,(⟨i,hi⟩|ha)⟩ := h P hs
    · exact ((big i).not_ge (A.size i _ hi)).elim
    · exact A.area ha

/-- One inductive stage of the atlas argument. No coverage is assumed implicitly. -/
theorem stage {g : Fin (n+1) → ℝ} (hp : 0 ≤ g (Fin.last n))
    (prev : ∀ P : Packing T n, P.area ≤ ∑ i : Fin n, g i.castSucc ^ 2)
    (cert : Cover T g (fun P => P.RigidOptimal ∧ ∀ i, g (Fin.last n) < (P.disc i).r)) :
    ∀ P : Packing T (n+1), P.area ≤ ∑ i, g i ^ 2 := by
  intro P
  rw [Fin.sum_univ_castSucc]
  refine reduce_rigid prev hp (fun Q hQ big => ?_) P
  rw [← Fin.sum_univ_castSucc (fun i => g i ^ 2)]
  exact cert.sound Q ⟨hQ,big⟩ big

end MelissenBridge
