import Six.Allowance
namespace MelissenBridge.Model
open Malfatti Triangle Graphs Reverse Six

inductive Mark where
  | root
  | stem (i : Fin 3) (j : ℕ)
  | aux (i : Fin 3) (j : ℕ) (b : Bool)
  deriving DecidableEq

noncomputable def place (T : Triangle) : Mark → Disc
  | .root => incircle
  | .stem i j => node T i (j+1)
  | .aux i j b => pad T i j b

def atNode (i : Fin 3) : ℕ → Mark
  | 0 => .root
  | j+1 => .stem i j

lemma place_node (T : Triangle) (i : Fin 3) (j : ℕ) :
    place T (atNode i j) = node T i j := by cases j <;> rfl

def wallOK (k : Fin 3) : Mark → Bool
  | .root => true
  | .stem i _ => k == side i false || k == side i true
  | .aux i _ b => k == side i b

def touches (y : Mark) : Mark → Bool
  | .root => false
  | .stem i j => y == atNode i j
  | .aux i j b => y == atNode i j || y == atNode i (j+1) || y == .aux i j b

lemma sound_wall (T : Triangle) (k : Fin 3) (x : Mark) (ok : wallOK k x = true) :
    Reach T (place T x) k := by
  cases x with
  | root => exact center_wall _ _
  | stem i j =>
    simp only [wallOK,Bool.or_eq_true,beq_iff_eq] at ok
    rcases ok with rfl|rfl <;> exact node_wall _ _ _ _
  | aux i j b =>
    rw [wallOK,beq_iff_eq] at ok
    subst k
    exact pad_wall _ _ _ _

lemma sound_touch (T : Triangle) (x y : Mark) (ok : touches y x = true) :
    Cross (place T x) (place T y) := by
  cases x with
  | root => contradiction
  | stem i j =>
    rw [touches,beq_iff_eq] at ok
    rw [ok,place_node]
    exact (neighbors _ _ _).symm
  | aux i j b =>
    simp only [touches,Bool.or_eq_true,beq_iff_eq] at ok
    rcases ok with (rfl|rfl)|rfl
    · rw [place_node]
      exact pad_parent _ _ _ _
    · rw [place_node]
      exact pad_child _ _ _ _
    · exact pad_same _ _ _ _

def markAt (l : List Mark) (a : ℕ) := l[a-3]?.getD .root

def edgeOK (l : List Mark) (e : ℕ × ℕ) : Bool :=
  let x := markAt l e.1
  let y := markAt l e.2
  decide (e.2 < l.length+3) &&
  (if e.1 < 3 then wallOK (Fin.ofNat 3 e.1) y
   else decide (e.1 < l.length+3) && (touches y x || touches x y))

lemma at_eq (T : Triangle) (l : List Mark) (a : ℕ) (hne : l ≠ []) (h : a < l.length+3) :
    ball (l.map (place T)) a = place T (markAt l a) := by
  have pos := List.length_pos_iff.mpr hne
  have lt : a-3 < l.length := by omega
  simp [ball,markAt,List.getElem?_eq_getElem lt]

lemma edges_valid (T : Triangle) {l : List Mark} {G : Graph} (ne : l ≠ [])
    (ok : G.all (edgeOK l) = true) : fits T (l.map (place T)) G := by
  intro a b mem
  have h := List.all_eq_true.mp ok _ mem
  simp only [edgeOK,Bool.and_eq_true,decide_eq_true_eq] at h
  rw [contact,at_eq T l b ne h.1]
  split
  next low =>
    have s := h.2
    simp only [low,↓reduceIte] at s
    exact sound_wall _ _ _ s
  next high =>
    have s := h.2
    simp only [high,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq,Bool.or_eq_true] at s
    rw [at_eq T l a ne s.1]
    rcases s.2 with u|u
    · exact sound_touch _ _ _ u
    · exact (sound_touch _ _ _ u).symm

end MelissenBridge.Model
