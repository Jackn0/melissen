import Six.Tab6.Data10
import Six.Tab6.Data11

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
variable {p : ℕ → Prop}
private theorem vb11_0 : Tree.all (Tree.check 6 tab10) b11_0 = true := by decide +kernel
theorem step11 (h : Tree.every (Safe 6 p) tab10) : Tree.every (Safe 6 p) tab11 :=
  (Tree.layer h vb11_0)
theorem root11 (h : Tree.every (Safe 6 p) tab11) : Safe 6 p (start 1) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab6
