import Six.Projection

/-! The list of placed discs is stored most recent first. A step competes with
all real discs in the remaining part of T, including off-axis discs. -/
namespace MelissenBridge.Six
open Malfatti Triangle
variable {T : Triangle} {s : List Disc} {D : Disc} {m : Counts} {i : Fin 3}

def Free (T : Triangle) (s : List Disc) (D : Disc) : Prop :=
  0 ≤ D.r ∧ D.Inside T ∧ ∀ E ∈ s, D.NoOverlap E

def Largest (T : Triangle) (s : List Disc) (D : Disc) : Prop :=
  Free T s D ∧ ∀ E, Free T s E → E.r ≤ D.r

inductive Walk (T : Triangle) : List Disc → Prop
  | start : Walk T []
  | step {s : List Disc} {D : Disc} (prev : Walk T s) (best : Largest T s D) : Walk T (D::s)

noncomputable def area (s : List Disc) : ℝ := (s.map (fun D => D.r^2)).sum

@[simp] lemma area_cons : area (D::s) = area s + D.r^2 := by simp [area,add_comm]

lemma free_cons {E : Disc} : Free T (D::s) E ↔ Free T s E ∧ E.NoOverlap D := by
  simp only [Free,List.forall_mem_cons]
  exact ⟨fun ⟨a,b,c,d⟩ => ⟨⟨a,b,d⟩,c⟩,fun ⟨⟨a,b,d⟩,c⟩ => ⟨a,b,c,d⟩⟩

lemma Walk.valid (h : Walk T s) :
    (∀ D ∈ s, 0 ≤ D.r ∧ D.Inside T) ∧ s.Pairwise Disc.NoOverlap := by
  induction h with
  | start => simp
  | step _ best ih =>
    rw [List.forall_mem_cons,List.pairwise_cons]
    exact ⟨⟨⟨best.1.1,best.1.2.1⟩,ih.1⟩,best.1.2.2,ih.2⟩

theorem Walk.realised (h : Walk T s) {k : ℕ} (len : s.length = k) :
    ∃ P : Packing T k, P.area = area s := by
  subst k
  obtain ⟨ok,pw⟩ := h.valid
  let P : Packing T s.length :=
    { disc := s.get
      radius_nonneg := fun i => (ok _ (List.get_mem _ i)).1
      inside := fun i => (ok _ (List.get_mem _ i)).2
      noOverlap := by
        intro i j ne
        rcases lt_or_gt_of_ne ne with l | l
        · exact List.pairwise_iff_get.mp pw i j l
        · exact (List.pairwise_iff_get.mp pw j i l).symm }
  refine ⟨P, ?_⟩
  have e := List.map_ofFn (f := s.get) (g := fun D : Disc => D.r^2)
  rw [List.ofFn_get] at e
  rw [area,e,List.sum_ofFn]
  rfl

lemma first : Largest T [] incircle := by
  refine ⟨⟨by norm_num [incircle],?_,by simp⟩, fun E fit => Disc.radius_le_one fit.2.1⟩
  exact chainDiscs_inside T (fun _ => 0) none

/-- The updated chain forbids precisely one more disc. -/
lemma inc_fit : Fits T (inc m i) D ↔ Fits T m D ∧ D.NoOverlap (T.chainDisc i (m i+1)) := by
  constructor
  · intro f
    refine ⟨⟨f.1,f.2.1,?_⟩, f.2.2 (some ⟨i,⟨m i,by simp [inc]⟩⟩)⟩
    rintro (_|⟨j,k⟩)
    · exact f.2.2 none
    · exact f.2.2 (some ⟨j,⟨k.val,lt_of_lt_of_le k.isLt (Nat.le_add_right _ _)⟩⟩)
  · rintro ⟨f,e⟩
    refine ⟨f.1,f.2.1,?_⟩
    rintro (_|⟨j,k⟩)
    · exact f.2.2 none
    · have h := k.isLt
      by_cases l : k.val < m j
      · exact f.2.2 (some ⟨j,⟨k.val,l⟩⟩)
      by_cases eq : j = i
      · subst j
        simp [inc] at h
        change D.NoOverlap (T.chainDisc i (k.val+1))
        rw [show k.val = m i by omega]
        exact e
      · simp [inc,eq] at h
        exact (l h).elim

