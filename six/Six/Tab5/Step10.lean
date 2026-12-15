import Six.Tab5.Data9
import Six.Tab5.Data10

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab5
variable {p : ℕ → Prop}
private theorem vb10_0 : Tree.all (Tree.check 5 tab9) b10_0 = true := by decide +kernel
theorem step10 (h : Tree.every (Safe 5 p) tab9) : Tree.every (Safe 5 p) tab10 :=
  (Tree.layer h vb10_0)
theorem root10 (h : Tree.every (Safe 5 p) tab10) : Safe 5 p (start 0) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab5
