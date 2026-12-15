import T.Nine
import T.Endpoint

namespace MelissenBridge.Further
open Malfatti Triangle Six Model Ties Threshold

variable {T : Triangle} {l : List Mark} {i : Fin 3} {b : Bool} {D : Disc} {s : List Disc}

lemma large_of_short (v : l.all basic = true) (len : l.length < 9)
    (best : Largest T (l.map (place T)) D) : Strong T D.r := by
  obtain ⟨L,size,nd,good,rich⟩ := nine T
  have e : ∃ x ∈ L, x ∉ l := by
    by_contra! bad
    have h := nd.length_le_of_subset (show L ⊆ l from fun {x} => bad x)
    omega
  obtain ⟨x,hx,fresh⟩ := e
  have m := best.2 _ (unused_free T (List.all_eq_true.mp good _ hx) v fresh)
  intro i
  have r := rich x hx i
  exact ⟨r.1.trans_le m,r.2.trans_le m⟩

lemma strong_cover {k : ℕ} (le : cut T i b D ≤ cut T i (!b) D)
    (non : 0 ≤ cut T i b D)
    (best : Largest T (l.map (place T)) D)
    (sep : ∀ j ≤ k, D.NoOverlap (T.chainDisc i j))
    (good : l.all basic = true) (big : Strong T D.r) :
    D = extra T i b ∨ foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D := by
  have p := T.pos i
  have h := T.lt_one i
  have hin := best.1.2.1
  induction k with
  | zero => right;simpa [foot]
  | succ k ih =>
    rcases ih (fun j hj => sep j (by omega)) with e | prev
    · exact .inl e
    rw [Nat.mul_succ,pow_add]
    by_cases r : cut T i b D ≤ foot (T.t i) (T.t i ^ (2*k) * T.t i^2)
    · have next := sep (k+1) le_rfl
      rw [chainDisc,Nat.mul_succ,pow_add] at next
      by_cases z : k = 0
      · subst k
        rw [mul_zero,pow_zero] at next r
        have e := sep 0 (by omega)
        rw [chainDisc,mul_zero,pow_zero] at e
        by_cases used : .aux i 0 b ∈ l
        · have ap := best.1.2.2 (extra T i b) (List.mem_map.mpr ⟨_,used,rfl⟩)
          have eq := (occupied le hin non r e next ap (big i).2.le).1
          exact ((big i).2.ne eq.symm).elim
        · exact .inl (at_gap le hin non r e next (best.2 _ (unused_free T rfl good used)))
      have f := gap_step (pow_pos p _) le hin prev r (sep k (by omega)) next
      have lt : T.t i^(2*k) ≤ T.t i^2 := pow_le_pow_of_le_one p.le h.le (by omega)
      exact ((big i).1.not_ge (f.trans (mul_le_mul_of_nonneg_right lt (wpos p).le))).elim
    · exact .inr (le_of_not_ge r)

theorem listed_nine (w : Walk T s) (lo : 1 ≤ s.length) (hi : s.length ≤ 9) : Listed T s := by
  induction w with
  | start => simp at lo
  | @step s D w best ih =>
    by_cases e : s = []
    · subst s
      rw [first_forced best]
      exact ⟨[.root],rfl,by simp,rfl⟩
    have p := List.length_pos_iff.mpr e
    have h : s.length < 9 := by simpa using hi
    obtain ⟨l,g,r,rfl⟩ := ih p h.le
    have big := large_of_short g (by simpa using h) best
    obtain ⟨i,b,non,le⟩ := choose_side T D
    obtain ⟨k,missing,before⟩ := first_missing l i
    have sep := fit_indices best.1 r before
    have step : ∃ x : Mark, basic x = true ∧ D = place T x := by
      rcases strong_cover le non best sep g big with u|u
      · exact ⟨.aux i 0 b,rfl,u⟩
      · exact ⟨_,rfl,missing_exact g best missing le sep u⟩
    obtain ⟨x,hx,rfl⟩ := step
    exact ⟨x::l,by simp only [List.all_cons,hx,g,Bool.and_self],List.mem_cons_of_mem _ r,rfl⟩

theorem progress {n : ℕ} (lo : 1 ≤ n) (hi : n ≤ 9)
    (prev : Stage n) (b : Bound (n+1)) : Stage (n+1) := by
  intro T s w len
  cases w with
  | start => contradiction
  | @step s D w best =>
    have e : s.length = n := by simpa using len
    intro k lk
    exact advance e (prev w e) (listed_nine w (by omega) (by omega)) best b lk

end MelissenBridge.Further
