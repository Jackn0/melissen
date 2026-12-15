import T.Reserve

namespace MelissenBridge.Further
open Malfatti Triangle Six Model Graphs
variable {T : Triangle} {n : ℕ} {B : ℝ} {x y : Mark} {l : List Mark}

lemma stems_unique (i : Fin 3) (k : ℕ) : (stems i k).Nodup :=
  List.nodup_range.map (by intro a b e;exact (Mark.stem.inj e).2)

lemma trunk_unique (m : Counts) : (trunk m).Nodup := by
  rw [trunk,List.nodup_cons,List.nodup_append,List.nodup_append]
  refine ⟨?_,⟨stems_unique _ _,stems_unique _ _,?_⟩,stems_unique _ _,?_⟩
  · simp [stems]
  · simp [stems]
  · simp [stems]
    rintro _ (⟨j,_,rfl⟩|⟨j,_,rfl⟩) <;> simp

lemma trunk_basic (m : Counts) : (trunk m).all basic = true := by
  simp [trunk,stems,List.all_eq_true,basic]

lemma no_pad (m : Counts) (i : Fin 3) (j : ℕ) (b : Bool) :
    .aux i j b ∉ trunk m := by simp [trunk,stems]

theorem Paid.funded (h : Paid T n B) : Funded T n B := by
  intro q total k
  obtain ⟨a,pk⟩ := peak_exists T
  let m := Cells.counts q
  have len : (trunk m).length + q.k = n := by
    rw [trunk_len,Fin.sum_univ_three]
    simp [m,Cells.counts]
    omega
  have score_eq : price T (trunk m) =
      1 + (score T 0 q.c + score T 1 q.b + score T 2 q.a) := by
    rw [trunk_price]
    change (1 + ∑ i, score T i (m i)) = _
    simp [Fin.sum_univ_three,m,Cells.counts]
  have nd := trunk_unique m
  have valid := trunk_basic m
  have rad (b : Bool) : (place T (.aux a 0 b)).r = gapR T := by
    rw [extra_place,extra_r,peak_val pk]
  have cases : q.k = 0 ∨ q.k = 1 ∨ q.k = 2 := by omega
  rcases cases with z|z|z
  · simpa [z,score_eq] using h (trunk m) (by omega) nd valid
  · have u := h (.aux a 0 false :: trunk m) (by simp;omega)
      (List.nodup_cons.mpr ⟨no_pad _ _ _ _,nd⟩) (by simp only [List.all_cons,valid];rfl)
    simpa [price_cons,score_eq,rad,z] using u
  · have u := h (.aux a 0 true :: .aux a 0 false :: trunk m) (by simp;omega)
      (by simp [no_pad,nd]) (by simp only [List.all_cons,valid];rfl)
    rw [price_cons,price_cons,score_eq,rad,rad] at u
    rw [z]
    push_cast
    linarith

def turn (σ : Equiv.Perm (Fin 3)) : Mark → Mark
  | .root => .root
  | .stem i j => .stem (σ i) j
  | .aux i j b => .aux (σ i) j b

theorem Paid.reorder (h : Paid T n B) (σ : Equiv.Perm (Fin 3)) :
    Paid (Reorder.shape T σ) n B := by
  intro l len nd ok
  have inj : Function.Injective (turn σ) := by
    apply Function.LeftInverse.injective (g:=turn σ.symm)
    intro x;cases x <;> simp [turn]
  have valid : (l.map (turn σ)).all basic = true := by
    rw [List.all_eq_true]
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    have b := List.all_eq_true.mp ok a ha
    cases a <;> exact b
  have u := h (l.map (turn σ)) (by simpa) (nd.map inj) valid
  have equal : price (Reorder.shape T σ) l = price T (l.map (turn σ)) := by
    simp only [price,area,List.map_map]
    congr 2
    funext x
    cases x with
    | root => rfl
    | stem i j =>
      simp only [Function.comp_apply,turn,stem_place,chainDisc_r,Reorder.shape]
    | aux i j b =>
      simp only [Function.comp_apply,turn,place,pad,scale_r,extra_r,Reorder.shape]
  exact equal.le.trans u

end MelissenBridge.Further
