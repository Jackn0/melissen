import T.FourPixels
import T.CrossTerms
import T.Savings
namespace MelissenBridge.Simd
open Malfatti Model Further Cells Graphs Accel Cached

set_option maxHeartbeats 9500000 in
set_option maxRecDepth 6000 in
lemma batch (a b : Tile) :
    coalesce (combine a Pixel.r) (combine b Pixel.r) (combine a Pixel.x) (combine b Pixel.x)
      (combine a Pixel.y) (combine b Pixel.y) = Simd.compare (layout a b) := by
  have add (x y : ℕ) : Nat.add x y = x+y := rfl
  have mul (x y : ℕ) : Nat.mul x y = x*y := rfl
  unfold coalesce Simd.compare
  congr 3
  all_goals
    simp only [layout,cost,mix2,cross,pack9,paste,append,plus,combine,quad,add,mul]
    ring

lemma regular (w i : ℕ) :
    Lanes.Small (atTile w i).a ∧ Lanes.Small (atTile w i).b ∧
    Lanes.Small (atTile w i).c ∧ Lanes.Small (atTile w i).d := by
  let d := Nat.shiftRight w (Nat.mul 384 (Nat.sub i 3))
  exact ⟨Lanes.bounds d,Lanes.bounds (Nat.shiftRight d 96),
      Lanes.bounds (Nat.shiftRight d 192),Lanes.bounds (Nat.shiftRight d 288)⟩

lemma edge_valid {v : Quote} {w : ℕ} {e : ℕ × ℕ} (ok : Simd.edge v w e = true) :
    Cached.edge v w e = true := by
  simp only [Simd.edge,Cached.edge] at ok ⊢
  split
  next a => rwa [ite_eq_left a] at ok
  next a =>
    obtain ⟨ar,ax,ay⟩ := pieces w e.1
    obtain ⟨br,bx,by'⟩ := pieces w e.2
    rw [ite_eq_right a,ar,ax,ay,br,bx,by',batch] at ok
    obtain ⟨h,i,j,k⟩ := regular w e.1
    obtain ⟨l,m,n,o⟩ := regular w e.2
    exact compare_cost _ _ h i j k l m n o ok

variable {T : Triangle} {B : ℝ} {r : Rect} {n : ℕ} {g : Graph}

theorem same {p : Proof} (ok : Simd.verify n g r p = true) :
    Cached.verify n g r p = true := by
  induction p generalizing r with
  | empty => exact ok
  | leaf q w => exact ok
  | ready b w =>
    simp only [Simd.verify,Cached.verify,Bool.and_eq_true] at ok ⊢
    exact ⟨ok.1,List.all_eq_true.mpr fun _ h => edge_valid (List.all_eq_true.mp ok.2 _ h)⟩
  | wide a b ha hb =>
    simp only [Simd.verify,Cached.verify,Bool.and_eq_true] at ok ⊢
    exact ⟨ha ok.1,hb ok.2⟩
  | high a b ha hb =>
    simp only [Simd.verify,Cached.verify,Bool.and_eq_true] at ok ⊢
    exact ⟨ha ok.1,hb ok.2⟩

theorem entry {p : Proof} (pay : Paid T n B) (o : Sorted T) (ok : Simd.verified n g p = true) :
    (Book.single g).done (Solved n T B) := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
  exact Cached.entry (c:=p) pay o (Bool.and_eq_true_iff.mpr ⟨a,Simd.same b⟩)
end MelissenBridge.Simd
