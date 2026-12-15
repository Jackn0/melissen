import Six.ProofTree
import Modules.Comparison.Basic

namespace MelissenBridge.Reorder
open Malfatti Triangle Six Model
noncomputable section
variable (T : Triangle) (σ : Equiv.Perm (Fin 3))

def shape : Triangle where
  t i := T.t (σ i)
  pos _ := T.pos _
  lt_one _ := T.lt_one _
  angle_sum := by linarith only [T.angle_sum_perm σ]

lemma sorted : Cells.Sorted (shape T T.sortPerm) := T.sortPerm_le

lemma orient :
    (σ 1 = σ 0+1 ∧ σ 2 = σ 0+2) ∨ (σ 1 = σ 0+2 ∧ σ 2 = σ 0+1) := by
  have aux : ∀ i j k : Fin 3, i ≠ j → j ≠ k → k ≠ i →
      (j=i+1 ∧ k=i+2) ∨ (j=i+2 ∧ k=i+1) := by decide
  exact aux _ _ _ (σ.injective.ne (by decide)) (σ.injective.ne (by decide))
    (σ.injective.ne (by decide))

def spin (D : Disc) : Disc :=
  let u := T.normal (σ 0)
  ⟨dot u D.centre, if σ 1 = σ 0+1 then cross u D.centre else -cross u D.centre,D.r⟩

lemma decompose {u : ℝ × ℝ} (hu : dot u u = 1) (v z : ℝ × ℝ) :
    dot v z = dot u v * dot u z + cross u v * cross u z := by
  unfold dot at *
  unfold cross
  linear_combination -(v.1*z.1+v.2*z.2)*hu

lemma previous (k : Fin 3) :
    cross (T.normal k) (T.normal (k+2)) = -sin4 (T.t (k+1)) := by
  rw [← cross_normal_next_corner]
  unfold cross; ring

lemma inside_proj (D : Disc) (k : Fin 3) :
    dot ((shape T σ).normal k) (spin T σ D).centre =
    dot (T.normal (σ k)) D.centre := by
  have g := decompose (T.dot_normal_self (σ 0))
  have ne : σ 0 + 2 ≠ σ 0 + 1 := by
    exact add_left_cancel.mt (by decide : (2 : Fin 3) ≠ 1)
  fin_cases k
  · simp [spin,Disc.centre,dot]
  · change dot ((shape T σ).normal 1) _ = dot (T.normal (σ 1)) _
    rw [normal_one,g (T.normal (σ 1))]
    rcases orient σ with ⟨a,b⟩|⟨a,b⟩
    · rw [a,T.dot_normal_succ,T.cross_normal_succ]
      simp [shape,b,dot,spin,Disc.centre,a]
    · rw [a,T.dot_normal_opp_prev,previous]
      simp [shape,b,dot,spin,Disc.centre,a,ne]
  · change dot ((shape T σ).normal 2) _ = dot (T.normal (σ 2)) _
    rw [normal_two,g (T.normal (σ 2))]
    rcases orient σ with ⟨a,b⟩|⟨a,b⟩
    · rw [b,T.dot_normal_opp_prev,previous]
      simp [shape,a,dot,spin,Disc.centre]
    · rw [b,T.dot_normal_succ,T.cross_normal_succ]
      simp [shape,a,dot,spin,Disc.centre,ne]

lemma disjoint {D E : Disc} (h : D.NoOverlap E) :
    (spin T σ D).NoOverlap (spin T σ E) := by
  have eq := frame _ (T.dot_normal_self (σ 0)) D E
  unfold Disc.NoOverlap at *
  rw [← eq] at h
  simp only [spin]
  split
  · exact h
  · convert h using 1
    ring

def packing {n : ℕ} (P : Packing T n) : Packing (shape T σ) n where
  disc i := spin T σ (P.disc i)
  radius_nonneg i := P.radius_nonneg i
  inside i k := by rw [inside_proj]; exact P.inside i _
  noOverlap _ _ ne := disjoint _ _ (P.noOverlap ne)

lemma chain (k : ℕ) : greedyArea (shape T σ) (k+1) ≤ greedyArea T (k+1) := by
  let m := bestAllocation (shape T σ) k
  have z := chainArea_le_greedyArea T (m.perm σ)
  rw [chainArea_perm] at z
  rw [greedyArea_succ,chainArea_eq_chainSum]
  exact z

lemma gap : gapR (shape T σ) = gapR T := by
  apply le_antisymm
  · exact (Finset.sup'_le_iff _ _).mpr (fun i _ => gap_upper T (σ i))
  · refine (Finset.sup'_le_iff _ _).mpr fun i _ => ?_
    have h := gap_upper (shape T σ) (σ.symm i)
    simpa [shape] using h

lemma goal5 : five (shape T σ) ≤ five T := by
  rw [five,five,gap]
  exact max_le_max (chain T σ 4) (add_le_add_left (chain T σ 3) _)

lemma goal6 : six (shape T σ) ≤ six T := by
  rw [six,six,gap]
  exact max_le_max (chain T σ 5) (add_le_add_left (goal5 T σ) _)

theorem any_order {n : ℕ} (size : n = 5 ∨ n = 6)
    (solve : ∀ U : Triangle, Cells.Sorted U → ∀ P : Packing U n, P.area ≤ goal U n)
    (P : Packing T n) : P.area ≤ goal T n := by
  have h := solve _ (sorted T) (packing T T.sortPerm P)
  change P.area ≤ goal (shape T T.sortPerm) n at h
  apply h.trans
  rcases size with rfl|rfl
  · exact goal5 T T.sortPerm
  · exact goal6 T T.sortPerm

end
end MelissenBridge.Reorder
