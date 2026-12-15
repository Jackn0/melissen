import Six.Reorder
import Six.Tab5.Sorted
import Results.Four
namespace MelissenBridge.Global
open Malfatti Six Model

/-- Allow zero radii and arbitrary vertex order. -/
theorem reduce {n : ℕ} (size : n+1 = 5 ∨ n+1 = 6)
    (prev : ∀ T : Triangle, ∀ P : Packing T n, P.area ≤ goal T n)
    (rigid : ∀ {T : Triangle}, Cells.Sorted T → ∀ P : Packing T (n+1),
      P.RigidOptimal → P.area ≤ goal T (n+1)) :
    ∀ T : Triangle, ∀ P : Packing T (n+1), P.area ≤ goal T (n+1) := by
  intro T
  apply Reorder.any_order T size
  intro U sorted P
  obtain ⟨Q,ho⟩ := Packing.exists_optimal U (n+1)
  refine (ho P).trans ?_
  by_cases pos : ∀ i, 0 < (Q.disc i).r
  · exact rigid sorted Q (ho.rigidOptimal pos)
  push Not at pos
  obtain ⟨i,hi⟩ := pos
  have zero := hi.antisymm (Q.radius_nonneg i)
  rw [Q.area_erase i,zero,zero_pow (by decide),zero_add]
  exact (prev U _).trans ((le_add_of_nonneg_right (sq_nonneg _)).trans
    (pay U n (by omega) (by omega)))

theorem five_upper (T : Triangle) (P : Packing T 5) : P.area ≤ five T :=
  reduce (n:=4) (.inl rfl) (fun U Q => melissen_four U Q) Graphs.C5.sorted_upper T P

theorem five_maximum (T : Triangle) :
    ∃ P : Packing T 5, P.Optimal ∧ P.area = five T := by
  obtain ⟨P,h⟩ := five_attained T
  exact ⟨P,fun Q => (five_upper T Q).trans_eq h.symm,h⟩

end MelissenBridge.Global
