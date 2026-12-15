import T.Tab8.Book
import T.Subgraphs

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8.Fast
open Malfatti MelissenBridge.Polygon
private def h0 : MapTo := (.hint 0 [])
def z0 : Front := ⟨0,[],8589934592⟩
private theorem v0 : verify 8 book h0 16 z0 = true := by decide +kernel
def b0_0 : Lookup := (.leaf z0)
theorem pb0_0 {T : Triangle} {B : ℝ} (sol : book.done (Solved 8 T B)) : invariant (Safe 8 (Target 8 T B)) b0_0 :=
  (verified (by decide) sol v0)
end MelissenBridge.Graphs.C8.Fast