structure Represents (T : Triangle) (m : Counts) (s : List Disc) : Prop where
  walk : Walk T s
  length : s.length = ∑ i, m i + 1
  score : area s = chainArea T m
  free : ∀ D, Free T s D ↔ Fits T m D

lemma first_rep (T : Triangle) : Represents T (fun _ => 0) [incircle] := by
  refine ⟨.step .start first,by simp,?_,?_⟩
  · simp [area,incircle,chainArea]
  intro D
  constructor
  · intro h
    refine ⟨h.1,h.2.1,?_⟩
    rintro (_ | ⟨_,k⟩)
    · exact h.2.2 incircle (by simp)
    · exact Fin.elim0 k
  · intro h
    exact ⟨h.1,h.2.1,by simpa only [List.forall_mem_singleton,chainDiscs] using h.2.2 none⟩

noncomputable def head (T : Triangle) (m : Counts) (i : Fin 3) := T.chainDisc i (m i+1)

lemma head_sq : (head T m i).r^2 = value T i (m i) := by
  rw [head,chainDisc_r,value]
  ring

lemma head_pos : 0 < (head T m i).r := pow_pos (T.pos i) _

lemma top_le (top : Top T m i) (j : Fin 3) : (head T m j).r ≤ (head T m i).r := by
  apply (sq_le_sq₀ head_pos.le head_pos.le).mp
  rw [head_sq,head_sq]
  exact top j

def Peak (T : Triangle) (i : Fin 3) := ∀ j, w (T.t j) ≤ w (T.t i)

lemma peak_exists (T : Triangle) : ∃ i, Peak T i := by
  obtain ⟨i,_,h⟩ := Finset.exists_max_image Finset.univ (fun i => w (T.t i)) Finset.univ_nonempty
  exact ⟨i,fun j => h j (Finset.mem_univ j)⟩

theorem free_bound {a : Fin 3} (rep : Represents T m s) (top : Top T m i) (peak : Peak T a)
    {E : Disc} (fit : Free T s E) : E.r ≤ max (head T m i).r (w (T.t a)) := by
  obtain ⟨j,sm | ch⟩ := free_radius ((rep.free E).mp fit)
  · exact le_max_of_le_right (sm.trans (peak j))
  · rw [← pow_mul] at ch
    exact le_max_of_le_left (ch.trans (top_le top j))

lemma Represents.take {a : Fin 3} (rep : Represents T m s) (top : Top T m i)
    (peak : Peak T a) (ge : w (T.t a) ≤ (head T m i).r) :
    Represents T (inc m i) (head T m i :: s) := by
  refine ⟨.step rep.walk ⟨(rep.free _).mpr (head_fits _ _ _),?_⟩,?_,?_,?_⟩
  · intro E f
    simpa only [max_eq_left ge] using free_bound rep top peak f
  · simp only [List.length_cons,rep.length,inc_sum]
  · rw [area_cons,rep.score,inc_area,head_sq]
  · intro D
    rw [free_cons,rep.free,inc_fit]
    rfl

lemma run_rep {k : ℕ} (run : Run T k m) (budget : k ≤ 3) : ∃ s, Represents T m s := by
  induction run with
  | start => exact ⟨_,first_rep T⟩
  | @pick k u prev i top ih =>
    obtain ⟨s,rep⟩ := ih (by omega)
    obtain ⟨a,peak⟩ := peak_exists T
    obtain ⟨j,h⟩ := gap_lt_some_head T u (by rw [prev.inv.1];omega) a
    refine ⟨_,rep.take top peak (le_trans ?_ (top_le top j))⟩
    change gap (T.t a)^2 ≤ T.t j ^ (2 * (u j + 1))
    rw [Nat.mul_comm,pow_mul]
    exact pow_le_pow_left₀ (gap_pos (T.pos a)).le h.le _

end MelissenBridge.Six
