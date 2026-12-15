import Six.Five
import Six.Tab6.Sorted

namespace MelissenBridge.Global
open Malfatti Six Model

theorem six_upper (T : Triangle) (P : Packing T 6) : P.area ≤ six T :=
  reduce (n:=5) (.inr rfl) (fun U Q => five_upper U Q) Graphs.C6.sorted_upper T P

theorem six_maximum (T : Triangle) :
    ∃ P : Packing T 6, P.Optimal ∧ P.area = six T := by
  obtain ⟨P,h⟩ := six_attained T
  exact ⟨P,fun Q => (six_upper T Q).trans_eq h.symm,h⟩

theorem upper (T : Triangle) {n : ℕ} (a : 1 ≤ n) (b : n ≤ 6) (P : Packing T n) :
    P.area ≤ goal T n := by
  have h : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact melissen_one T P
  · exact melissen_two T P
  · exact melissen_three T P
  · exact melissen_four T P
  · exact five_upper T P
  · exact six_upper T P

/-- The same genuine greedy sequence attains all three global maxima. -/
theorem optimal_last_three (T : Triangle) :
    ∃ (s : List Disc) (A B : Disc),
      s.length = 4 ∧ Walk T (B::A::s) ∧
      (∀ P : Packing T 4, P.area ≤ area s) ∧
      (∀ P : Packing T 5, P.area ≤ area (A::s)) ∧
      (∀ P : Packing T 6, P.area ≤ area (B::A::s)) := by
  obtain ⟨s,A,B,len,walk,a,b,c⟩ := greedy_run T
  exact ⟨s,A,B,len,walk,fun P => (melissen_four T P).trans_eq a.symm,
    fun P => (five_upper T P).trans_eq b.symm,fun P => (six_upper T P).trans_eq c.symm⟩

end MelissenBridge.Global
