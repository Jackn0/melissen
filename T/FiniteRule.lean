import T.FiniteMenu
namespace MelissenBridge.Series.FiniteRule
open Malfatti Triangle Six Model Ties Further
variable {T : Triangle} {s : List Disc} {l : List Ticket} {D : Disc} {x : Ticket}

def Chosen (T : Triangle) (l : List Ticket) (x : Ticket) :=
  x ∈ menu ∧ x ∉ l ∧
  ∀ y ∈ menu, y ∉ l → (disk T y).r ≤ (disk T x).r

lemma exists_label (w : Walk T s) (h : s.length < 13) (d : Largest T s D) :
    ∃ x, D = disk T x := by
  by_cases a : s = []
  · subst s
    exact ⟨.root,first_forced d⟩
  obtain ⟨v,_,m,rfl⟩ := listed w h.le
  exact classify (by simpa using h) (m a) d

/-- This quantifies over all largest free discs, including all ties. -/
lemma recorded (w : Walk T (l.map (disk T))) (h : l.length < 13)
    (d : Largest T (l.map (disk T)) D) : ∃ x, Chosen T l x ∧ D = disk T x := by
  obtain ⟨x,rfl⟩ := exists_label w (by simpa) d
  exact ⟨x,⟨forced h d,never_again d rfl,fun _ _ m => d.2 _ (available T m)⟩,rfl⟩

lemma sound (w : Walk T (l.map (disk T))) (h : l.length < 13)
    (k : Chosen T l x) : Largest T (l.map (disk T)) (disk T x) := by
  obtain ⟨D,best⟩ := Continuation.next w
  obtain ⟨y,u,rfl⟩ := recorded w h best
  exact ⟨available T k.2.1,fun _ a => (best.2 _ a).trans (k.2.2 y u.1 u.2.1)⟩

/-- Tickets are stored newest first. -/
inductive Select (T : Triangle) : List Ticket → Prop
  | start : Select T []
  | step {l : List Ticket} {x : Ticket} : Select T l → Chosen T l x → Select T (x::l)

theorem build (a : Select T l) (h : l.length ≤ 13) : Walk T (l.map (disk T)) := by
  induction a with
  | start => exact .start
  | @step l x _ b ih =>
    have k : l.length < 13 := by simpa using h
    have w := ih k.le
    exact .step w (sound w k b)

theorem read (w : Walk T s) (h : s.length ≤ 13) :
    ∃ l, Select T l ∧ s = l.map (disk T) := by
  induction w with
  | start => exact ⟨[],.start,rfl⟩
  | @step s D w d ih =>
    have k : s.length < 13 := by simpa using h
    obtain ⟨l,a,rfl⟩ := ih k.le
    obtain ⟨x,b,rfl⟩ := recorded w (by simpa using k) d
    exact ⟨x::l,.step a b,rfl⟩

theorem equivalent (h : s.length ≤ 13) :
    Walk T s ↔ ∃ l, Select T l ∧ s = l.map (disk T) := by
  refine ⟨fun w => read w h,?_⟩
  rintro ⟨l,m,rfl⟩
  exact build m (by simpa using h)

lemma Select.clean (a : Select T l) : l.Nodup ∧ l ⊆ menu := by
  induction a with
  | start => simp
  | step _ b ih => exact ⟨List.nodup_cons.mpr ⟨b.2.1,ih.1⟩,List.cons_subset.mpr ⟨b.1,ih.2⟩⟩

theorem can_step (a : Select T l) (h : l.length < 13) :
    ∃ x, Chosen T l x ∧ Select T (x::l) := by
  have w := build a h.le
  obtain ⟨D,d⟩ := Continuation.next w
  obtain ⟨x,u,_⟩ := recorded w h d
  exact ⟨x,u,.step a u⟩

def totals (T : Triangle) (n : ℕ) : Set ℝ :=
  {y | ∃ l : List Ticket, l.length = n ∧ l.Nodup ∧ l ⊆ menu ∧ y = value T l}

theorem maximum (w : Walk T s) (h : s.length ≤ 13) :
    IsGreatest (totals T s.length) (area s) := by
  constructor
  · obtain ⟨l,a,rfl⟩ := read w h
    exact ⟨l,by simp,a.clean.1,a.clean.2,rfl⟩
  rintro y ⟨l,len,nd,_,rfl⟩
  exact pays w (by omega) _ len nd

end MelissenBridge.Series.FiniteRule
