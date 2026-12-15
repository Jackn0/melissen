import T.Listed
import T.Continuation

namespace MelissenBridge.Further
open Malfatti Six Model Ties
variable {T : Triangle} {s : List Disc} {l : List Mark} {D : Disc}

def Wins (T : Triangle) (s : List Disc) :=
  ∀ {n : ℕ}, s.length = n → ∀ P : Packing T n, P.area ≤ area s

lemma legal_price (T : Triangle) (nd : l.Nodup) (v : l.all basic = true)
    {n : ℕ} (len : l.length = n) : ∃ P : Packing T n, P.area = price T l := by
  subst n
  have vp (i : Fin l.length) := basic_valid T (List.all_eq_true.mp v _ (List.get_mem l i))
  let P : Packing T l.length :=
    { disc := place T ∘ l.get
      radius_nonneg := fun i => (vp i).1.le
      inside := fun i => (vp i).2
      noOverlap := fun i j ne =>
        basic_sep T (List.all_eq_true.mp v _ (List.get_mem l i))
          (List.all_eq_true.mp v _ (List.get_mem l j)) (nd.get_inj_iff.ne.mpr ne) }
  refine ⟨P,?_⟩
  have h := List.map_ofFn (f:=l.get) (g:=(fun d : Disc => d.r^2) ∘ place T)
  rw [List.ofFn_get] at h
  rw [price,area,List.map_map,h,List.sum_ofFn]
  rfl

/-- Remove any unused item from the comparison list. Its remainder
is bounded by optimality of the preceding prefix; the removed item
cannot exceed the true largest remaining disc. -/
theorem extension_pays (won : Wins T s) (rep : Listed T s) (best : Largest T s D) :
    Paid T (D::s).length (area (D::s)) := by
  obtain ⟨a,ha,_,rfl⟩ := rep
  intro l len nd v
  have left : ∃ x ∈ l, x ∉ a := by
    by_contra! no
    have le := nd.length_le_of_subset (show l ⊆ a from fun {x} => no x)
    simp only [List.length_cons,List.length_map] at len
    omega
  obtain ⟨x,mem,fresh⟩ := left
  have vx := List.all_eq_true.mp v x mem
  have top := best.2 _ (unused_free T vx ha fresh)
  have size : (l.erase x).length = (a.map (place T)).length := by
    rw [List.length_erase_of_mem mem,len,List.length_cons];omega
  obtain ⟨P,hP⟩ := legal_price T (nd.erase x)
    (List.all_eq_true.mpr fun y hy => List.all_eq_true.mp v y (List.erase_subset hy)) size
  have rest := won rfl P
  rw [hP] at rest
  have e : price T l = price T (x::l.erase x) :=
    (((List.perm_cons_erase mem).map (place T)).map fun d : Disc => d.r^2).sum_eq
  rw [e,price_cons,area_cons]
  exact add_le_add rest (pow_le_pow_left₀ (basic_valid T vx).1.le top 2)

/-- A statement on positive rigid optima suffices. This version also covers
arbitrary zero radii in the competing family. -/
def Bound (n : ℕ) : Prop :=
  ∀ {U : Triangle} {B : ℝ}, Cells.Sorted U → Paid U n B →
    ∀ P : Packing U n, P.RigidOptimal → P.area ≤ B

theorem advance {k : ℕ} (len : s.length = k) (won : Wins T s) (rep : Listed T s)
    (best : Largest T s D) (bound : Bound (k+1)) : Wins T (D::s) := by
  have p := extension_pays won rep best
  rw [List.length_cons,len] at p
  intro n e
  rw [List.length_cons,len] at e
  subst n
  intro P
  obtain ⟨Q,opt⟩ := Packing.exists_optimal T (k+1)
  refine (opt P).trans ?_
  by_cases pos : ∀ i, 0 < (Q.disc i).r
  · let σ := T.sortPerm
    let U := Reorder.shape T σ
    let P' := Reorder.packing T σ Q
    have o : P'.Optimal := by
      intro S
      let back := Reorder.packing U σ.symm S
      have eq : Reorder.shape U σ.symm = T := by
        cases T
        simp [U,Reorder.shape]
      have b : ∀ V, V = T → ∀ R : Packing V (k+1), R.area ≤ Q.area := by
        intro V h R
        subst V
        exact opt R
      exact b _ eq back
    exact bound (Reorder.sorted _) (p.reorder σ) P' (o.rigidOptimal pos)
  push Not at pos
  obtain ⟨i,hi⟩ := pos
  have zero := hi.antisymm (Q.radius_nonneg i)
  rw [Q.area_erase i,zero,zero_pow (by decide),zero_add,area_cons]
  exact (won len _).trans (le_add_of_nonneg_right (sq_nonneg _))

theorem previous (w : Walk T s) (lo : 1 ≤ s.length) (hi : s.length ≤ 6) : Wins T s := by
  intro n len P
  subst n
  exact all_choices w lo hi P

theorem seven_if (b : Bound 7) (w : Walk T s) (len : s.length = 7) : Wins T s := by
  cases w with
  | start => contradiction
  | @step s D w best =>
    have e : s.length = 6 := by simpa using len
    intro n hn
    exact advance e (previous w (by omega) e.le) (listed_six w (by omega) e.le) best b hn

end MelissenBridge.Further
