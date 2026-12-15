import T.Cached
namespace MelissenBridge.Cached
open Malfatti Model Further Cells Graphs Accel

variable {v : Quote} {r : Rect} {n w : ℕ} {j : Jet}

lemma same_eq {p q : Coef} (h : Cached.same p q = true) : p = q := by
  cases p;cases q;simp only [Cached.same,Nat.beq_eq,Bool.and_eq_true] at h;grind

lemma here_eq {r s : Rect} (h : here r s = true) : r = s := by
  cases r;cases s;simp only [here,Nat.beq_eq,Bool.and_eq_true] at h;grind

lemma last (l : List Tile) (t : Tile) (g : Tile → Pixel) :
    sumSq g (l++[t]) = sumSq g l + (g t).r^2 := by
  induction l <;> simp_all [sumSq,Nat.add_assoc]

lemma step_energy {u : ℕ} (g : Tile → Pixel)
    (e : ∀ i, (g (atTile w (i+3))).r = digit w i u) :
    sumSq g (Accel.pack n w) = energy w u n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold Accel.pack at *
    rw [List.range_succ,List.map_append,List.map_singleton,last,ih,e,energy]
    rfl

lemma peel (w i u : ℕ) :
    digit w i u = (Accel.pixel (Nat.shiftRight (Nat.shiftRight w (Nat.mul 384 i)) u)).r := by
  change (w >>> (384*i+u)) % 4294967296 = ((w >>> (384*i)) >>> u) % 4294967296
  simp [Nat.shiftRight_eq_div_pow,pow_add,Nat.div_div_eq_div_mul]

lemma priced {x y a b : ℕ} (e : a ≤ b) (p : Cells.below j b x y = true) :
    Cells.below j a x y = true := by
  simp only [Cells.below,decide_eq_true_eq] at *
  exact le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ e) _) p

lemma costs (f : fees v = true) (h : budget v w = true) :
    corners v.r (Rich.jet v.r v.q) (Accel.pack v.n w) = true := by
  have key (i : ℕ) : Nat.mul 384 (Nat.sub (i+3) 3) = Nat.mul 384 i := by
    change 384*(i+3-3) = 384*i;omega
  have a : sumSq Tile.a (Accel.pack v.n w) = energy w 0 v.n := by
    apply step_energy
    intro i
    rw [peel,atTile,key]
    change (Accel.pixel (w >>> (384*i))).r = (Accel.pixel ((w >>> (384*i)) >>> 0)).r
    simp
  have b : sumSq Tile.b (Accel.pack v.n w) = energy w 96 v.n := by
    apply step_energy
    intro i
    rw [peel,atTile,key];rfl
  have c : sumSq Tile.c (Accel.pack v.n w) = energy w 192 v.n := by
    apply step_energy
    intro i
    rw [peel,atTile,key];rfl
  have d : sumSq Tile.d (Accel.pack v.n w) = energy w 288 v.n := by
    apply step_energy
    intro i
    rw [peel,atTile,key];rfl
  rw [corners,a,b,c,d]
  simp only [fees,budget,Bool.and_eq_true,Nat.ble_eq] at f h ⊢
  obtain ⟨⟨⟨⟨s,u⟩,t⟩,l⟩,r⟩ := f
  obtain ⟨⟨⟨i,k⟩,m⟩,z⟩ := h
  exact ⟨⟨⟨⟨s,priced i u⟩,priced k t⟩,priced m l⟩,priced z r⟩

end MelissenBridge.Cached
