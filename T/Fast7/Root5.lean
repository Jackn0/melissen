import T.Fast7.Check5_1
import T.Fast7.Check5_3
import T.Fast7.Check5_4
import T.Fast7.Check5_5

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab5 : Lookup := (.pivot 24500678305445466417803877235369453813760 (.pivot 2042042088029717036216873256724543307776 b5_0 (.pivot 7486559958764717944594818576377576423424 b5_1 b5_2)) (.pivot 802828869189190462802650668131680705360953344 b5_3 (.pivot 0 b5_4 b5_5)))
private theorem ok5 : allBelow 7 (fun x => find x tab5) 4 (Polygon.begin 5) = true := by decide +kernel
theorem enter5 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 5) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab5 := (meet 24500678305445466417803877235369453813760 (meet 2042042088029717036216873256724543307776 (pb5_0 sol) (meet 7486559958764717944594818576377576423424 (pb5_1 sol) (pb5_2 sol))) (meet 802828869189190462802650668131680705360953344 (pb5_3 sol) (meet 0 (pb5_4 sol) (pb5_5 sol))))
  exact outer h ok5
end MelissenBridge.Graphs.C7.Fast
