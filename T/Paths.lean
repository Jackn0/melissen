import T.Channel
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further

variable {T : Triangle} {l : List Ticket} {i : Fin 3} {b : Bool} {D : Disc} {s : List Disc}

lemma large_of_short (len : l.length < 13)
    (best : Largest T (l.map (disk T)) D) : Strong T D.r := by
  obtain ⟨L,size,nd,rich⟩ := thirteen_available T
  have e : ∃ x ∈ L, x ∉ l := by
    by_contra! bad
    have h := nd.length_le_of_subset (show L ⊆ l from fun {x} => bad x)
    omega
  obtain ⟨x,hx,fresh⟩ := e
  have m := best.2 _ (available T fresh)
  intro i
  have r := rich x hx i
  exact ⟨r.1.trans_le m,r.2.1.trans_le (by linarith only [m]),
    r.2.2.trans_le (by linarith only [m])⟩

lemma first_missing (l : List Ticket) (i : Fin 3) :
    ∃ k, Ticket.stem i k ∉ l ∧ ∀ j < k, Ticket.stem i j ∈ l := by
  have ex : ∃ k, Ticket.stem i k ∉ l := by
    by_contra! bad
    have sub : (List.range (l.length+1)).map (Ticket.stem i) ⊆ l := by
      intro x hx
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hx
      exact bad j
    have nd : ((List.range (l.length+1)).map (Ticket.stem i)).Nodup :=
      List.nodup_range.map (by intro a b e;exact (Ticket.stem.inj e).2)
    have v := nd.length_le_of_subset sub
    simp at v
  refine ⟨Nat.find ex,Nat.find_spec ex,?_⟩
  intro j hj
  exact by_contradiction fun bad => (Nat.find_min' ex bad).not_gt hj

lemma fit_indices (h : Free T (l.map (disk T)) D) (root : .root ∈ l)
    {i : Fin 3} {k : ℕ} (before : ∀ j < k, .stem i j ∈ l) :
    ∀ j ≤ k, D.NoOverlap (T.chainDisc i j) := by
  intro j hj
  apply h.2.2
  cases j with
  | zero =>
    rw [chainDisc,mul_zero,pow_zero,cornerDisc_one]
    exact List.mem_map.mpr ⟨.root,root,rfl⟩
  | succ j => exact List.mem_map.mpr ⟨_,before j (by omega),rfl⟩

lemma missing_exact {i : Fin 3} {k : ℕ} {b : Bool}
    (best : Largest T (l.map (disk T)) D)
    (missing : Ticket.stem i k ∉ l)
    (le : cut T i b D ≤ cut T i (!b) D)
    (sep : ∀ j ≤ k, D.NoOverlap (T.chainDisc i j))
    (lo : foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D) :
    D = disk T (.stem i k) := by
  have ge := best.2 _ (available T missing)
  rw [disk,chainDisc_r,Nat.mul_succ,pow_add] at ge
  obtain ⟨hr,hc,hd⟩ := head_case (pow_pos (T.pos i) (2*k)) (T.pos i) (T.lt_one i)
    (sub_nonneg.mpr lo) (radius_depth best.1.2.1) (depth_le le _)
    (sep_chain_wall b (sep k le_rfl)) ge
  rw [disk,chainDisc,Nat.mul_succ,pow_add]
  apply coordinates (T:=T) (i:=i) (b:=b) hr
  · rw [foot_eq,Six.advance (T.pos i) (T.lt_one i)]
    linarith only [hc]
  · rw [hd,depth,side_touch]; ring


lemma between (best : Largest T (l.map (disk T)) D) (big : Strong T D.r)
    (le : cut T i b D ≤ cut T i (!b) D) (k : ℕ)
    (left : foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D)
    (right : cut T i b D ≤ foot (T.t i) (T.t i^(2*k)*T.t i^2))
    (A : D.NoOverlap (T.chainDisc i k))
    (B : D.NoOverlap (T.cornerDisc i (T.t i^(2*k)*T.t i^2))) :
    ∃ x, D = disk T x := by
  have p := pow_pos (T.pos i) (2*k)
  have q := channel p le best.1.2.1 left right A B
  have hi := pow_le_one₀ (T.pos i).le (T.lt_one i).le (n:=2*k)
  have mono : D.r ≤ D.r/(T.t i^(2*k)) :=
    (le_div_iff₀ p).mpr (mul_le_of_le_one_right best.1.1 hi)
  by_cases used : .wing i k b false ∈ l
  · have f := best.1.2.2 _ (List.mem_map.mpr ⟨_,used,rfl⟩)
    have gg : 4*w (T.t i) < 9*(D.r/(T.t i^(2*k))) :=
      (big i).2.1.trans_le (by linarith only [mono])
    have q' := q.reduce gg (avoid (i:=i) (b:=b) (s:=gap (T.t i)) p f)
    by_cases taken : .wing i k b true ∈ l
    · have h := best.1.2.2 _ (List.mem_map.mpr ⟨_,taken,rfl⟩)
      have gt : 1 < 16*(D.r/(T.t i^(2*k))) :=
        (big i).2.2.trans_le (by linarith only [mono])
      exact (q.third gt (avoid (i:=i) (b:=b) (s:=gap (gap (T.t i))) p h) q').elim
    · have h := best.2 _ (available T taken)
      rw [disk,rad,mul_comm] at h
      have ⟨r,z,y⟩ := q'.primary ((le_div_iff₀ p).mpr h)
      exact ⟨.wing i k b true,identify (i:=i) (b:=b) (s:=gap (gap (T.t i))) p r z y⟩
  · have h := best.2 _ (available T used)
    rw [disk,rad,mul_comm] at h
    have ⟨r,z,y⟩ := q.primary ((le_div_iff₀ p).mpr h)
    exact ⟨.wing i k b false,identify (i:=i) (b:=b) (s:=gap (T.t i)) p r z y⟩

lemma traverse {k : ℕ} (le : cut T i b D ≤ cut T i (!b) D)
    (non : 0 ≤ cut T i b D) (best : Largest T (l.map (disk T)) D)
    (sep : ∀ j ≤ k, D.NoOverlap (T.chainDisc i j)) (big : Strong T D.r) :
    (∃ x, D = disk T x) ∨ foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D := by
  induction k with
  | zero => right;simpa [foot]
  | succ k ih =>
    rcases ih (fun j hj => sep j (by omega)) with e | prev
    · exact .inl e
    rw [Nat.mul_succ,pow_add]
    by_cases r : cut T i b D ≤ foot (T.t i) (T.t i ^ (2*k) * T.t i^2)
    · have next := sep (k+1) le_rfl
      rw [chainDisc,Nat.mul_succ,pow_add] at next
      exact .inl (between best big le k prev r (sep k (by omega)) next)
    · exact .inr (le_of_not_ge r)

end MelissenBridge.Series
