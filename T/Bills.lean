import T.Accounts
namespace MelissenBridge.Further
open Malfatti Triangle Six Model Graphs

def claims (x y : Mark) : Bool :=
  match x,y with
  | .aux i _ _, .aux a 0 _ => i == a
  | x, y => x == y

def bill : List Mark → List Mark → Bool
  | [], [] => true
  | x::xs, y::ys => claims x y && bill xs ys
  | _,_ => false

def backed (n : ℕ) (g : Graph) (l r : List Mark) : Bool :=
  (r.length == n) && decide r.Nodup && r.all basic && bill l r && g.all (edgeOK l)

lemma claims_valid (T : Triangle) {x y : Mark} (h : claims x y = true) :
    (place T x).r^2 ≤ (place T y).r^2 := by
  unfold claims at h
  split at h
  next i j b a c =>
    rw [beq_iff_eq] at h
    subst a
    rw [extra_place,extra_r,place,pad,scale_r,extra_r]
    have p := (wpos (T.pos i)).le
    apply pow_le_pow_left₀ (mul_nonneg (pow_nonneg (sq_nonneg _) _) p)
    exact mul_le_of_le_one_left p (pow_le_one₀ (sq_nonneg _)
      (pow_le_one₀ (T.pos i).le (T.lt_one i).le))
  next => rw [beq_iff_eq] at h;rw [h]

lemma bill_sound (T : Triangle) {l r : List Mark} (h : bill l r = true) :
    l.length = r.length ∧ price T l ≤ price T r := by
  induction l generalizing r with
  | nil =>
    cases r with
    | nil => exact ⟨rfl,le_rfl⟩
    | cons => contradiction
  | cons x xs ih =>
    cases r with
    | nil => contradiction
    | cons y ys =>
      rw [bill,Bool.and_eq_true] at h
      obtain ⟨len,cost⟩ := ih h.2
      rw [List.length_cons,List.length_cons,len,price_cons,price_cons]
      exact ⟨rfl,add_le_add cost (claims_valid T h.1)⟩

theorem by_marks {n : ℕ} {g : Graph} {T : Triangle} {B : ℝ} {l r : List Mark}
    (pos : 0 < n) (paid : Paid T n B) (ok : backed n g l r = true) :
    (Book.single g).done (Solved n T B) := by
  simp only [backed,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨len,nd⟩,basic'⟩,eq⟩,valid⟩ := ok
  obtain ⟨e,cost⟩ := bill_sound T eq
  refine ⟨l.map (place T),by simp only [List.length_map,e,len],
    cost.trans (paid r len nd basic'),edges_valid T ?_ valid⟩
  exact List.ne_nil_of_length_pos (by omega)

end MelissenBridge.Further
