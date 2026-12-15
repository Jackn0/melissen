import T.Arbitrary
import T.Induction

namespace MelissenBridge.Further
open Malfatti Statement Six PlaneProblem Real
variable {A B C : Plane} {n : ℕ}

def Stage (n : ℕ) : Prop := ∀ {T : Triangle} {s : List Disc},
  Walk T s → s.length = n → Wins T s

lemma congruent {T U : Triangle} (e : T.t = U.t) : T = U := by
  cases T;cases U;simp_all

theorem greatest (ok : Stage n) (h : AffineIndependent ℝ ![A,B,C])
    {l : List PlaneProblem.Circle} (w : Greedy A B C l) (len : l.length = n) :
    IsGreatest (areas A B C n) (total l) := by
  refine ⟨len ▸ w.mem,?_⟩
  obtain ⟨F,e⟩ := has_frame h
  obtain ⟨T,eq,move⟩ := area_set A B C h n
  have t := congruent (eq.trans F.shape_eq.symm)
  subst T
  intro x hx
  obtain ⟨P,rfl⟩ := (move _).mp hx
  rw [F.sum_scale,e]
  have len' : (l.map F.proj).length = n := by simp [len]
  exact mul_le_mul_of_nonneg_left (ok (F.walk w) len' len' P) (by positivity)

theorem transfer (ok : Stage n) (h : AffineIndependent ℝ ![A,B,C]) :
    IndexedPacking.Claim A B C n := by
  obtain ⟨c,r,w,_⟩ := IndexedPacking.all_reachable _ _ _ h n
  refine ⟨⟨c,r,w⟩,?_⟩
  rintro d s run a b ⟨nn,inc,sep⟩
  rw [← IndexedPacking.indexed_total d s]
  have gr := (IndexedPacking.indexed_equivalence d s).mp run
  exact (greatest ok h gr (by simp [IndexedPacking.chronological])).2 ⟨a,b,nn,inc,sep,rfl⟩

theorem through_succ (prev : IndexedPacking.Through n) (ok : Stage (n+1)) :
    IndexedPacking.Through (n+1) := by
  intro A B C h k low high
  rcases Nat.eq_or_lt_of_le high with rfl|lt
  · exact transfer ok h
  · exact prev A B C h k low (by omega)

theorem harness (b : Bound 7) : IndexedPacking.Through 7 := by
  apply through_succ (n:=6) IndexedPacking.checked
  intro T s w e k hk
  exact seven_if b w e hk

end MelissenBridge.Further
