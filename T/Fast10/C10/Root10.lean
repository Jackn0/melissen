import T.Fast10.C10.Unit10_49451
import T.Fast10.C10.Unit10_j0

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10.Fast
open Malfatti MelissenBridge.Polygon
private def table10 : Lookup := (.leaf f10_0)
private theorem test10 : allBelow 10 (fun u => find u table10) 0 (Polygon.begin 10) = true := by decide +kernel
theorem enter10 {T : Triangle} {B : ℝ} (sol : book.done (Solved 10 T B)) : Safe 10 (Exclude.Reduced 10 T B) (Polygon.begin 10) := by
  have h : invariant (Safe 10 (Exclude.Reduced 10 T B)) table10 := (joint10_0 sol)
  exact outer h test10
end MelissenBridge.Graphs.C10.Fast
