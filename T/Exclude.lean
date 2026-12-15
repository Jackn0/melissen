import T.NoFork
import T.Tour

namespace MelissenBridge.Exclude
open Malfatti Variational Coding Graphs Polygon FourContact

variable {T : Triangle} {n m i j k l w : ℕ} {B : ℝ} {P : Packing T n} {f : Naming n}

/-- A partial mask can represent an actual large rigid optimum. -/
def Possible (n m : ℕ) : Prop :=
  ∃ (T : Triangle) (P : Packing T n) (f : Naming n),
    P.RigidOptimal ∧ Large P ∧ Genuine P f m

def Reduced (n : ℕ) (T : Triangle) (B : ℝ) (m : ℕ) :=
  Possible n m → Target n T B m

lemma subpossible {a : ℕ} (p : Possible n m) (sub : a &&& m = a) : Possible n a := by
  obtain ⟨U,Q,h,o,g,t⟩ := p
  refine ⟨U,Q,h,o,g,?_⟩
  intro z b
  conv_lhs at b => rw [← sub]
  rw [Nat.testBit_and,Bool.and_eq_true] at b
  exact t _ b.2

lemma strip {a b : ℕ} (p : Possible n (a ||| b)) : Possible n a := by
  obtain ⟨U,Q,h,o,g,t⟩ := p
  exact ⟨U,Q,h,o,g,fun z e => t z (by rw [Nat.testBit_or,e];rfl)⟩

theorem conclude (prev : Further.Stage 9) (o : Cells.Sorted T) (b : Series.Pays T 10 B)
    (ok : ∀ k ≤ 10, Safe 10 (Reduced 10 T B) (Polygon.begin k))
    (Q : Packing T 10) (opt : Q.RigidOptimal) : Q.area ≤ B := by
  by_contra! gt
  obtain ⟨a,h,z,lo,r,d,g,rec,auth⟩ := certified_trace (by decide) opt
  have pos : Possible 10 (startMask a ||| letters z) :=
    ⟨T,Q,h,opt,threshold prev o b Q gt,auth⟩
  exact gt.not_ge (ok a lo z lo r d g pos Q opt h rec)

def bit (i j : ℕ) := Nat.pow 2 (Tour.square i j)

def common (i j k l : ℕ) :=
  bit i j ||| bit i k ||| bit i l ||| bit j k ||| bit j l

def motif (i j k l w : ℕ) :=
  common i j k l |||
    (if Nat.ble w 2 then bit i w ||| bit j w ||| bit k w ||| bit l w else bit k l)

def inRange (n i : ℕ) := Nat.ble 3 i && Nat.ble i (Nat.add n 2)
def different (i j k l : ℕ) :=
  Nat.ble (Nat.add i 1) j && Nat.ble (Nat.add k 1) l &&
    !(Nat.beq i k) && !(Nat.beq i l) && !(Nat.beq j k) && !(Nat.beq j l)

def admissible (n i j k l : ℕ) :=
  inRange n i && inRange n j && inRange n k && inRange n l && different i j k l

lemma getName (f : Naming n) (h : inRange n i = true) : ∃ a, num f a = i := by
  simp only [inRange,Bool.and_eq_true,Nat.ble_eq] at h
  exact unitName f i h.1 (by have e : i ≤ n+2 := h.2;omega)

def On (m i j : ℕ) := m.testBit (ix i j) = true

lemma one (i j : ℕ) : On (bit i j) i j := by simp [On,bit,Tour.square_eq]

lemma takeL {a b : ℕ} (h : On a i j) : On (a ||| b) i j := by
  unfold On at *
  simp [h]
lemma takeR {a b : ℕ} (h : On b i j) : On (a ||| b) i j := by
  unfold On at *
  simp [h]

lemma beq_ne {x y : ℕ} : Nat.beq x y = false ↔ x ≠ y := by
  constructor
  · rintro h rfl
    have g : Nat.beq x x = true := by rw [Nat.beq_eq]
    exact Bool.noConfusion (h.symm.trans g)
  · intro g
    exact Bool.eq_false_iff.mpr (fun h => g (by rw [Nat.beq_eq] at h;exact h))

lemma impossible (hn : n ≤ 13) (ok : admissible n i j k l = true) :
    ¬ Possible n (motif i j k l w) := by
  rintro ⟨U,Q,v,opt,big,h⟩
  simp only [admissible,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩ := ok
  obtain ⟨A,rfl⟩ := getName v a
  obtain ⟨B,rfl⟩ := getName v b
  obtain ⟨C,rfl⟩ := getName v c
  obtain ⟨D,rfl⟩ := getName v d
  simp only [different,Bool.and_eq_true,Nat.ble_eq,Bool.not_eq_true',beq_ne] at e
  obtain ⟨⟨⟨⟨⟨ab,cd⟩,ac⟩,ad⟩,bc⟩,bd⟩ := e
  change num v A + 1 ≤ num v B at ab
  change num v C + 1 ≤ num v D at cd
  have u : A ≠ B := fun eq => by subst B;omega
  have z : C ≠ D := fun eq => by subst D;omega
  have ac' := mt (congrArg (num v)) ac
  have ad' := mt (congrArg (num v)) ad
  have bc' := mt (congrArg (num v)) bc
  have bd' := mt (congrArg (num v)) bd
  have h1 := h.tangent hn (i:=A) (j:=B) (takeL (takeL (takeL (takeL (takeL (one _ _))))))
  have h2 := h.tangent hn (i:=A) (j:=C) (takeL (takeL (takeL (takeL (takeR (one _ _))))))
  have h3 := h.tangent hn (i:=A) (j:=D) (takeL (takeL (takeL (takeR (one _ _)))))
  have h4 := h.tangent hn (i:=B) (j:=C) (takeL (takeL (takeR (one _ _))))
  have h5 := h.tangent hn (i:=B) (j:=D) (takeL (takeR (one _ _)))
  unfold motif at h
  split at h
  next low =>
    rw [Nat.ble_eq] at low
    let x : Fin 3 := ⟨w,by omega⟩
    exact no_fork opt big ac' ad' bc' bd' z
      (h.side hn (w:=x) (takeR (takeL (takeL (takeL (one _ _))))))
      (h.side hn (takeR (takeL (takeL (takeR (one _ _))))))
      (h.side hn (takeR (takeL (takeR (one _ _)))))
      (h.side hn (takeR (takeR (one _ _)))) h1 h2 h3 h4 h5
  next =>
    exact no_four opt big u ac' ad' bc' bd' z h1 h2 h3 h4 h5 (h.tangent hn (takeR (one _ _)))

def blocked (n m i j k l w : ℕ) : Bool :=
  let a := motif i j k l w
  Nat.beq (Nat.land a m) a && admissible n i j k l

lemma blocked_sound (hn : n ≤ 13) (p : Possible n m)
    (h : blocked n m i j k l w = true) : False := by
  simp only [blocked,Bool.and_eq_true,Nat.beq_eq] at h
  exact impossible hn h.2 (subpossible p h.1)

end MelissenBridge.Exclude
