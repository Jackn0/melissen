import Lean
/- Kernel-checked discrete implications. No dependence on mathlib.
   Integers represent numerators with a common positive denominator.
   The geometric inequalities providing the hypotheses are NOT imported. -/
namespace Melissen

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

def excess (x t : Nat) := x - t
def value (xs : List Nat) (t : Nat) :=
  total (xs.map (fun x => excess x t))

theorem excessBound (xs : List Nat) (t : Nat) :
    total xs ≤ xs.length * t + value xs t := by
  induction xs with
  | nil => simp [value, total]
  | cons x xs ih =>
    simp only [total, List.length_cons, Nat.succ_mul]
    have eq : value (x :: xs) t = x - t + value xs t := by
      simp [value, excess, total]
    omega

theorem excessEquality (xs : List Nat) (t : Nat)
    (h : ∀ x ∈ xs, t ≤ x) :
    total xs = xs.length * t + value xs t := by
  induction xs with
  | nil => simp [value, total]
  | cons x xs ih =>
    have hx := h x (List.mem_cons_self _ _)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [total, List.length_cons, Nat.succ_mul]
    have eq : value (x :: xs) t = x - t + value xs t := by
      simp [value, excess, total]
    omega

theorem comparePrefix (P G : List Nat) (t : Nat)
    (n : P.length = G.length) (hg : ∀ x ∈ G, t ≤ x)
    (dom : value P t ≤ value G t) :
    total P ≤ total G := by
  have a := excessBound P t
  have b := excessEquality G t hg
  rw [n] at a
  omega

-- Aggregate the seven local wall/pure-face comparisons after matching.
theorem paired (k b j cost loss : Nat)
    (bj : j ≤ b)
    (localSum : (k + 8)*b ≤ cost + (k + 10)*j)
    (corners : loss + 10*j ≤ 8*b) :
    loss ≤ cost := by
  have hk := Nat.mul_le_mul_left k bj
  rw [Nat.add_mul, Nat.add_mul] at localSum
  omega

-- A negative minimum cannot pass a mixed comparison.
theorem mix (D W d h : Int)
    (neg : d < 0) (subunit : W < D)
    (minimum : W*d ≤ h) (certificate : h ≤ D*d) : False := by
  have p := Int.mul_pos (show 0 < D-W by omega) (show 0 < -d by omega)
  rw [Int.mul_neg, Int.sub_mul] at p
  omega

-- W=2^36. The lower slope cutoff is positive and the two ranges overlap.
theorem endpoint :
    (0 < (2^36 : Nat) / 100) ∧
    ((2^26 : Nat) / 5000) * 5000 ≤ 2^26 ∧
    (2^36 : Nat) ≤ ((2^36+4999)/5000) * 5000 ∧
    (2^52 : Nat)/81*81 ≤ 2^52 ∧ (2^72 : Nat)/81*81 ≤ 2^72 ∧
    141421^2 < (2 : Nat)*100000^2 ∧ (2 : Nat)*100000^2 < 141422^2 := by
  decide

-- Second strip pattern at t^2 = 1/81. Use sqrt(2)>141421/100000.
-- -3/2 - 4*(17-12*sqrt(2)) + 9*sqrt(2)/8 + (7-3*sqrt(2))/81.
theorem secondPattern :
    (12+4*17*8 : Nat)*81*100000 + 3*8*141421 <
    (4*12*8+9)*81*141421 + 7*8*100000 := by decide

#print axioms excessBound
#print axioms excessEquality
#print axioms comparePrefix
#print axioms paired
#print axioms mix
#print axioms endpoint
#print axioms secondPattern
end Melissen

