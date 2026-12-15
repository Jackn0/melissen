import Six.Forced
import Six.Maximum

namespace MelissenBridge.Ties
open Malfatti Triangle Six Model
variable {T : Triangle} {s : List Disc} {m : Counts} {A B : Disc}

lemma next_exists (rep : Represents T m s) : ∃ D, Largest T s D := by
  obtain ⟨i,top⟩ := next_top T m
  obtain ⟨a,pk⟩ := peak_exists T
  rcases le_total (head T m i).r (w (T.t a)) with h|h
  · exact ⟨_,gap_best rep pk top h false⟩
  · refine ⟨head T m i,(rep.free _).mpr (head_fits _ _ _),?_⟩
    intro E f
    simpa only [max_eq_left h] using free_bound rep top pk f

lemma gap_lower (rep : Represents T m s) (best : Largest T s A) : gapR T ≤ A.r := by
  obtain ⟨a,pk⟩ := peak_exists T
  rw [peak_val pk]
  exact best.2 _ ((rep.free _).mpr (extra_fits _ _ false _))

lemma fifth (w : Walk T s) (len : s.length = 4) (h : Largest T s A) :
    area (A::s) = five T := by
  obtain ⟨_,run,rep⟩ := early_walk (k:=3) w len le_rfl
  obtain ⟨A',_,best,_,value,_⟩ := last_two run rep
  have e := (h.2 A' best.1).antisymm (best.2 A h.1)
  rw [area_cons,e] at value
  rw [area_cons]
  exact value

lemma spare_move (rep : Represents T m s) (h : Largest T s A) (small : A.r ≤ gapR T) :
    ∃ B, Largest T (A::s) B ∧ B.r = gapR T := by
  obtain ⟨a,pk⟩ := peak_exists T
  rw [peak_val pk] at small ⊢
  obtain ⟨b,hb⟩ := spare T a h.1.1 small
  refine ⟨extra T a b,⟨free_cons.mpr ⟨(rep.free _).mpr (extra_fits _ _ _ _),hb⟩,?_⟩,rfl⟩
  exact fun D hd => (h.2 D (free_cons.mp hd).1).trans small

lemma sixth (w : Walk T s) (len : s.length = 4)
    (a : Largest T s A) (b : Largest T (A::s) B) : area (B::A::s) = six T := by
  obtain ⟨m,run,rep⟩ := early_walk (k:=3) w len le_rfl
  obtain ⟨P,e⟩ := (w.step a |>.step b).realised (show (B::A::s).length = 6 by simp [len])
  apply le_antisymm (e.ge.trans (Global.six_upper T P))
  have eq := fifth w len a
  have claim : gapR T ≤ B.r ∧ greedyArea T 6 ≤ five T + B.r^2 := by
    rcases le_or_gt A.r (gapR T) with small|big
    · obtain ⟨C,cb,cr⟩ := spare_move rep a small
      have spare' : gapR T ≤ B.r := cr.ge.trans (b.2 _ cb.1)
      obtain ⟨i,hi⟩ := next_top T m
      obtain ⟨j,hj⟩ := next_top T (inc m i)
      have bd : (head T m i).r ≤ A.r := a.2 _ ((rep.free _).mpr (head_fits _ _ _))
      refine ⟨spare',?_⟩
      rw [head_step (run.pick i hi) hj]
      exact add_le_add (le_max_left _ _) (pow_le_pow_left₀ head_pos.le
        ((next_head_le hi).trans (bd.trans (small.trans spare'))) 2)
    · obtain ⟨i,hi,_,rep'⟩ := head_choice rep a big
      obtain ⟨j,hj⟩ := next_top T (inc m i)
      have bd : (head T (inc m i) j).r ≤ B.r := b.2 _ ((rep'.free _).mpr (head_fits _ _ _))
      refine ⟨gap_lower rep' b,?_⟩
      rw [head_step (run.pick i hi) hj]
      exact add_le_add (le_max_left _ _) (pow_le_pow_left₀ head_pos.le bd 2)
  rw [area_cons,eq]
  have gp : 0 ≤ gapR T := (wpos (T.pos 0)).le.trans (gap_upper T 0)
  exact max_le claim.2 (add_le_add_right (pow_le_pow_left₀ gp claim.1 2) _)

/-- A maximal choice is always available through the sixth disc, including
after an arbitrary resolution of a tie at any earlier step. -/
theorem extend (w : Walk T s) (lt : s.length < 6) : ∃ D, Largest T s D := by
  by_cases e : s.length = 0
  · rw [List.eq_nil_of_length_eq_zero e]
    exact ⟨_,first⟩
  by_cases f : s.length = 5
  · cases w with
    | start => contradiction
    | @step r D wr h =>
      obtain ⟨m,_,rep⟩ := early_walk (k:=3) wr (by simpa using f) le_rfl
      rcases le_or_gt D.r (gapR T) with sm|big
      · obtain ⟨E,hE,_⟩ := spare_move rep h sm
        exact ⟨E,hE⟩
      obtain ⟨_,_,_,rep'⟩ := head_choice rep h big
      exact next_exists rep'
  obtain ⟨_,_,rep⟩ := early_walk (k:=s.length-1) w (by omega) (by omega)
  exact next_exists rep

theorem exact_value (w : Walk T s) (pos : 0 < s.length) (bound : s.length ≤ 6) :
    area s = goal T s.length := by
  by_cases f : s.length = 6
  · rw [f]
    cases w with
    | start => contradiction
    | step wa b =>
      cases wa with
      | start => simp at f
      | step wr a => exact sixth wr (by simpa using f) a b
  by_cases g : s.length = 5
  · rw [g]
    cases w with
    | start => contradiction
    | step wr a => exact fifth wr (by simpa using g) a
  obtain ⟨_,run,rep⟩ := early_walk (k:=s.length-1) w (by omega) (by omega)
  rw [rep.score,run.exact_area,Nat.sub_add_cancel pos,goal]
  simp [f,g]

/-- Any greedy walk of positive length at most six beats every feasible
family of the same size, with no condition on tie-breaking. -/
theorem all_choices (w : Walk T s) (pos : 0 < s.length) (bound : s.length ≤ 6)
    (P : Packing T s.length) : P.area ≤ area s :=
  (Global.upper T pos bound P).trans_eq (exact_value w pos bound).symm

end MelissenBridge.Ties
