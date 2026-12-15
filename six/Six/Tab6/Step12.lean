import Six.Tab6.Data11
import Six.Tab6.Data12

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
variable {p : ℕ → Prop}
private theorem vb12_0 : Tree.all (Tree.check 6 tab11) b12_0 = true := by decide +kernel
theorem step12 (h : Tree.every (Safe 6 p) tab11) : Tree.every (Safe 6 p) tab12 :=
  (Tree.layer h vb12_0)
theorem root12 (h : Tree.every (Safe 6 p) tab12) : Safe 6 p (start 0) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab6
