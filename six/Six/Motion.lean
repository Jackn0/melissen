import Six.Coefficients
namespace MelissenBridge.Cells
open Malfatti Triangle Reverse Graphs

def touches (r : Rect) (t : Tile) (k : Fin 3) : Bool :=
  if k = 0 then touchBase t
  else if k = 1 then
    certify false (polar grid r.l r.h) t.a t.b &&
    certify false (polar grid r.l r.h) t.c t.d
  else
    certify true (polar grid r.d r.e) t.a t.c &&
    certify true (polar grid r.d r.e) t.b t.d

variable {r : Rect} {T : Triangle} {u v : ℝ} {t : Tile} {k : Fin 3}
    {G : Graph} {l : List Tile}

structure Param (T : Triangle) (r : Rect) (u v : ℝ) : Prop where
  hu : UnitI u
  hv : UnitI v
  horizontal : X T = mix u r.l r.h
  vertical : Y T = mix v r.d r.e

theorem parameters (h : Here r T) : ∃ u v, Param T r u v := by
  obtain ⟨u,hu,eu⟩ := split_exists h.1 h.2.1
  obtain ⟨v,hv,ev⟩ := split_exists h.2.2.1 h.2.2.2
  exact ⟨u,v,hu,hv,eu,ev⟩

lemma one_wall (p : Param T r u v) {a b : Pixel}
    (ok : certify false (polar grid r.l r.h) a b = true) :
    Reach T (blend u (read a) (read b)) 1 := by
  have h := certified_wall (x:=T.t 2) p.hu p.horizontal ok
  simpa only [Reach,normal_one,Disc.centre,dot,sign,ite_false,Bool.false_eq_true,one_mul] using h

lemma two_wall (p : Param T r u v) {a b : Pixel}
    (ok : certify true (polar grid r.d r.e) a b = true) :
    Reach T (blend v (read a) (read b)) 2 := by
  have h := certified_wall (x:=T.t 1) p.hv p.vertical ok
  simpa only [Reach,normal_two,Disc.centre,dot,sign,ite_true,neg_one_mul] using h

theorem touches_sound (p : Param T r u v) (ok : touches r t k = true) :
    Reach T (render u v t) k := by
  fin_cases k
  · exact touchBase_sound p.hu p.hv ok
  · have e : (certify false (polar grid r.l r.h) t.a t.b &&
            certify false (polar grid r.l r.h) t.c t.d) = true := ok
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp e
    exact mix_reach p.hv (one_wall p a) (one_wall p b)
  · have e : (certify true (polar grid r.d r.e) t.a t.c &&
            certify true (polar grid r.d r.e) t.b t.d) = true := ok
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp e
    rw [render,swap]
    exact mix_reach p.hu (two_wall p a) (two_wall p b)

def tile (l : List Tile) (i : ℕ) := l[i-3]?.getD zeroT

lemma at_tile (u v : ℝ) (l : List Tile) (i : ℕ) (ge : 3 ≤ i) (lt : i < l.length+3) :
    ball (l.map (render u v)) i = render u v (tile l i) := by
  have h : i-3 < l.length := by omega
  simp [ball,tile,List.getElem?_eq_getElem h]

def edge (r : Rect) (l : List Tile) (e : ℕ × ℕ) : Bool :=
  decide (3 ≤ e.2 ∧ e.2 < l.length+3) &&
  if e.1 < 3 then touches r (tile l e.2) (Fin.ofNat 3 e.1)
  else decide (e.1 < l.length+3) && overlap (tile l e.1) (tile l e.2)

theorem valid (p : Param T r u v) (ok : G.all (edge r l) = true) :
    fits T (l.map (render u v)) G := by
  intro a b mem
  have h := List.all_eq_true.mp ok _ mem
  simp only [edge,Bool.and_eq_true,decide_eq_true_eq] at h
  rw [contact,at_tile u v l b h.1.1 h.1.2]
  have g := h.2
  split
  next low =>
    simp only [low,↓reduceIte] at g
    exact touches_sound p g
  next hi =>
    simp only [hi,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] at g
    rw [at_tile u v l a (le_of_not_gt hi) g.1]
    exact overlap_sound p.hu p.hv g.2

end MelissenBridge.Cells
