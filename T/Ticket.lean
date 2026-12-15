import T.Across
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further
noncomputable section

inductive Ticket where
  | root
  | stem (i : Fin 3) (j : ℕ)
  | wing (i : Fin 3) (j : ℕ) (b c : Bool)
  deriving DecidableEq

def size (t : ℝ) (c : Bool) := if c then gap (gap t) else gap t

def disk (T : Triangle) : Ticket → Disc
  | .root => incircle
  | .stem i j => T.chainDisc i (j+1)
  | .wing i j b c => bead T i b (T.t i^(2*j)) (size (T.t i) c)

def lift : Mark → Ticket
  | .root => .root
  | .stem i j => .stem i j
  | .aux i j b => .wing i j b false

lemma lift_injective : Function.Injective lift := by
  intro x y h;cases x <;> cases y <;> simp_all [lift]

lemma valid (T : Triangle) (i : Fin 3) (j : ℕ) (c : Bool) :
    Valid (T.t i) (T.t i ^ (2*j)) (size (T.t i) c) := by
  have p := T.pos i
  have q := gap_pos p
  refine ⟨p,T.lt_one i,pow_pos p _,pow_le_one₀ p.le (T.lt_one i).le,?_,?_⟩
  · cases c
    · exact q
    · exact gap_pos q
  · cases c
    · exact le_rfl
    · exact (gap_lt q).le

lemma disk_valid (T : Triangle) (x : Ticket) :
    0 < (disk T x).r ∧ (disk T x).Inside T := by
  cases x with
  | root => exact basic_valid (x:=.root) T rfl
  | stem i j => simpa only [disk,stem_place] using basic_valid (x:=.stem i j) T rfl
  | wing i j b c =>
    have v := valid T i j c
    exact ⟨mul_pos v.h (pow_pos v.q _),inside b v⟩

lemma before (T : Triangle) (i : Fin 3) {j k : ℕ} (h : j < k) :
    T.t i^(2*k) ≤ T.t i^(2*j)*T.t i^2 := by
  rw [← pow_add]
  exact pow_le_pow_of_le_one (T.pos _).le (T.lt_one _).le (by omega)

lemma chain_clear (T : Triangle) (i : Fin 3) (j : ℕ) (b c : Bool) (k : ℕ) :
    (disk T (.wing i j b c)).NoOverlap (T.chainDisc i k) := by
  have v := valid T i j c
  rcases le_or_gt k j with e|e
  · exact earlier b v (pow_le_pow_of_le_one (T.pos _).le (T.lt_one _).le (by omega))
  · exact far b v (before T i e)

lemma wing_clear (T : Triangle) (i : Fin 3) (j : ℕ) (b c : Bool) {y : Ticket}
    (ne : Ticket.wing i j b c ≠ y) : (disk T (.wing i j b c)).NoOverlap (disk T y) := by
  have v := valid T i j c
  cases y with
  | root =>
    have h := chain_clear T i j b c 0
    rw [chainDisc,mul_zero,pow_zero,cornerDisc_one] at h
    exact h
  | stem a k =>
    by_cases e : i = a
    · subst a;exact chain_clear T i j b c (k+1)
    exact within_distinct T i e (within b v) (chain_within T a k)
  | wing a k f g =>
    by_cases e : i = a
    · subst a
      have w := valid T i k g
      by_cases be : b = f
      · subst f
        rcases lt_trichotomy j k with h|h|h
        · exact stagger b v w (before T i h)
        · subst k
          cases c <;> cases g
          · exact (ne rfl).elim
          · exact serial b v w le_rfl
          · exact (serial b w v le_rfl).symm
          · exact (ne rfl).elim
        · exact (stagger b w v (before T i h)).symm
      have f' : f = !b := by cases b <;> cases f <;> simp_all
      subst f
      exact opposite b v w
    exact within_distinct T i e (within b v) (within f (valid T a k g))

lemma clear_all (T : Triangle) {x y : Ticket} (ne : x ≠ y) :
    (disk T x).NoOverlap (disk T y) := by
  cases x with
  | wing i j b c => exact wing_clear T i j b c ne
  | root =>
    cases y with
    | wing i j b c => exact (wing_clear T i j b c ne.symm).symm
    | root => exact (ne rfl).elim
    | stem i j =>
      have h := basic_sep (x:=.root) (y:=.stem i j) T rfl rfl (by simp)
      rw [stem_place] at h
      exact h
  | stem i j =>
    cases y with
    | wing a k b c => exact (wing_clear T a k b c ne.symm).symm
    | root =>
      have h := basic_sep (x:=.root) (y:=.stem i j) T rfl rfl (by simp)
      rw [stem_place] at h
      exact h.symm
    | stem a k =>
      have h := basic_sep (x:=.stem i j) (y:=.stem a k) T rfl rfl
        (by simp only [ne_eq,Mark.stem.injEq];simp only [ne_eq,Ticket.stem.injEq] at ne;exact ne)
      rw [stem_place,stem_place] at h
      exact h

lemma available (T : Triangle) {x : Ticket} {l : List Ticket} (new : x ∉ l) :
    Free T (l.map (disk T)) (disk T x) := by
  have a := disk_valid T x
  refine ⟨a.1.le,a.2,?_⟩
  intro D h
  obtain ⟨y,mem,rfl⟩ := List.mem_map.mp h
  exact clear_all T (by rintro rfl;exact new mem)

end
end MelissenBridge.Series
