import T.Reader
import Six.Catalog

namespace MelissenBridge.Polygon
open Malfatti Coding Graphs

structure Front where
  k : ℕ
  todo : List Task
  seen : ℕ
  deriving DecidableEq

def begin (k : ℕ) : Front := ⟨k,row k,startMask k⟩

def choices (k m a b : ℕ) (r : List Task) (p : List ℕ) : List ℕ → List Front
  | [] => []
  | i::q => ⟨k,queue a p i ++ queue i q b ++ r,m⟩ :: choices k m a b r (p++[i]) q

def next (n : ℕ) : Front → List Front
  | ⟨_,[],_⟩ => []
  | ⟨k,⟨a,p,b⟩::r,m⟩ =>
      let z := key a b
      if m.testBit z then [] else
      let m' := m ||| 2^z
      let l := choices k m' a b r [] p
      if k < n then ⟨k+1,⟨a,p++[b],3+k⟩::r,m' ||| 2^key (3+k) b⟩::l else l

def terminal (n : ℕ) (g : Front) := (g.k == n && g.todo.isEmpty)

def Safe (n : ℕ) (target : ℕ → Prop) (g : Front) : Prop :=
  ∀ w : List ℕ, g.k ≤ n → Read g.todo (List.range' (3+g.k) (n-g.k)) w → w.Nodup →
    (∀ z ∈ w, g.seen.testBit z = false) → target (g.seen ||| letters w)

variable {n : ℕ} {g : Front} {target : ℕ → Prop} {T : Triangle} {B : ℝ}

lemma choose (k m a b i : ℕ) (r : List Task) (p q : List ℕ) :
    (⟨k,queue a p i ++ queue i q b ++ r,m⟩ : Front) ∈ choices k m a b r [] (p++i::q) := by
  suffices h : ∀ l,
      (⟨k,queue a (l++p) i ++ queue i q b ++ r,m⟩ : Front) ∈ choices k m a b r l (p++i::q)
    from h []
  induction p with
  | nil => intro l;simp [choices]
  | cons j p ih =>
    intro l
    rw [List.cons_append,choices]
    apply List.mem_cons_of_mem
    simpa using ih (l++[j])

lemma keep {m z : ℕ} {w : List ℕ} (nd : (z::w).Nodup)
    (h : ∀ y ∈ z::w, m.testBit y = false) :
    ∀ y ∈ w, (m ||| 2^z).testBit y = false := by
  intro y hy
  have ne : z ≠ y := by rintro rfl; exact (List.nodup_cons.mp nd).1 hy
  simp [h y (List.mem_cons_of_mem _ hy),ne]

lemma cut (m z : ℕ) (w : List ℕ) :
    m ||| letters (z::w) = (m ||| 2^z) ||| letters w := by
  simp [letters,Nat.or_assoc]

theorem step (endCase : terminal n g = true → target g.seen)
    (all : ∀ c ∈ next n g, Safe n target c) : Safe n target g := by
  rcases g with ⟨k,t,m⟩
  intro w kn tape nd clean
  change k ≤ n at kn
  change Read t _ w at tape
  change ∀ z ∈ w, m.testBit z = false at clean
  change target (m ||| letters w)
  generalize eq : List.range' (3+k) (n-k) = names at tape
  cases tape with
  | done =>
    have h := congrArg List.length eq
    simp at h
    have e := endCase (by simp [terminal,show k = n by omega])
    simpa [letters] using e
  | @fork a i b p q l w r run =>
    have h := clean _ (List.mem_cons_self ..)
    have c := choose k (m ||| 2^key a b) a b i r p q
    have mem : (⟨k,queue a p i ++ queue i q b ++ r,m ||| 2^key a b⟩ : Front)
        ∈ next n ⟨k,⟨a,p++i::q,b⟩::r,m⟩ := by
      simp only [next,h,Bool.false_eq_true,↓reduceIte]
      split
      · exact List.mem_cons_of_mem _ c
      · exact c
    rw [cut]
    exact all _ mem w kn (eq.symm ▸ run) (List.nodup_cons.mp nd).2 (keep nd clean)
  | @add a b i p l w r _ run =>
    have hn := congrArg List.length eq
    simp only [List.length_range',List.length_cons] at hn
    have lt : k < n := by omega
    rw [show n-k = (n-(k+1))+1 by omega,List.range'_succ,List.cons.injEq] at eq
    obtain ⟨rfl,rfl⟩ := eq
    have h := clean _ (List.mem_cons_self ..)
    have mem : (⟨k+1,⟨a,p++[b],3+k⟩::r,(m ||| 2^key a b) ||| 2^key (3+k) b⟩ : Front)
        ∈ next n ⟨k,⟨a,p,b⟩::r,m⟩ := by
      simp only [next,h,Bool.false_eq_true,↓reduceIte,lt]
      exact List.mem_cons_self ..
    rw [cut,cut]
    have nd' := (List.nodup_cons.mp nd).2
    refine all _ mem w (by exact lt) ?_ (List.nodup_cons.mp nd').2 (keep nd' (keep nd clean))
    change Read _ (List.range' (3+(k+1)) _) _
    rw [← Nat.add_assoc]
    exact run

theorem exhaust (hn : n ≤ 13) (h : ∀ k ≤ n, Safe n (Target n T B) (begin k))
    (P : Packing T n) (opt : P.RigidOptimal) : P.area ≤ B := by
  obtain ⟨k,f,w,lt,tape,d,c,e⟩ := compiled hn opt
  exact h k lt w lt tape d c P opt f e

end MelissenBridge.Polygon
