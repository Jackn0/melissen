import T.Fast8.Check8_0
import T.Fast8.Check8_2

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8.Fast
open Malfatti MelissenBridge.Polygon
def tab8 : Lookup := (.pivot 752679074564911176482807741555489178575182793539584 b8_0 (.pivot 0 b8_1 b8_2))
private theorem ok8 : allBelow 8 (fun x => find x tab8) 3 (Polygon.begin 8) = true := by decide +kernel
theorem enter8 {T : Triangle} {B : ℝ} (sol : book.done (Solved 8 T B)) : Safe 8 (Target 8 T B) (Polygon.begin 8) := by
  have h : invariant (Safe 8 (Target 8 T B)) tab8 := (meet 752679074564911176482807741555489178575182793539584 (pb8_0 sol) (meet 0 (pb8_1 sol) (pb8_2 sol)))
  exact outer h ok8
end MelissenBridge.Graphs.C8.Fast
