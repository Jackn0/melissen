import T.Fast7.Check2_2
import T.Fast7.Check2_3
import T.Fast7.Check2_5
import T.Fast7.Check2_6
import T.Fast7.Check2_7
import T.Fast7.Check2_8
import T.Fast7.Check2_9

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab2 : Lookup := (.pivot 0 (.pivot 456925292713833379388218488249122816 (.pivot 394616779644451130790026604416335872 b2_0 b2_1) (.pivot 10889513435633256482054275510882575319040 b2_2 (.pivot 43556568738025511247839681487524956471296 b2_3 b2_4))) (.pivot 0 (.pivot 0 b2_5 b2_6) (.pivot 5709039771941601432066373170015835141607260160 b2_7 (.pivot 0 b2_8 b2_9))))
private theorem ok2 : allBelow 7 (fun x => find x tab2) 7 (Polygon.begin 2) = true := by decide +kernel
theorem enter2 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 2) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab2 := (meet 0 (meet 456925292713833379388218488249122816 (meet 394616779644451130790026604416335872 (pb2_0 sol) (pb2_1 sol)) (meet 10889513435633256482054275510882575319040 (pb2_2 sol) (meet 43556568738025511247839681487524956471296 (pb2_3 sol) (pb2_4 sol)))) (meet 0 (meet 0 (pb2_5 sol) (pb2_6 sol)) (meet 5709039771941601432066373170015835141607260160 (pb2_7 sol) (meet 0 (pb2_8 sol) (pb2_9 sol)))))
  exact outer h ok2
end MelissenBridge.Graphs.C7.Fast
