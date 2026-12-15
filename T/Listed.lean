import T.Sharp
import T.Accounts

namespace MelissenBridge.Further
open Malfatti Triangle Six Model Ties

variable {T : Triangle} {l : List Mark} {D : Disc} {s : List Disc}

lemma first_missing (l : List Mark) (i : Fin 3) :
    ∃ k, Mark.stem i k ∉ l ∧ ∀ j < k, Mark.stem i j ∈ l := by
  have ex : ∃ k, Mark.stem i k ∉ l := by
    by_contra! bad
    have sub : stems i (l.length+1) ⊆ l := by
      intro x hx
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hx
      exact bad j
    have v := (stems_unique _ _).length_le_of_subset sub
    simp [stems] at v
  refine ⟨Nat.find ex,Nat.find_spec ex,?_⟩
  intro j hj
  exact by_contradiction fun bad => (Nat.find_min' ex bad).not_gt hj

lemma fit_indices (h : Free T (l.map (place T)) D) (root : .root ∈ l)
    {i : Fin 3} {k : ℕ} (before : ∀ j < k, .stem i j ∈ l) :
    ∀ j ≤ k, D.NoOverlap (T.chainDisc i j) := by
  intro j hj
  apply h.2.2
  cases j with
  | zero =>
    rw [chainDisc,mul_zero,pow_zero,cornerDisc_one]
    exact List.mem_map.mpr ⟨.root,root,rfl⟩
  | succ j => exact List.mem_map.mpr ⟨_,before j (by omega),stem_place _ _ _⟩

lemma missing_exact {i : Fin 3} {k : ℕ} {b : Bool}
    (good : l.all basic = true) (best : Largest T (l.map (place T)) D)
    (missing : Mark.stem i k ∉ l)
    (le : cut T i b D ≤ cut T i (!b) D)
    (sep : ∀ j ≤ k, D.NoOverlap (T.chainDisc i j))
    (lo : foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D) :
    D = place T (.stem i k) := by
  have ge := best.2 _ (unused_free T rfl good missing)
  rw [stem_place,chainDisc_r,Nat.mul_succ,pow_add] at ge
  obtain ⟨hr,hc,hd⟩ := head_case (pow_pos (T.pos i) (2*k)) (T.pos i) (T.lt_one i)
    (sub_nonneg.mpr lo) (radius_depth best.1.2.1) (depth_le le _)
    (sep_chain_wall b (sep k le_rfl)) ge
  rw [stem_place,chainDisc,Nat.mul_succ,pow_add]
  apply coordinates (T:=T) (i:=i) (b:=b) hr
  · rw [foot_eq,advance (T.pos i) (T.lt_one i)]
    linarith only [hc]
  · rw [hd,depth,side_touch]; ring

lemma gap_or_head (good : l.all basic = true) (root : .root ∈ l)
    (best : Largest T (l.map (place T)) D) (big : gapR T ≤ D.r) :
    ∃ x : Mark, basic x = true ∧ D = place T x := by
  obtain ⟨i,b,non,le⟩ := choose_side T D
  obtain ⟨k,missing,before⟩ := first_missing l i
  have sep := fit_indices best.1 root before
  rcases exact_cover le non best.1.2.1 sep ((gap_upper T i).trans big) with u|u
  · exact ⟨.aux i 0 b,rfl,u⟩
  · exact ⟨_,rfl,missing_exact good best missing le sep u⟩

def Listed (T : Triangle) (s : List Disc) :=
  ∃ l : List Mark, l.all basic = true ∧ .root ∈ l ∧ s = l.map (place T)

lemma large_six (w : Walk T s) (best : Largest T s D)
    (lo : 1 ≤ s.length) (hi : s.length < 6) : gapR T ≤ D.r := by
  have a := exact_value (w.step best) (by simp) (by simp; omega)
  rw [List.length_cons,area_cons,exact_value w lo hi.le] at a
  have b := pay T s.length lo hi
  exact (sq_le_sq₀ ((wpos (T.pos 0)).le.trans (gap_upper T 0)) best.1.1).mp
    (by linarith only [a,b])

theorem listed_six (w : Walk T s) (lo : 1 ≤ s.length) (hi : s.length ≤ 6) : Listed T s := by
  induction w with
  | start => simp at lo
  | @step s D w best ih =>
    by_cases e : s = []
    · subst s
      rw [first_forced best]
      exact ⟨[.root],rfl,by simp,rfl⟩
    have p := List.length_pos_iff.mpr e
    have h : s.length < 6 := by simp at hi;omega
    have big := large_six w best p h
    obtain ⟨l,g,r,rfl⟩ := ih p h.le
    obtain ⟨x,hx,rfl⟩ := gap_or_head g r best big
    exact ⟨x::l,by simp only [List.all_cons,hx,g,Bool.and_self],List.mem_cons_of_mem _ r,rfl⟩

end MelissenBridge.Further
