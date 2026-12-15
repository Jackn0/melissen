import Six.Symbolic
import Six.AllChoices
import T.Finance

namespace MelissenBridge.Further
open Malfatti Triangle Six Model Graphs

/-- A chain disc or a primary gap next to the incircle. -/
def basic : Mark → Bool
  | .aux _ j _ => j == 0
  | _ => true

def Paid (T : Triangle) (n : ℕ) (B : ℝ) : Prop :=
  ∀ l : List Mark, l.length = n → l.Nodup → l.all basic = true → price T l ≤ B

variable {T : Triangle} {n : ℕ} {B : ℝ} {x y : Mark} {l : List Mark}

lemma chain_place (T : Triangle) (i : Fin 3) (j : ℕ) :
    node T i j = T.chainDisc i j := by
  induction j with
  | zero =>
    rw [chainDisc,mul_zero,pow_zero,cornerDisc_one]
    rfl
  | succ j ih =>
    change shrink T i (node T i j) = _
    rw [ih,chainDisc,chainDisc,Nat.mul_succ,pow_add]
    simp only [shrink,chainDisc,mul_one,cornerDisc,cornerScale]
    congr 1 <;> ring

lemma stem_place (T : Triangle) (i : Fin 3) (j : ℕ) :
    place T (.stem i j) = T.chainDisc i (j+1) := chain_place T i (j+1)

lemma root_place (T : Triangle) : place T .root = incircle := rfl
lemma extra_place (T : Triangle) (i : Fin 3) (b : Bool) :
    place T (.aux i 0 b) = extra T i b := rfl

lemma basic_valid (T : Triangle) (h : basic x = true) :
    0 < (place T x).r ∧ (place T x).Inside T := by
  cases x with
  | root => exact ⟨by norm_num [place,incircle],first.1.2.1⟩
  | stem i j =>
    rw [stem_place,chainDisc]
    exact ⟨pow_pos (T.pos i) _,T.cornerDisc_inside _ (pow_le_one₀ (T.pos i).le (T.lt_one i).le)⟩
  | aux i j b =>
    simp only [basic,beq_iff_eq] at h
    subst j
    rw [extra_place,extra_r]
    exact ⟨wpos (T.pos i),extra_inside T i b⟩

lemma side_sep (T : Triangle) (i : Fin 3) (b : Bool) (hy : basic y = true)
    (ne : Mark.aux i 0 b ≠ y) : (extra T i b).NoOverlap (place T y) := by
  cases y with
  | root => exact extra_inc T i b
  | stem j k =>
    rw [stem_place]
    exact (extra_fits T i b (fun _ => k+1)).2.2 (some ⟨j,⟨k,by dsimp; omega⟩⟩)
  | aux j k c =>
    simp only [basic,beq_iff_eq] at hy
    subst k
    rw [extra_place]
    by_cases e : i = j
    · subst j
      cases b <;> cases c
      · exact (ne rfl).elim
      · exact extra_pair T i
      · exact (extra_pair T i).symm
      · exact (ne rfl).elim
    · exact within_distinct T i e (extra_within T i b) (extra_within T j c)

lemma basic_sep (T : Triangle) (hx : basic x = true) (hy : basic y = true)
    (ne : x ≠ y) : (place T x).NoOverlap (place T y) := by
  cases x with
  | aux i j b =>
    simp only [basic,beq_iff_eq] at hx
    subst j
    exact side_sep T i b hy ne
  | root =>
    cases y with
    | root => exact (ne rfl).elim
    | stem i j =>
      rw [stem_place]
      exact chainDiscs_noOverlap T (fun _ => j+1) (i:=none) (j:=some ⟨i,⟨j,by dsimp; omega⟩⟩)
        (by simp)
    | aux i j b =>
      simp only [basic,beq_iff_eq] at hy
      subst j
      exact (extra_inc T i b).symm
  | stem i j =>
    cases y with
    | root =>
      rw [stem_place]
      exact chainDiscs_noOverlap T (fun _ => j+1) (i:=some ⟨i,⟨j,by dsimp; omega⟩⟩) (j:=none)
        (by simp)
    | stem u v =>
      rw [stem_place,stem_place]
      refine chainDiscs_noOverlap T (fun _ => j+v+1)
        (i:=some ⟨i,⟨j,by dsimp; omega⟩⟩) (j:=some ⟨u,⟨v,by dsimp; omega⟩⟩) ?_
      intro e
      have r := congrArg (fun z => z.1) (Option.some.inj e)
      have q := congrArg (fun z => z.2.val) (Option.some.inj e)
      exact ne (congrArg₂ Mark.stem r q)
    | aux u v b =>
      simp only [basic,beq_iff_eq] at hy
      subst v
      exact (side_sep T u b hx ne.symm).symm

theorem unused_free (T : Triangle) (hx : basic x = true)
    (good : l.all basic = true) (new : x ∉ l) :
    Free T (l.map (place T)) (place T x) := by
  obtain ⟨a,b⟩ := basic_valid T hx
  refine ⟨a.le,b,?_⟩
  intro D h
  obtain ⟨y,mem,rfl⟩ := List.mem_map.mp h
  exact basic_sep T hx (List.all_eq_true.mp good y mem) (by rintro rfl; exact new mem)

end MelissenBridge.Further
