import T.Universal
import T.Choice
import T.Bills

namespace MelissenBridge.Series
open Malfatti Six Model Graphs Further
variable {T : Triangle} {n : ℕ} {B : ℝ} {l : List Mark} {g : Graph}

lemma distinct {s : List Disc} (w : Walk T s) : s.Nodup := by
  induction w with
  | start => simp
  | @step s D prev best ih =>
    rw [List.nodup_cons]
    refine ⟨fun m => ?_,ih⟩
    have p := Continuation.positive prev D m
    have d := best.1.2.2 D m
    unfold Disc.NoOverlap at d
    linarith only [d,sq_pos_of_pos p]

/-- Up to step nine a bound on the basic list also pays arbitrary
different extended labels. This does not require global optimality. -/
lemma upgraded (pay : Paid T n B) (lo : 1 ≤ n) (hi : n ≤ 9) : Pays T n B := by
  obtain ⟨s,len,w⟩ := Continuation.exists_length T n
  have u := pays w (by omega)
  rw [len] at u
  obtain ⟨a,good,_,rfl⟩ := listed_nine w (by omega) (by omega)
  have nd : a.Nodup := List.Nodup.of_map (place T) (distinct w)
  have bound := pay a (by simpa using len) nd good
  exact fun b h k => (u b h k).trans bound

lemma money (h : Pays T n B) (len : l.length = n) (nd : l.Nodup) :
    price T l ≤ B := by
  have a := h (l.map lift) (by simpa) (nd.map lift_injective)
  have e : value T (l.map lift) = price T l := by
    simp only [value,price,area,List.map_map]
    congr 2
    funext x
    simp only [Function.comp_apply,basic_value]
  rwa [e] at a

def direct (n : ℕ) (g : Graph) (l : List Mark) : Bool :=
  (l.length == n) && decide l.Nodup && g.all (edgeOK l)

theorem by_list (h : Pays T n B) (pos : 0 < n) (ok : direct n g l = true) :
    (Book.single g).done (Solved n T B) := by
  simp only [direct,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  obtain ⟨⟨len,nd⟩,valid⟩ := ok
  exact ⟨l.map (place T),by simp [len],money h len nd,edges_valid T
    (List.ne_nil_of_length_pos (by omega)) valid⟩

theorem by_nine (pay : Paid T 9 B) (ok : direct 9 g l = true) :
    (Book.single g).done (Solved 9 T B) :=
  by_list (upgraded pay (by decide) le_rfl) (by decide) ok

end MelissenBridge.Series
