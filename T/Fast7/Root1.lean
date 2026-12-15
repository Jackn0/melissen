import T.Fast7.Check1_2
import T.Fast7.Check1_4
import T.Fast7.Check1_5
import T.Fast7.Check1_6

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab1 : Lookup := (.pivot 43556631044637063626249622498648038309888 (.pivot 0 b1_0 (.pivot 10889419974606725176528343071937628471296 b1_1 b1_2)) (.pivot 713670125149498601656521450587473769847062528 (.pivot 0 b1_3 b1_4) (.pivot 0 b1_5 b1_6)))
private theorem ok1 : allBelow 7 (fun x => find x tab1) 8 (Polygon.begin 1) = true := by decide +kernel
theorem enter1 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 1) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab1 := (meet 43556631044637063626249622498648038309888 (meet 0 (pb1_0 sol) (meet 10889419974606725176528343071937628471296 (pb1_1 sol) (pb1_2 sol))) (meet 713670125149498601656521450587473769847062528 (meet 0 (pb1_3 sol) (pb1_4 sol)) (meet 0 (pb1_5 sol) (pb1_6 sol))))
  exact outer h ok1
end MelissenBridge.Graphs.C7.Fast
