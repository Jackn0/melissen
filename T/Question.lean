import Independent.Statement

/-! Statements depend only on the independently defined chronological rule,
using actual Euclidean circles, their true areas and all tie choices. -/
namespace IndexedPacking

def Through (k : ℕ) : Prop :=
  ∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
    ∀ n : ℕ, 1 ≤ n → n ≤ k → Claim A B C n

def AlwaysContinue : Prop :=
  ∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
    ∀ n : ℕ, ∀ c : Fin n → Point, ∀ r : Fin n → ℝ, Rule A B C c r →
      ∃ d : Fin (n+1) → Point, ∃ s : Fin (n+1) → ℝ, Rule A B C d s ∧
        (∀ i, 0 < s i) ∧ (∀ i : Fin n, d i.castSucc = c i ∧ s i.castSucc = r i)

def AlwaysReachable : Prop :=
  ∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
    ∀ n : ℕ, ∃ c : Fin n → Point, ∃ r : Fin n → ℝ,
      Rule A B C c r ∧ (∀ i, 0 < r i)

end IndexedPacking
