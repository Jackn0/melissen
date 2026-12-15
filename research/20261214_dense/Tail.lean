/- Exact arithmetic consequences in EXTENSION.md and ALL_PHASES.md.
   Coefficients are cleared by multiplying by 30000.
   3 * 8.3 * 0.065 = 48555/30000.
   (14/3) * 8.3 * 0.014 = 16268/30000. -/

theorem first_dominates (p q : Nat) (hp : 0 < p) (low : q ≤ 4*p) (high : 2*p ≤ q) :
    60000*(q-p) < 48555*q := by
  omega

theorem pair_dominates (p q : Nat) (hq : 0 < q) :
    60000*(q-p) + 4800*q < (48555+16268)*q := by
  omega

theorem factors : (3*83*65*3 = 48555) ∧ (14*83*14 = 16268) := by decide

-- sqrt(0.9) is larger than 0.948.  This gives the strict slack for 0.83.
theorem secant_slack :
    948^2 * 10 < 9*1000^2 ∧ 1948*81*10 > 830*100*19 := by decide

theorem small_angle_exponents : 20*2 > 13*3 := by decide

#print axioms first_dominates
#print axioms pair_dominates
#print axioms factors
#print axioms secant_slack
#print axioms small_angle_exponents
