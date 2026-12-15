import Six.Tab5.Data8
import Six.Tab5.Data9

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab5
variable {p : ℕ → Prop}
private theorem vb9_0 : Tree.all (Tree.check 5 tab8) b9_0 = true := by decide +kernel
theorem step9 (h : Tree.every (Safe 5 p) tab8) : Tree.every (Safe 5 p) tab9 :=
  (Tree.layer h vb9_0)
theorem root9 (h : Tree.every (Safe 5 p) tab9) : Safe 5 p (start 1) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab5
