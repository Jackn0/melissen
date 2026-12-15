import T.ThirteenChoices
import T.Continuation
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further

namespace FiniteRule
variable {T : Triangle} {s : List Disc} {l : List Ticket} {D : Disc} {x : Ticket}

def tier (i : Fin 3) (j : ℕ) : List Ticket :=
  [.stem i j,.wing i j false false,.wing i j true false,
    .wing i j false true,.wing i j true true]

def menu : List Ticket :=
  .root :: ([0,1,2] : List (Fin 3)).flatMap fun i =>
    (List.range 12).flatMap (tier i)

lemma length : menu.length = 181 := by decide +kernel

lemma on_menu {i : Fin 3} {j : ℕ} (h : j < 12) (m : x ∈ tier i j) : x ∈ menu :=
  List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨i,by fin_cases i <;> decide,
    List.mem_flatMap.mpr ⟨j,List.mem_range.mpr h,m⟩⟩)

def column (i : Fin 3) : List Ticket := .root :: (List.range 12).map (Ticket.stem i)

lemma fresh (h : l.length < 13) (i : Fin 3) :
    ∃ y ∈ column i, y ∉ l := by
  have nd : (column i).Nodup :=
    List.nodup_cons.mpr ⟨by simp,List.nodup_range.map (by intro j k e;exact (Ticket.stem.inj e).2)⟩
  by_contra! none
  have a := nd.length_le_of_subset (show column i ⊆ l from fun {y} => none y)
  have b : (column i).length = 13 := by simp [column]
  omega

lemma marked {i : Fin 3} (h : x ∈ column i) :
    x ∈ menu ∧ T.t i^24 ≤ (disk T x).r := by
  rcases List.mem_cons.mp h with rfl|h
  · exact ⟨List.mem_cons_self ..,pow_le_one₀ (T.pos i).le (T.lt_one i).le⟩
  obtain ⟨j,t,rfl⟩ := List.mem_map.mp h
  have b := List.mem_range.mp t
  refine ⟨on_menu (i:=i) b (List.mem_cons_self ..),?_⟩
  rw [disk,chainDisc_r]
  exact pow_le_pow_of_le_one (T.pos i).le (T.lt_one i).le (by omega)

lemma smaller (m : x ∉ menu) (T : Triangle) :
    ∃ i, (disk T x).r < T.t i^24 := by
  cases x with
  | root => exact (m (List.mem_cons_self ..)).elim
  | stem i j =>
    have a : 12 ≤ j := by
      by_contra! k
      exact m (on_menu (i:=i) k (List.mem_cons_self ..))
    refine ⟨i,?_⟩
    rw [disk,chainDisc_r]
    apply lt_of_le_of_lt (pow_le_pow_of_le_one (T.pos i).le (T.lt_one i).le
      (show 25 ≤ 2*(j+1) by omega))
    rw [pow_succ]
    exact mul_lt_of_lt_one_right (pow_pos (T.pos i) _) (T.lt_one i)
  | wing i j b c =>
    have a : 12 ≤ j := by
      by_contra! k
      exact m (on_menu (i:=i) k (by cases b <;> cases c <;> simp [tier]))
    have u := valid T i j c
    have d := pow_lt_one₀ u.q.le (u.lt.trans u.l) (by decide : (2:ℕ) ≠ 0)
    change ∃ l, T.t i^(2*j)*size (T.t i) c^2 < T.t l^24
    exact ⟨i,(mul_lt_of_lt_one_right (pow_pos (T.pos i) _) d).trans_le
      (pow_le_pow_of_le_one (T.pos i).le (T.lt_one i).le (by omega))⟩

lemma forced (h : l.length < 13) (m : Largest T (l.map (disk T)) (disk T x)) : x ∈ menu := by
  by_contra un
  obtain ⟨i,g⟩ := smaller un T
  obtain ⟨y,b,f⟩ := fresh h i
  exact g.not_ge ((marked b).2.trans (m.2 _ (available T f)))

end FiniteRule
end MelissenBridge.Series
