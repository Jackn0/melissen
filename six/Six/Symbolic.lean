import Six.Marks
namespace MelissenBridge.Model
open Malfatti Triangle Graphs Six

def stems (i : Fin 3) (k : ℕ) := (List.range k).map (Mark.stem i)
def trunk (m : Counts) :=
  Mark.root :: (stems 0 (m 0) ++ stems 1 (m 1) ++ stems 2 (m 2))

def isAux : Mark → Bool
  | .aux .. => true
  | _ => false

noncomputable def price (T : Triangle) (l : List Mark) : ℝ :=
  area (l.map (place T))

lemma price_cons (T : Triangle) (x : Mark) (l : List Mark) :
    price T (x::l) = price T l + (place T x).r ^ 2 := by simp [price]

lemma price_append (T : Triangle) (l r : List Mark) :
    price T (l++r) = price T l + price T r := by simp [price,Six.area]

lemma stem_price (T : Triangle) (i : Fin 3) (k : ℕ) :
    price T (stems i k) = score T i k := by
  induction k with
  | zero => simp [price,stems,Six.area,score]
  | succ k ih =>
    have h : stems i (k+1) = stems i k ++ [.stem i k] := by simp [stems,List.range_succ]
    rw [h,price_append,ih,stepScore,price_cons]
    have z : price T [] = 0 := rfl
    rw [z,zero_add,place,node_cost]

lemma trunk_len (m : Counts) : (trunk m).length = (∑ j, m j) + 1 := by
  simp [trunk,stems,Fin.sum_univ_three,add_assoc]

lemma trunk_price (T : Triangle) (m : Counts) : price T (trunk m) = chainArea T m := by
  change _ = 1 + ∑ i, score T i (m i)
  simp only [trunk,price_cons,price_append,stem_price,place,incircle,Fin.sum_univ_three]
  ring

lemma aux_price (T : Triangle) {l : List Mark} (h : ∀ x ∈ l, isAux x = true) :
    price T l ≤ (l.length : ℝ) * gapR T ^ 2 := by
  induction l with
  | nil => simp [price,Six.area]
  | cons x l ih =>
    rw [List.forall_mem_cons] at h
    rw [price_cons,List.length_cons,Nat.cast_add,Nat.cast_one,add_mul,one_mul]
    apply add_le_add (ih h.2)
    have ok := h.1
    cases x with
    | aux => exact pad_cost _ _ _ _
    | _ => contradiction

structure Plan where
  a : ℕ
  b : ℕ
  c : ℕ
  labels : List Mark

def Plan.counts (p : Plan) : Counts := ![p.a,p.b,p.c]

def planOK (n : ℕ) (G : Graph) (p : Plan) : Bool :=
  (p.labels.length == n) &&
  p.labels.isPerm (trunk p.counts ++ p.labels.filter isAux) &&
  G.all (edgeOK p.labels)

theorem planned (T : Triangle) {n : ℕ} {G : Graph} {p : Plan} (size : n ≤ 6)
    (ok : planOK n G p = true) : Solved n T (goal T n) G := by
  simp only [planOK,Bool.and_eq_true,beq_iff_eq,List.isPerm_iff] at ok
  obtain ⟨⟨len,perm⟩,valid⟩ := ok
  have total := perm.length_eq
  rw [List.length_append,trunk_len,len] at total
  have ne : p.labels ≠ [] := by intro h; rw [h] at len; simp at len; omega
  refine ⟨_,by simpa using len,?_,edges_valid T ne valid⟩
  have same : price T p.labels = price T (trunk p.counts ++ p.labels.filter isAux) :=
    ((perm.map (place T)).map (fun D : Disc => D.r^2)).sum_eq
  rw [price_append,trunk_price] at same
  have h := allowance T p.counts (p.labels.filter isAux).length (by omega)
  rw [← total] at h
  have h' := aux_price T (l := p.labels.filter isAux) (by simp)
  exact (le_of_eq same).trans ((add_le_add_right h' _).trans h)

end MelissenBridge.Model
