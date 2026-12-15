import T.FiniteRule
import T.EqualRadii

namespace MelissenBridge.Series.FiniteRule
open Malfatti Triangle Six Model Ties Further
noncomputable section
def weight (t : Fin 3 → ℝ) : Ticket → ℝ
  | .root => 1
  | .stem i j => t i^(2*(j+1))
  | .wing i j _ c => t i^(2*j)*(if c then t i/(1+2*t i) else t i/(1+t i))^2

lemma explicit_weight (T : Triangle) (x : Ticket) : (disk T x).r = weight T.t x := by
  cases x with
  | root => rfl
  | stem i j => rw [weight,disk,chainDisc_r]
  | wing i j b c =>
    have p := T.pos i
    rw [disk,rad,weight]
    cases c
    · rfl
    simp only [size,gap,ite_true]
    field_simp
    ring

def slots (t : Fin 3 → ℝ) (l : List Ticket) := (l.map fun x => weight t x ^ 2).sum

lemma exact_sum (T : Triangle) (l : List Ticket) : value T l = slots T.t l := by
  simp only [value,slots,area,List.map_map]
  congr 2
  funext x
  simp only [Function.comp_apply,explicit_weight]

end
end MelissenBridge.Series.FiniteRule

namespace IndexedPacking
open MelissenBridge PlaneProblem Series Series.FiniteRule
variable {A B C : Point} {n : ℕ} {c : Fin n → Point} {r : Fin n → ℝ}

def menuTotals (h : AffineIndependent ℝ ![A,B,C]) (n : ℕ) : Set ℝ :=
  {v | ∃ l : List Ticket, l.length = n ∧ l.Nodup ∧ l ⊆ menu ∧
    v = Real.pi * (radius A B C h)^2 * slots (shape A B C) l}

theorem menu_value (h : AffineIndependent ℝ ![A,B,C]) (u : n ≤ 13)
    (run : Rule A B C c r) :
    IsGreatest (menuTotals h n) (∑ i, Real.pi * r i ^ 2) := by
  obtain ⟨F,e⟩ := has_frame h
  have d := F.walk ((indexed_equivalence _ _).mp run)
  have a := FiniteRule.maximum d (by simpa [chronological])
  rw [List.length_map,show (chronological c r).reverse.length = n by simp [chronological]] at a
  rw [← indexed_total c r,F.sum_scale]
  constructor
  · obtain ⟨l,w,t,q,j⟩ := a.1
    exact ⟨l,w,t,q,by rw [j,exact_sum,F.shape_eq,e]⟩
  rintro y ⟨l,w,t,q,rfl⟩
  rw [← F.shape_eq,e,← exact_sum]
  exact mul_le_mul_of_nonneg_left (a.2 ⟨l,w,t,q,rfl⟩) (by positivity)

theorem formula_suffices (h : AffineIndependent ℝ ![A,B,C]) (u : n ≤ 13) :
    Claim A B C n ↔ ∀ (d : Fin n → Point) (s : Fin n → ℝ), Feasible A B C d s →
      ∃ v ∈ menuTotals h n, (∑ i, Real.pi * s i^2) ≤ v := by
  obtain ⟨p,a,w,_⟩ := all_reachable A B C h n
  refine ⟨fun cl d s f => ⟨_,(menu_value h u w).1,cl.2 p a w d s f⟩,
      fun bound => ⟨⟨p,a,w⟩,?_⟩⟩
  intro q b v d s f
  obtain ⟨y,m,e⟩ := bound d s f
  exact e.trans ((menu_value h u v).2 m)

end IndexedPacking
