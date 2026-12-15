import Six.Tab6.Data8
import Six.Tab6.Data9

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
variable {p : ℕ → Prop}
private theorem vb9_0 : Tree.all (Tree.check 6 tab8) b9_0 = true := by decide +kernel
theorem step9 (h : Tree.every (Safe 6 p) tab8) : Tree.every (Safe 6 p) tab9 :=
  (Tree.layer h vb9_0)
theorem root9 (h : Tree.every (Safe 6 p) tab9) : Safe 6 p (start 3) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab6
