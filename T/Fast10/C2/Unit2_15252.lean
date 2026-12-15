import T.Tab10.Book
import T.Early

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10.Fast
open Malfatti MelissenBridge.Polygon
def z15250 : Front := ⟨4,[],4436810950998454683344469753856⟩
private theorem v15250 : MelissenBridge.Early.test 10 book 0x0 8 4 z15250 = true := by decide +kernel
def f2_195 : Front := ⟨4,[],4436810950998454683344469753856⟩
private def tab2_195 : Lookup := (.leaf z15250)
private theorem ok2_195 : allBelow 10 (fun u => find u tab2_195) 0 f2_195 = true := by decide +kernel
theorem joint2_195 {T : Triangle} {B : ℝ} (sol : book.done (Solved 10 T B)) : Safe 10 (Exclude.Reduced 10 T B) f2_195 := by
  have h : invariant (Safe 10 (Exclude.Reduced 10 T B)) tab2_195 := (MelissenBridge.Early.safe (by decide) sol v15250)
  exact outer h ok2_195
end MelissenBridge.Graphs.C10.Fast
