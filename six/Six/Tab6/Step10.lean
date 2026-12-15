import Six.Tab6.Data9
import Six.Tab6.Data10

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
variable {p : ℕ → Prop}
private theorem vb10_0 : Tree.all (Tree.check 6 tab9) b10_0 = true := by decide +kernel
theorem step10 (h : Tree.every (Safe 6 p) tab9) : Tree.every (Safe 6 p) tab10 :=
  (Tree.layer h vb10_0)
theorem root10 (h : Tree.every (Safe 6 p) tab10) : Safe 6 p (start 2) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab6
