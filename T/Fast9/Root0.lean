import T.Fast9.Unit0_2

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
private def table0 : Lookup := (.leaf f0_0)
private theorem test0 : allBelow 9 (fun u => find u table0) 0 (Polygon.begin 0) = true := by decide +kernel
theorem enter0 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) (Polygon.begin 0) := by
  have h : invariant (Safe 9 (Target 9 T B)) table0 := (joint0_0 sol)
  exact outer h test0
end MelissenBridge.Graphs.C9.Fast
