import T.Lanes
namespace MelissenBridge.Lanes

def half : ℕ := 170141183460469231731687303715884105728
def Sized (p : ℕ × ℕ) : Prop := p.1 < half ∧ p.2 < half
def plus (p q : ℕ × ℕ) := (p.1+q.1,p.2+q.2)
def paste (p q : ℕ × ℕ) := (append p.1 q.1,append p.2 q.2)
def pack6 (a b c d e f : ℕ × ℕ) :=
  paste a (paste b (paste c (paste d (paste e f))))

def Holds (p : ℕ × ℕ) (m : ℕ) :=
  p.2 ≤ p.1 + m ∧ (p.1+m-p.2) &&& m = m

private lemma shift (x y : ℕ) : (x &&& y) >>> 128 = (x >>> 128) &&& (y >>> 128) := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp [Nat.testBit_shiftRight]

lemma digit {a b x y : ℕ} (la : a < radix) (lb : b < radix)
    (e : append a x &&& append b y = append b y) : b ≤ a ∧ x &&& y = y := by
  have j := congrArg (fun z => z % 2^128) e
  have u : append a x % 2^128 = a := by
    change (a + radix * x) % radix = a
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt la]
  have v : append b y % 2^128 = b := by
    change (b + radix * y) % radix = b
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt lb]
  rw [Nat.and_mod_two_pow,u,v] at j
  have sx : append a x >>> 128 = x := by
    rw [Nat.shiftRight_eq_div_pow]
    change (a+radix*x)/radix = x
    rw [Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt la,zero_add]
  have sy : append b y >>> 128 = y := by
    rw [Nat.shiftRight_eq_div_pow]
    change (b+radix*y)/radix = y
    rw [Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt lb,zero_add]
  have high := congrArg (fun z => z >>> 128) e
  rw [shift,sx,sy] at high
  exact ⟨j.ge.trans (Nat.and_le_left (n:=a) (m:=b)),high⟩

variable {a b c d e f p q : ℕ × ℕ} {m : ℕ}

lemma carry (s : Sized p) (u : q.2 ≤ q.1 + m) :
    (paste p q).2 ≤ (paste p q).1 + append half m := by
  change p.2 + radix*q.2 ≤ p.1 + radix*q.1 + (half + radix*m)
  unfold Sized half at s
  unfold radix half
  omega

lemma peel (s : Sized p) (u : q.2 ≤ q.1 + m) (h : Holds (paste p q) (append half m)) :
    p.2 ≤ p.1 ∧ Holds q m := by
  have t := h.2
  have eq : (paste p q).1 + append half m - (paste p q).2 =
      append (p.1+half-p.2) (q.1+m-q.2) := by
    change p.1 + radix*q.1 + (half+radix*m) - (p.2+radix*q.2) =
      p.1+half-p.2 + radix*(q.1+m-q.2)
    unfold Sized half at s
    unfold radix half
    omega
  rw [eq] at t
  have l : p.1+half-p.2 < radix := by
    unfold Sized half at s
    unfold half radix
    omega
  obtain ⟨a,b⟩ := digit l (by decide : half < radix) t
  exact ⟨by unfold half at a;omega,u,b⟩

lemma last (_s : Sized p) (h : Holds p half) : p.2 ≤ p.1 := by
  have h1 : half ≤ p.1 + half - p.2 := h.2.ge.trans (Nat.and_le_left (n:=p.1+half-p.2) (m:=half))
  unfold half at h1
  omega

theorem unpack (ha : Sized a) (hb : Sized b) (hc : Sized c) (hd : Sized d)
    (he : Sized e) (hf : Sized f) (ok : compare (pack6 a b c d e f) = true) :
    a.2 ≤ a.1 ∧ b.2 ≤ b.1 ∧ c.2 ≤ c.1 ∧ d.2 ≤ d.1 ∧ e.2 ≤ e.1 ∧ f.2 ≤ f.1 := by
  have ff : f.2 ≤ f.1 + half := by have := hf.2;omega
  have ee := carry he ff
  have dd := carry hd ee
  have cc := carry hc dd
  have bb := carry hb cc
  have g : Holds (pack6 a b c d e f) (append half (append half (append half (append half (append half half))))) := by
    rw [compare,Nat.beq_eq] at ok
    exact ⟨carry ha bb,ok⟩
  obtain ⟨a1,u⟩ := peel ha bb g
  obtain ⟨b1,u⟩ := peel hb cc u
  obtain ⟨c1,u⟩ := peel hc dd u
  obtain ⟨d1,u⟩ := peel hd ee u
  obtain ⟨e1,u⟩ := peel he ff u
  exact ⟨a1,b1,c1,d1,e1,last hf u⟩

end MelissenBridge.Lanes
