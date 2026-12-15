import T.Question
import T.Continuation
import Independent.Review
namespace MelissenBridge.Unbounded
open Malfatti Statement Six PlaneProblem
variable {A B C : Plane} {l : List PlaneProblem.Circle}

theorem next (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l) :
    ∃ D, Biggest A B C l D := by
  obtain ⟨F,_⟩ := has_frame h
  obtain ⟨d,best⟩ := Continuation.next (F.walk w)
  obtain ⟨D,free,eq⟩ := F.pull w best.1
  refine ⟨D,free,?_⟩
  intro E hE
  have e := best.2 _ (F.project w hE)
  rw [F.proj_r,div_le_iff₀ F.pos,mul_comm,← eq] at e
  exact e

theorem positive (h : AffineIndependent ℝ ![A,B,C]) (w : Greedy A B C l) :
    ∀ D ∈ l, 0 < D.r := by
  obtain ⟨F,_⟩ := has_frame h
  intro D mem
  have a := Continuation.positive (F.walk w) (F.proj D) (List.mem_map_of_mem mem)
  rwa [F.proj_r,lt_div_iff₀ F.pos,zero_mul] at a

theorem reach (h : AffineIndependent ℝ ![A,B,C]) (n : ℕ) :
    ∃ l, l.length = n ∧ Greedy A B C l := by
  induction n with
  | zero => exact ⟨[],rfl,.empty⟩
  | succ n ih =>
    obtain ⟨s,e,w⟩ := ih
    obtain ⟨D,b⟩ := next h w
    exact ⟨D::s,by simp [e],.step w b⟩

end MelissenBridge.Unbounded

namespace IndexedPacking
open MelissenBridge MelissenBridge.PlaneProblem
variable {A B C : Point} {n : ℕ} {c : Fin n → Point} {r : Fin n → ℝ}

theorem all_positive (h : AffineIndependent ℝ ![A,B,C]) (w : Rule A B C c r) (i : Fin n) :
    0 < r i := by
  apply Unbounded.positive h ((indexed_equivalence c r).mp w) ⟨c i,r i⟩
  rw [List.mem_reverse,chronological,List.mem_ofFn]
  exact ⟨i,rfl⟩

theorem all_reachable : AlwaysReachable := by
  intro A B C h n
  obtain ⟨l,len,w⟩ := Unbounded.reach h n
  subst n
  have a : ∃ (d : Fin l.reverse.length → Point) (s : Fin l.reverse.length → ℝ),
      Rule A B C d s ∧ ∀ i, 0 < s i := by
    let d := fun i => (l.reverse.get i).centre
    let s := fun i => (l.reverse.get i).r
    have e : chronological d s = l.reverse := List.ofFn_get _
    have ok : Rule A B C d s := (indexed_equivalence d s).mpr (by rwa [e,List.reverse_reverse])
    exact ⟨d,s,ok,all_positive h ok⟩
  rwa [List.length_reverse] at a

theorem all_continue : AlwaysContinue := by
  intro A B C h n c r w
  have run := (indexed_equivalence c r).mp w
  obtain ⟨D,b⟩ := Unbounded.next h run
  let d := Fin.snoc (α:=fun _ : Fin (n+1) => Point) c D.centre
  let s := Fin.snoc (α:=fun _ : Fin (n+1) => ℝ) r D.r
  have eq : chronological d s = chronological c r ++ [D] := by
    rw [chronological,List.ofFn_succ']
    simp [chronological,d,s]
  have ok : Rule A B C d s := by
    rw [indexed_equivalence,eq,List.reverse_append,List.reverse_singleton,List.singleton_append]
    exact run.step b
  exact ⟨d,s,ok,all_positive h ok,fun i => by simp [d,s]⟩

end IndexedPacking
