import T.Fast9.Unit9_46584
import T.Fast9.Unit9_46648
import T.Fast9.Unit9_46702
import T.Fast9.Unit9_j0

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
private def table9 : Lookup := (.leaf f9_0)
private theorem test9 : allBelow 9 (fun u => find u table9) 0 (Polygon.begin 9) = true := by decide +kernel
theorem enter9 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) (Polygon.begin 9) := by
  have h : invariant (Safe 9 (Target 9 T B)) table9 := (joint9_0 sol)
  exact outer h test9
end MelissenBridge.Graphs.C9.Fast
