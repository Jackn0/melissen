import Bridge.Gap
import Modules.Basic.Greedy
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
A marginal-value threshold certificate for three decreasing chains. Every run of
head selection (including ties) optimises the chain-only problem for every budget.
This file has no dependency on the upstream four-disc optimality theorem.
-/
namespace MelissenBridge
open Malfatti

abbrev Counts := Fin 3 → ℕ

noncomputable def value (T : Triangle) (i : Fin 3) (j : ℕ) : ℝ :=
  (T.t i ^ 4) ^ (j+1)

noncomputable def score (T : Triangle) (i : Fin 3) (k : ℕ) : ℝ :=
  ∑ j : Fin k, value T i j.val

lemma stepScore (T : Triangle) (i : Fin 3) (k : ℕ) :
    score T i (k+1) = score T i k + value T i k := by
  simp [score, Fin.sum_univ_castSucc]

lemma value_anti (T : Triangle) (i : Fin 3) : Antitone (value T i) := by
  intro j k h
  exact pow_le_pow_of_le_one (pow_nonneg (T.pos i).le 4)
    (pow_le_one₀ (T.pos i).le (T.lt_one i).le) (Nat.succ_le_succ h)

def Cut (T : Triangle) (m : Counts) (s : ℝ) : Prop :=
  (∀ i j, j < m i → s ≤ value T i j) ∧ (∀ i, value T i (m i) ≤ s)

def Top (T : Triangle) (m : Counts) (i : Fin 3) : Prop :=
  ∀ j, value T j (m j) ≤ value T i (m i)

def inc (m : Counts) (i : Fin 3) : Counts :=
  fun j => m j + if j = i then 1 else 0

lemma inc_sum (m : Counts) (i : Fin 3) : ∑ j, inc m i j = ∑ j, m j + 1 := by
  simp [inc, Finset.sum_add_distrib]

lemma inc_area (T : Triangle) (m : Counts) (i : Fin 3) :
    chainArea T (inc m i) = chainArea T m + value T i (m i) := by
  have h (j : Fin 3) : score T j (inc m i j) =
      score T j (m j) + if j = i then value T i (m i) else 0 := by
    by_cases hj : j = i
    · subst j
      simp [inc, stepScore]
    · simp [inc,hj]
  change 1 + ∑ j, score T j (inc m i j) = 1 + ∑ j, score T j (m j) + _
  simp_rw [h]
  simp [Finset.sum_add_distrib, add_assoc]

lemma cut_inc {T : Triangle} {m : Counts} {s : ℝ} {i : Fin 3}
    (cut : Cut T m s) (top : Top T m i) : Cut T (inc m i) (value T i (m i)) := by
  constructor
  · intro j k hk
    by_cases h : k < m j
    · exact (cut.2 i).trans (cut.1 j k h)
    by_cases hj : j = i
    · subst j
      exact value_anti T i (by simp [inc] at hk; omega)
    · simp [inc,hj] at hk
      exact False.elim (h hk)
  · intro j
    exact (value_anti T j (Nat.le_add_right _ _)).trans (top j)

inductive Run (T : Triangle) : ℕ → Counts → Prop
  | start : Run T 0 (fun _ => 0)
  | pick {k m} (prev : Run T k m) (i : Fin 3) (top : Top T m i) : Run T (k+1) (inc m i)

theorem run_exists (T : Triangle) (k : ℕ) : ∃ m, Run T k m := by
  induction k with
  | zero => exact ⟨_, .start⟩
  | succ k ih =>
    obtain ⟨m,hm⟩ := ih
    obtain ⟨i,_,hi⟩ := Finset.exists_max_image Finset.univ
      (fun j => value T j (m j)) Finset.univ_nonempty
    exact ⟨_, .pick hm i (fun j => hi j (Finset.mem_univ _))⟩

theorem Run.inv {T : Triangle} {k : ℕ} {m : Counts} (run : Run T k m) :
    (∑ i, m i) = k ∧ ∃ s, Cut T m s := by
  induction run with
  | start =>
    refine ⟨by simp, 1, ?_, ?_⟩
    · simp
    · intro i
      simp only [value, zero_add, pow_one]
      exact pow_le_one₀ (T.pos i).le (T.lt_one i).le
  | pick prev i top ih =>
    obtain ⟨hs,s,hc⟩ := ih
    exact ⟨by rw [inc_sum,hs], _, cut_inc hc top⟩

private lemma score_diff (T : Triangle) (i : Fin 3) (m : Counts) (s : ℝ)
    (cut : Cut T m s) (k : ℕ) :
    score T i k - k*s ≤ score T i (m i) - (m i : ℝ)*s := by
  have up : ∀ a b : ℕ, a ≤ b → b ≤ m i →
      score T i a - a*s ≤ score T i b - b*s := by
    intro a b h
    induction h with
    | refl => exact fun _ => le_rfl
    | @step j h ih =>
      intro hj
      have p := ih (by omega)
      rw [stepScore, Nat.cast_succ]
      linarith [cut.1 i j hj]
  rcases le_total k (m i) with h|h
  · exact up _ _ h le_rfl
  · induction h with
    | refl => exact le_rfl
    | @step j h ih =>
      have p := (value_anti T i h).trans (cut.2 i)
      rw [stepScore, Nat.cast_succ]
      linarith

theorem cut_dominates {T : Triangle} {m : Counts} {s : ℝ} (cut : Cut T m s)
    (p : Counts) (same : ∑ i, p i = ∑ i, m i) : chainArea T p ≤ chainArea T m := by
  have h := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => score_diff T i m s cut (p i))
  simp only [Finset.sum_sub_distrib, ← Finset.sum_mul, ← Nat.cast_sum, same] at h
  change 1 + ∑ j, score T j (p j) ≤ 1 + ∑ j, score T j (m j)
  linarith

theorem cut_eq {T : Triangle} {k : ℕ} {m : Counts} {s : ℝ}
    (size : ∑ i, m i = k) (cut : Cut T m s) :
    chainArea T m = greedyArea T (k+1) := by
  have hm (i : Fin 3) : m i < k+1 := by
    have h : m i ≤ ∑ j, m j := Finset.single_le_sum (f := m)
      (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
    omega
  let alloc : Allocation k := ⟨fun i => ⟨m i, hm i⟩, size⟩
  refine le_antisymm (chainArea_le_greedyArea T alloc) ?_
  rw [greedyArea_succ]
  exact cut_dominates cut _ (by rw [size]; exact (bestAllocation T k).2)

theorem Run.exact_area {T : Triangle} {k : ℕ} {m : Counts} (run : Run T k m) :
    chainArea T m = greedyArea T (k+1) := by
  obtain ⟨hs,_,hc⟩ := run.inv
  exact cut_eq hs hc

end MelissenBridge
