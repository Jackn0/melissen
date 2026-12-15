import T.Close

namespace MelissenBridge.Polygon
open Sweep Coding Malfatti
variable {n : ℕ}

inductive Site (n : ℕ)
  | first
  | last
  | disk (i : Fin n)

open Site

def edge : Site n → Site n → Slot n
  | disk i, disk j => pair i j
  | first, disk i | disk i, first => wall i 2
  | last, disk i | disk i, last => wall i 1
  | _,_ => none

lemma symmetric (a b : Site n) : edge a b = edge b a := by
  cases a <;> cases b <;> first | rfl | exact pair_comm _ _

lemma between (p q : Row n) :
    link p.getLast? q.head? ∈ path none (p++q) := by
  suffices h : ∀ v, link (p.getLast?.or v) q.head? ∈ path v (p++q) by simpa using h none
  induction p with
  | nil => intro v;cases q <;> simp [path]
  | cons j p ih =>
    intro v
    have eq : (j::p).getLast?.or v = p.getLast?.or (some j) := by
      rw [show (j::p) = [j]++p by rfl,List.getLast?_append]
      cases p.getLast? <;> rfl
    rw [eq,List.cons_append,path]
    exact List.mem_cons_of_mem _ (ih (some j))

lemma boundary (p q : Row n) :
    edge (tailAt first (p.map disk)) (headAt last (q.map disk)) =
      link p.getLast? q.head? := by
  rw [tailAt,headAt,List.getLast?_map,List.head?_map]
  cases p.getLast? <;> cases q.head? <;> rfl

lemma edge_in (p : Row n) (i : Fin n) :
    edge (tailAt first (p.map disk)) (disk i) = link p.getLast? (some i) := by
  rw [tailAt,List.getLast?_map]
  cases p.getLast? <;> rfl

lemma edge_out (q : Row n) (i : Fin n) :
    edge (disk i) (headAt last (q.map disk)) = link (some i) q.head? := by
  rw [headAt,List.head?_map]
  cases q.head? <;> rfl

theorem normalize {s l : Row n} {w : List (Slot n)} (script : Script s w l)
    (nd : w.Nodup) (avoid : ∀ e ∈ path none s, e ∉ w) :
    Region edge first last (s.map disk) ↑(l.map disk) ↑w := by
  induction script with
  | finish => exact .empty
  | @add p q l i w _ ih =>
    have d := List.nodup_append.mp nd
    have h := ih d.2.1 (by
      intro e mem em
      rcases add_path _ _ _ _ mem with h|h
      · exact avoid _ h (List.mem_append_right _ em)
      · exact d.2.2 e h e em rfl)
    rw [List.map_append,List.map_cons] at h
    have nd' : ({edge (tailAt first (p.map disk)) (disk i)}+
        ({edge (disk i) (headAt last (q.map disk))}+(w : Multiset _))).Nodup := by
      rw [edge_in,edge_out,Multiset.singleton_add,Multiset.singleton_add]
      exact Multiset.coe_nodup.mpr nd
    have old : edge (tailAt first (p.map disk)) (headAt last (q.map disk)) ∉ (w : Multiset _) := by
      rw [boundary,Multiset.mem_coe]
      exact fun mem => avoid _ (between _ _) (List.mem_append_right _ mem)
    have r := (rules symmetric (w.length+1)).2 (p:=p.map disk) (q:=q.map disk) h
      (by simp) nd' old
    rw [edge_in,edge_out,Multiset.singleton_add,Multiset.singleton_add,Multiset.singleton_add] at r
    rw [List.map_append]
    exact r
  | @drop p q l i w _ ih =>
    have d := List.nodup_append.mp nd
    have h := ih d.2.1 (by
      intro e mem em
      rcases drop_path p q i _ mem with h|h
      · exact avoid _ h (List.mem_append_right _ em)
      · exact d.2.2 e h e em rfl)
    rw [List.map_append] at h
    have r := expose h (disk i)
    rw [boundary,Multiset.singleton_add] at r
    rw [List.map_append,List.map_cons]
    exact r

variable {T : Triangle} {P : Packing T n}

/-- No counting theorem or topological completeness assumption. The
canonical polygon grammar covers every positive optimum for every n. -/
theorem canonical (opt : P.RigidOptimal) :
    ∃ s l : Row n, ∃ w : List (Slot n),
      (s++l).Nodup ∧ (∀ i, i ∈ s++l) ∧
      (initial s ++ w).Nodup ∧ edges P = (initial s ++ w).toFinset ∧
      Region edge first last (s.map disk) ↑(l.map disk) ↑w := by
  obtain ⟨s,w,nds,t,ndw,eq⟩ := exact_trace opt
  obtain ⟨l,sc,ndl,mem⟩ := script t
  have e : ∀ i, i ∈ l ↔ i ∉ s := by
    intro i
    rw [← List.mem_toFinset,← mem]
    simp
  have nd : (s++l).Nodup := by
    exact nds.append ndl (List.disjoint_left.mpr fun {i} hi hl => (e i).mp hl hi)
  have d := List.nodup_append.mp ndw
  exact ⟨s,l,w,nd,fun i => by simp only [List.mem_append,e];tauto,ndw,eq,
    normalize sc d.2.1 (fun a h m => d.2.2 a (List.mem_append_right _ h) a m rfl)⟩

end MelissenBridge.Polygon
