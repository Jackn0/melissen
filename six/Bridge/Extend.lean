import Bridge.Chain
import Definitions.Melissen

namespace MelissenBridge
open Malfatti

/-- An arbitrary extra geometric disc can be added to this very chain prefix. -/
def Fits (T : Triangle) (m : Counts) (D : Disc) : Prop :=
  0 ≤ D.r ∧ D.Inside T ∧ ∀ x, D.NoOverlap (chainDiscs T m x)

lemma head_fits (T : Triangle) (m : Counts) (i : Fin 3) :
    Fits T m (T.chainDisc i (m i+1)) := by
  let a : ChainIndex (inc m i) := some ⟨i, ⟨m i, by simp [inc]⟩⟩
  refine ⟨chainDiscs_radius_nonneg T (inc m i) a, chainDiscs_inside T (inc m i) a, ?_⟩
  rintro (_|⟨j,k⟩)
  · exact chainDiscs_noOverlap T (inc m i) (i := a) (j := none) (by simp [a])
  · let b : ChainIndex (inc m i) :=
      some ⟨j, ⟨k.val, lt_of_lt_of_le k.isLt (Nat.le_add_right _ _)⟩⟩
    have hne : a ≠ b := by
      intro he
      have eq := Option.some.inj he
      have : i = j := congrArg Sigma.fst eq
      subst j

      have hv' := congrArg (fun d : Σ u, Fin (inc m i u) => d.2.val) eq
      exact k.isLt.ne (Eq.symm hv')
    exact chainDiscs_noOverlap T (inc m i) (i := a) (j := b) hne

theorem add_fits {T : Triangle} {m : Counts} {D : Disc} {k : ℕ}
    (hs : ∑ j, m j = k) (fit : Fits T m D) :
    ∃ P : Packing T (k+2), P.area = chainArea T m + D.r^2 := by
  let f : Option (ChainIndex m) → Disc := fun x => x.elim D (chainDiscs T m)
  have hr : ∀ x, 0 ≤ (f x).r := by
    rintro (_|x)
    · exact fit.1
    · exact chainDiscs_radius_nonneg T m x
  have hi : ∀ x, (f x).Inside T := by
    rintro (_|x)
    · exact fit.2.1
    · exact chainDiscs_inside T m x
  have hn : Pairwise fun x y => (f x).NoOverlap (f y) := by
    rintro (_|x) (_|y) h
    · exact absurd rfl h
    · exact fit.2.2 y
    · exact (fit.2.2 x).symm
    · exact chainDiscs_noOverlap T m (fun e => h (congrArg some e))
  let e : Option (ChainIndex m) ≃ Fin (k+2) :=
    Fintype.equivFinOfCardEq (by rw [Fintype.card_option, card_chainIndex, hs])
  refine ⟨Packing.ofEquiv e f hr hi hn, ?_⟩
  have q := chainPacking_area T m (n := k+1) (by rw [hs])
  rw [chainPacking, Packing.area_ofEquiv] at q
  rw [Packing.area_ofEquiv, Fintype.sum_option, add_comm, ← q]
  rfl

theorem head_is_largest {T : Triangle} {m : Counts} {k : ℕ} {i : Fin 3}
    (run : Run T k m) (top : Top T m i) (bound : ∀ P : Packing T (k+2), P.area ≤ greedyArea T (k+2)) :
    IsGreatest {r : ℝ | ∃ D, Fits T m D ∧ D.r = r} (T.chainDisc i (m i+1)).r := by
  refine ⟨⟨_, head_fits T m i, rfl⟩, ?_⟩
  rintro r ⟨D,fit,rfl⟩
  obtain ⟨P,hP⟩ := add_fits run.inv.1 fit
  have h := bound P
  rw [hP, ← (Run.pick run i top).exact_area, inc_area] at h
  have e : value T i (m i) = (T.chainDisc i (m i+1)).r^2 := by
    rw [value, Triangle.chainDisc_r]
    ring
  rw [e] at h
  nlinarith [(head_fits T m i).1]

end MelissenBridge
