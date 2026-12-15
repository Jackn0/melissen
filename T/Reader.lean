import T.Ordered

namespace MelissenBridge.Polygon
open Malfatti Sweep Coding Site

structure Task where
  a : ℕ
  p : List ℕ
  b : ℕ
  deriving DecidableEq

def queue (a : ℕ) (p : List ℕ) (b : ℕ) : List Task :=
  if p.isEmpty then [] else [⟨a,p,b⟩]

inductive Read : List Task → List ℕ → List ℕ → Prop
  | done : Read [] [] []
  | fork {a i b p q l w r} (next : Read (queue a p i ++ queue i q b ++ r) l w) :
      Read (⟨a,p++i::q,b⟩::r) l (key a b::w)
  | add {a b i p l w r} (ne : p ≠ [])
      (next : Read (⟨a,p++[b],i⟩::r) l w) :
      Read (⟨a,p,b⟩::r) (i::l) (key a b :: key i b :: w)

variable {n : ℕ} {f : Naming n} {a b : Site n} {p : List (Site n)}
    {l : Row n} {w : List (Slot n)}

lemma read (f : Naming n) (h : Ordered a b p l w)
    {r : List Task} {k v : List ℕ} (rest : Read r k v) :
    Read (queue (idOf f a) (p.map (idOf f)) (idOf f b) ++ r)
      (l.map (num f) ++ k) (w.map (tag f) ++ v) := by
  induction h generalizing r k v with
  | none => exact rest
  | fork _ _ il ir =>
    simp only [List.map_cons,List.map_append,List.cons_append,List.append_assoc,key_eq]
    rw [queue,ite_eq_right (by simp),List.singleton_append]
    apply Read.fork
    rw [List.append_assoc]
    exact il (ir rest)
  | @add a b i p l w ne _ ih =>
    have e : p.map (idOf f) ≠ [] := by simpa
    simp only [List.map_cons,List.cons_append,key_eq]
    rw [queue,ite_eq_right (by simp [ne]),List.singleton_append]
    apply Read.add e
    simpa [queue,idOf] using ih rest

def letters (l : List ℕ) := l.foldr (fun i m => 2^i ||| m) 0

lemma letters_map (f : Naming n) (w : List (Slot n)) :
    letters (w.map (tag f)) = mask f w := by
  induction w <;> simp_all [letters,mask]

lemma digit (l : List ℕ) (z : ℕ) : (letters l).testBit z = true ↔ z ∈ l := by
  induction l with
  | nil => simp [letters]
  | cons i l ih =>
    change (2^i ||| letters l).testBit z = true ↔ _
    simp only [Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq,ih,
      List.mem_cons];grind

def row (k : ℕ) := queue 2 (List.range' 3 k) 1
def startMask (k : ℕ) := (start k).seen

theorem compiled {T : Triangle} {P : Packing T n} (hn : n ≤ 13) (opt : P.RigidOptimal) :
    ∃ (k : ℕ) (f : Naming n) (w : List ℕ), k ≤ n ∧
      Read (row k) (List.range' (3+k) (n-k)) w ∧ w.Nodup ∧
      (∀ z ∈ w, (startMask k).testBit z = false) ∧
      records P f (startMask k ||| letters w) := by
  obtain ⟨s,l,w,nd,all,ndw,eq,h⟩ := rooted_order opt
  obtain ⟨f,hf⟩ := number_all nd all
  have len := congrArg List.length hf
  simp only [List.length_map,List.length_append,List.length_range'] at len
  rw [List.map_append] at hf
  conv_rhs at hf => rw [← len,← List.range'_append_1]
  have init := List.append_inj_left hf (by simp)
  have rem := List.append_inj_right hf (by simp)
  have dis : ((initial s ++ w).map (tag f)).Nodup :=
    ndw.map_on (fun _ hx _ hy e => unique f hn (P:=P) (by simpa [eq] using hx) (by simpa [eq] using hy) e)
  rw [List.map_append] at dis
  have a := List.nodup_append.mp dis
  have tape := read f h .done
  rw [List.append_nil,List.append_nil,List.append_nil,rem,List.map_map] at tape
  change Read (queue 2 (s.map (num f)) 1) _ _ at tape
  rw [init] at tape
  refine ⟨s.length,f,w.map (tag f),by omega,by rwa [show n-s.length = l.length by omega],
    a.2.1,?_,?_⟩
  · intro z hz
    rw [startMask,start_eq f s init]
    change (mask f (initial s)).testBit z = false
    exact Bool.eq_false_iff.mpr fun ok => a.2.2 _ ((in_mask _ _ _).mp ok) _ hz rfl
  · rw [startMask,start_eq f s init,letters_map]
    change records P f (mask f (initial s) ||| mask f w)
    rw [← mask_append]
    intro x hx
    exact (in_mask _ _ _).mpr (List.mem_map_of_mem (by simpa [eq] using hx))

end MelissenBridge.Polygon
