import T.Tab10.C3.Page202033
import T.Tab10.C3.Page202090
import T.Tab10.C3.Page202160
import T.Tab10.C3.Page202222
import T.Tab10.C3.Page202274
import T.Tab10.C3.Page202301
import T.Tab10.C3.Page202348
import T.Tab10.C3.Page202419
import T.Tab10.C3.Page202483
import T.Tab10.C3.Page202553
import T.Tab10.C3.Page202617
import T.Tab10.C3.Page202699
import T.Tab10.C3.Page202776
import T.Tab10.C3.Page202862
import T.Tab10.C3.Page202933
import T.Tab10.C3.Page202996

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub202033 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub202033.done (Solved 10 T B) :=
  (Book.pair 202483 (Book.pair 202274 (Book.pair 202160 (Book.pair 202090 (okPart202033 o pay) (okPart202090 o pay)) (Book.pair 202222 (okPart202160 o pay) (okPart202222 o pay))) (Book.pair 202348 (Book.pair 202301 (okPart202274 o pay) (okPart202301 o pay)) (Book.pair 202419 (okPart202348 o pay) (okPart202419 o pay)))) (Book.pair 202776 (Book.pair 202617 (Book.pair 202553 (okPart202483 o pay) (okPart202553 o pay)) (Book.pair 202699 (okPart202617 o pay) (okPart202699 o pay))) (Book.pair 202933 (Book.pair 202862 (okPart202776 o pay) (okPart202862 o pay)) (Book.pair 202996 (okPart202933 o pay) (okPart202996 o pay)))))

end MelissenBridge.Graphs.C10
