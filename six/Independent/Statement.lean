import Mathlib.Geometry.Euclidean.Incenter
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! Standalone problem statement. Positions are indexed in chronological
order. This file has no imports from the research project or malfatti. -/
namespace IndexedPacking
abbrev Point := EuclideanSpace ℝ (Fin 2)
variable (A B C : Point) {n : ℕ}

def Feasible (c : Fin n → Point) (r : Fin n → ℝ) : Prop :=
  (∀ i, 0 ≤ r i) ∧
  (∀ i, Metric.closedBall (c i) (r i) ⊆ convexHull ℝ {A,B,C}) ∧
  (∀ i j, i ≠ j → Disjoint (Metric.ball (c i) (r i)) (Metric.ball (c j) (r j)))

def Rule (c : Fin n → Point) (r : Fin n → ℝ) : Prop :=
  Feasible A B C c r ∧
  ∀ i : Fin n, ∀ x : Point, ∀ s : ℝ, 0 ≤ s →
    Metric.closedBall x s ⊆ convexHull ℝ {A,B,C} →
    (∀ j : Fin n, j < i → Disjoint (Metric.ball x s) (Metric.ball (c j) (r j))) →
    s ≤ r i

def Claim (n : ℕ) : Prop :=
  (∃ (c : Fin n → Point) (r : Fin n → ℝ), Rule A B C c r) ∧
  ∀ (c : Fin n → Point) (r : Fin n → ℝ), Rule A B C c r →
    ∀ (d : Fin n → Point) (s : Fin n → ℝ), Feasible A B C d s →
      ∑ i, Real.pi * s i ^ 2 ≤ ∑ i, Real.pi * r i ^ 2

def TheoremThroughSix : Prop :=
  ∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
    ∀ n : ℕ, 1 ≤ n → n ≤ 6 → Claim A B C n

end IndexedPacking
