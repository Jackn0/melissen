import T.Paths
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further

variable {T : Triangle} {s : List Disc} {l : List Ticket} {D : Disc} {n : ℕ} {B : ℝ}

def Listed (T : Triangle) (s : List Disc) : Prop :=
  ∃ l : List Ticket, l.Nodup ∧ (s ≠ [] → .root ∈ l) ∧ s = l.map (disk T)

lemma classify (len : l.length < 13) (root : .root ∈ l)
    (best : Largest T (l.map (disk T)) D) : ∃ x, D = disk T x := by
  have big := large_of_short len best
  obtain ⟨i,b,non,le⟩ := choose_side T D
  obtain ⟨k,missing,prec⟩ := first_missing l i
  have sep := fit_indices best.1 root prec
  rcases traverse le non best sep big with e|lo
  · exact e
  · exact ⟨_,missing_exact best missing le sep lo⟩

lemma never_again (best : Largest T (l.map (disk T)) D) {x : Ticket} (e : D = disk T x) :
    x ∉ l := by
  intro mem
  subst D
  have h := best.1.2.2 _ (List.mem_map_of_mem mem)
  unfold Disc.NoOverlap at h
  have p := (disk_valid T x).1
  linarith only [h,sq_pos_of_pos p]

theorem listed (w : Walk T s) (hi : s.length ≤ 13) : Listed T s := by
  induction w with
  | start => exact ⟨[],by simp⟩
  | @step s D w best ih =>
    by_cases e : s = []
    · subst s
      rw [first_forced best]
      exact ⟨[.root],by simp,fun _ => by simp,rfl⟩
    have h : s.length < 13 := by simpa using hi
    obtain ⟨l,nd,r,rfl⟩ := ih h.le
    have root := r e
    obtain ⟨x,hx⟩ := classify (by simpa using h) root best
    exact ⟨x::l,List.nodup_cons.mpr ⟨never_again best hx,nd⟩,
      fun _ => List.mem_cons_of_mem _ root, by rw [hx,List.map_cons]⟩

noncomputable def value (T : Triangle) (l : List Ticket) := area (l.map (disk T))

def Pays (T : Triangle) (n : ℕ) (B : ℝ) : Prop :=
  ∀ l : List Ticket, l.length = n → l.Nodup → value T l ≤ B

lemma extend (rep : Listed T s) (won : Pays T s.length (area s))
    (best : Largest T s D) : Pays T (D::s).length (area (D::s)) := by
  obtain ⟨a,_,_,rfl⟩ := rep
  intro l len nd
  have left : ∃ x ∈ l, x ∉ a := by
    by_contra! no
    have le := nd.length_le_of_subset (show l ⊆ a from fun {x} => no x)
    simp only [List.length_cons,List.length_map] at len
    omega
  obtain ⟨x,mem,fresh⟩ := left
  have top := best.2 _ (available T fresh)
  have size : (l.erase x).length = (a.map (disk T)).length := by
    rw [List.length_erase_of_mem mem,len,List.length_cons];omega
  have rest := won _ size (nd.erase x)
  have e : value T l = value T (x::l.erase x) :=
    (((List.perm_cons_erase mem).map (disk T)).map fun d : Disc => d.r^2).sum_eq
  rw [e,value,List.map_cons,area_cons,area_cons]
  exact add_le_add rest (pow_le_pow_left₀ (disk_valid T x).1.le top 2)

/-- Even at step fourteen the preceding thirteen classified steps suffice
for the one-sided estimate. No assertion on the position at step fourteen. -/
theorem pays (w : Walk T s) (hi : s.length ≤ 14) : Pays T s.length (area s) := by
  induction w with
  | start =>
    intro l len _
    have : l = [] := List.length_eq_zero_iff.mp len
    subst l; exact le_rfl
  | @step s D w best ih =>
    rw [List.length_cons] at hi
    exact extend (listed w (by omega)) (ih (by omega)) best

theorem best_ticket_value (w : Walk T s) (hi : s.length ≤ 13) :
    IsGreatest {y : ℝ | ∃ l : List Ticket, l.length = s.length ∧ l.Nodup ∧ y = value T l}
      (area s) := by
  constructor
  · obtain ⟨l,nd,_,rfl⟩ := listed w hi
    exact ⟨l,by simp,nd,rfl⟩
  · rintro x ⟨l,len,nd,rfl⟩
    exact pays w (by omega) l len nd

theorem equal_area {a : List Disc} (w : Walk T s) (v : Walk T a)
    (e : s.length = a.length) (hi : s.length ≤ 13) : area s = area a := by
  have h := best_ticket_value w hi
  rw [e] at h
  exact h.unique (best_ticket_value v (by omega))

theorem Pays.reorder (h : Pays T n B) (σ : Equiv.Perm (Fin 3)) :
    Pays (Reorder.shape T σ) n B := by
  intro l len nd
  have a := h (l.map (rename σ)) (by simpa) (nd.map (rename_injective σ))
  have e : value (Reorder.shape T σ) l = value T (l.map (rename σ)) := by
    simp only [value,area,List.map_map]
    congr 2
    funext x
    simp only [Function.comp_apply,rename_eq]
  exact e.le.trans a

end MelissenBridge.Series
