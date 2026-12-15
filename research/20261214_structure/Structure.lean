/-
  Arithmetic checks for the geometry in REPORT.md.
  For rational lengths, clear a common denominator before the gap test.
  Only integer consequences, not circle-packing or analytic theorems.
-/

theorem blocked_segment (a r b h : Nat) (ha : 0 < a) (hr : a ≤ r)
    (hb : a ≤ b) (hh : 2*h ≤ a) :
    2*r*h + h*h < 2*r*b := by
  have h1 : 2*r*h ≤ r*b := by
    rw [Nat.mul_comm 2 r, Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ (by omega)
  have h2 : h*h < r*b := by
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right h (show h ≤ r by omega))
      (Nat.mul_lt_mul_of_pos_left (show h < b by omega) (show 0 < r by omega))
  rw [Nat.mul_assoc 2 r b]
  omega

-- If the true optimum has at least the benchmark score, the loss is bounded.
-- The benchmark cancels before this integer statement is used.
theorem exceptions (m : Nat) (h : m ≤ (10^331 + 10^8) * 10^180) :
    m < 10^512 := by
  exact Nat.lt_of_le_of_lt h (by decide)

theorem block_bound (outside bad localCount : Nat)
    (ho : outside ≤ 10^330) (hb : bad < 10^512) (hl : localCount < 10^26) :
    outside + bad + localCount + 3 < 10^600 := by
  omega

-- A linear deficit over an increasingly long comparison window cannot
-- be paid by a bounded error if all exceptional blocks are too small.
theorem linear_deficit (c len cost err : Nat) (defect : len ≤ c * cost + err)
    (large : 2 * err ≤ len) : len ≤ 2 * c * cost := by
  rw [Nat.mul_assoc]
  omega

#print axioms blocked_segment
#print axioms exceptions
#print axioms block_bound
#print axioms linear_deficit
