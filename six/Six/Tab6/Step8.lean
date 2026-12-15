import Six.Tab6.Data7
import Six.Tab6.Data8

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
variable {p : ℕ → Prop}
private theorem vb8_0 : Tree.all (Tree.check 6 tab7) b8_0 = true := by decide +kernel
private theorem vb8_1 : Tree.all (Tree.check 6 tab7) b8_1 = true := by decide +kernel
theorem step8 (h : Tree.every (Safe 6 p) tab7) : Tree.every (Safe 6 p) tab8 :=
  (Tree.combine 1901487989821903147746153463808 (Tree.layer h vb8_0) (Tree.layer h vb8_1))
theorem root8 (h : Tree.every (Safe 6 p) tab8) : Safe 6 p (start 4) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab6
