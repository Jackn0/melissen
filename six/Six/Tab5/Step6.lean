import Six.Tab5.Data5
import Six.Tab5.Data6

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab5
variable {p : ℕ → Prop}
private theorem vb6_0 : Tree.all (Tree.check 5 tab5) b6_0 = true := by decide +kernel
private theorem vb6_1 : Tree.all (Tree.check 5 tab5) b6_1 = true := by decide +kernel
theorem step6 (h : Tree.every (Safe 5 p) tab5) : Tree.every (Safe 5 p) tab6 :=
  (Tree.combine 1901487989821903147746153463808 (Tree.layer h vb6_0) (Tree.layer h vb6_1))
theorem root6 (h : Tree.every (Safe 5 p) tab6) : Safe 5 p (start 4) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab5
