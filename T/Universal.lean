import T.EqualRadii
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further Graphs
variable {T : Triangle} {s : List Disc} {l : List Ticket} {D : Disc} {n : ℕ} {B : ℝ}

lemma basic_value (T : Triangle) (x : Mark) :
    (disk T (lift x)).r = (place T x).r := by
  cases x with
  | root => rfl
  | stem i j => rw [lift,disk,stem_place]
  | aux i j b =>
    simp only [lift,disk,rad,place,pad,scale_r,extra_r,← pow_mul,size,Bool.false_eq_true,
      ite_false,w]

theorem Pays.basic (h : Pays T n B) : Paid T n B := by
  intro l len nd _
  have a := h (l.map lift) (by simpa) (nd.map lift_injective)
  have e : value T (l.map lift) = price T l := by
    simp only [value,price,area,List.map_map]
    congr 2
    funext x
    simp only [Function.comp_apply,basic_value]
  rwa [e] at a

lemma realised (T : Triangle) (nd : l.Nodup)
    (len : l.length = n) : ∃ P : Packing T n, P.area = value T l := by
  subst n
  have vp (i : Fin l.length) := disk_valid T (l.get i)
  let P : Packing T l.length :=
    { disc := disk T ∘ l.get
      radius_nonneg := fun i => (vp i).1.le
      inside := fun i => (vp i).2
      noOverlap := fun _ _ ne => clear_all T (nd.get_inj_iff.ne.mpr ne) }
  refine ⟨P,?_⟩
  have h := List.map_ofFn (f:=l.get) (g:=(fun d : Disc => d.r^2) ∘ disk T)
  rw [List.ofFn_get] at h
  rw [value,area,List.map_map,h,List.sum_ofFn]
  rfl

def Universal (n : ℕ) : Prop :=
  ∀ {U : Triangle} {B : ℝ}, Cells.Sorted U → Pays U n B →
    ∀ P : Packing U n, P.RigidOptimal → P.area ≤ B

theorem from_basic (b : Bound n) : Universal n :=
  fun o h => b o h.basic

theorem advance {k : ℕ} (len : s.length = k) (won : Wins T s)
    (best : Largest T s D) (bound : Universal (k+1)) (w : Walk T s) (le : k ≤ 13) :
    Wins T (D::s) := by
  have p := pays (w.step best) (by simp;omega)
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


theorem progress (hi : n ≤ 13)
    (prev : Stage n) (b : Universal (n+1)) : Stage (n+1) := by
  intro T s w len
  cases w with
  | start => contradiction
  | @step s D w best =>
    have e : s.length = n := by simpa using len
    intro k lk
    exact advance e (prev w e) best b w hi lk

end MelissenBridge.Series
