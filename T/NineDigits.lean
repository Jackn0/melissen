import T.Simd
namespace MelissenBridge.Simd
def radix : ℕ := 79228162514264337593543950336
def append (a b : ℕ) := a+radix*b
def half : ℕ := 39614081257132168796771975168
def Sized (p : ℕ × ℕ) : Prop := p.1 < half ∧ p.2 < half
def plus (p q : ℕ × ℕ) := (p.1+q.1,p.2+q.2)
def paste (p q : ℕ × ℕ) := (append p.1 q.1,append p.2 q.2)
def Holds (p : ℕ × ℕ) (k m : ℕ) :=
  p.2 ≤ p.1 + k ∧ (p.1+k-p.2) &&& m = m

private lemma shift (x y : ℕ) : (x &&& y) >>> 96 = (x >>> 96) &&& (y >>> 96) := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp [Nat.testBit_shiftRight]

lemma digit {a b x y : ℕ} (la : a < radix) (lb : b < radix)
    (e : append a x &&& append b y = append b y) : b ≤ a ∧ x &&& y = y := by
  have j := congrArg (fun z => z % 2^96) e
  have u : append a x % 2^96 = a := by
    change (a + radix * x) % radix = a
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt la]
  have v : append b y % 2^96 = b := by
    change (b + radix * y) % radix = b
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt lb]
  rw [Nat.and_mod_two_pow,u,v] at j
  have sx : append a x >>> 96 = x := by
    rw [Nat.shiftRight_eq_div_pow]
    change (a+radix*x)/radix = x
    rw [Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt la,zero_add]
  have sy : append b y >>> 96 = y := by
    rw [Nat.shiftRight_eq_div_pow]
    change (b+radix*y)/radix = y
    rw [Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt lb,zero_add]
  have high := congrArg (fun z => z >>> 96) e
  rw [shift,sx,sy] at high
  exact ⟨j.ge.trans (Nat.and_le_left (n:=a) (m:=b)),high⟩

variable {a b c d e f p q : ℕ × ℕ} {m : ℕ}

lemma carry (s : Sized p) (u : q.2 ≤ q.1 + m) :
    (paste p q).2 ≤ (paste p q).1 + append half m := by
  change p.2 + radix*q.2 ≤ p.1 + radix*q.1 + (half + radix*m)
  unfold Sized half at s
  unfold radix half
  omega


lemma peel {k l : ℕ} (s : Sized p) (u : q.2 ≤ q.1 + k) (hl : l < radix)
    (h : Holds (paste p q) (append half k) (append l m)) :
    l ≤ p.1+half-p.2 ∧ Holds q k m := by
  have t := h.2
  have eq : (paste p q).1 + append half k - (paste p q).2 =
      append (p.1+half-p.2) (q.1+k-q.2) := by
    change p.1 + radix*q.1 + (half+radix*k) - (p.2+radix*q.2) =
      p.1+half-p.2 + radix*(q.1+k-q.2)
    unfold Sized half at s
    unfold radix half
    omega
  rw [eq] at t
  have l1 : p.1+half-p.2 < radix := by
    unfold Sized half at s
    unfold half radix
    omega
  obtain ⟨a,b⟩ := digit l1 hl t
  exact ⟨a,u,b⟩

lemma last (h : Holds p half half) : p.2 ≤ p.1 := by
  have h1 : half ≤ p.1 + half - p.2 := h.2.ge.trans (Nat.and_le_left (n:=p.1+half-p.2) (m:=half))
  unfold half at h1
  omega

lemma take {k : ℕ} (s : Sized p) (u : q.2 ≤ q.1+k)
    (h : Holds (paste p q) (append half k) (append half m)) :
    p.2 ≤ p.1 ∧ Holds q k m := by
  obtain ⟨l,r⟩ := peel s u (by decide : half < radix) h
  exact ⟨by unfold half at l; omega,r⟩

lemma skip {k : ℕ} (s : Sized p) (u : q.2 ≤ q.1+k)
    (h : Holds (paste p q) (append half k) (append 0 m)) :
    Holds q k m := (peel s u (by decide : 0 < radix) h).2

def pack9 (a b c d e f g h i : ℕ × ℕ) :=
  paste a (paste b (paste c (paste d (paste e (paste f (paste g (paste h i)))))))

def compare (p : ℕ × ℕ) := Nat.beq (Nat.land (Nat.sub (p.1+guard) p.2) peaks) peaks

theorem unpack {g h i : ℕ × ℕ} (ha : Sized a) (hb : Sized b) (hc : Sized c) (hd : Sized d)
    (he : Sized e) (hf : Sized f) (hg : Sized g) (hh : Sized h) (hi : Sized i)
    (ok : Simd.compare (pack9 a b c d e f g h i) = true) :
    a.2 ≤ a.1 ∧ c.2 ≤ c.1 ∧ g.2 ≤ g.1 ∧ i.2 ≤ i.1 := by
  have ii : i.2 ≤ i.1 + half := by have := hi.2;omega
  have h1 := carry hh ii
  have g1 := carry hg h1
  have f1 := carry hf g1
  have e1 := carry he f1
  have d1 := carry hd e1
  have c1 := carry hc d1
  have b1 := carry hb c1
  have ok' : Holds (pack9 a b c d e f g h i)
      (append half (append half (append half (append half (append half (append half (append half (append half half))))))))
      (append half (append 0 (append half (append 0 (append 0 (append 0 (append half (append 0 half)))))))) := by
    rw [Simd.compare,Nat.beq_eq] at ok
    exact ⟨carry ha b1,ok⟩
  obtain ⟨a1,u⟩ := take ha b1 ok'
  obtain ⟨c2,u⟩ := take hc d1 (skip hb c1 u)
  obtain ⟨g2,u⟩ := take hg h1 (skip hf g1 (skip he f1 (skip hd e1 u)))
  exact ⟨a1,c2,g2,last (skip hh ii u)⟩
end MelissenBridge.Simd
