import T.Tab9.C7.Page466149
import T.Tab9.C7.Page466194
import T.Tab9.C7.Page466236
import T.Tab9.C7.Page466282
import T.Tab9.C7.Page466355
import T.Tab9.C7.Page466398
import T.Tab9.C7.Page466435
import T.Tab9.C7.Page466477
import T.Tab9.C7.Page466508
import T.Tab9.C7.Page466545
import T.Tab9.C7.Page466585
import T.Tab9.C7.Page466603
import T.Tab9.C7.Page466634
import T.Tab9.C7.Page466662
import T.Tab9.C7.Page466680
import T.Tab9.C7.Page466713

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub466149 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub466149.done (Solved 9 T B) :=
  (Book.pair 466508 (Book.pair 466355 (Book.pair 466236 (Book.pair 466194 (okPart466149 o pay) (okPart466194 o pay)) (Book.pair 466282 (okPart466236 o pay) (okPart466282 o pay))) (Book.pair 466435 (Book.pair 466398 (okPart466355 o pay) (okPart466398 o pay)) (Book.pair 466477 (okPart466435 o pay) (okPart466477 o pay)))) (Book.pair 466634 (Book.pair 466585 (Book.pair 466545 (okPart466508 o pay) (okPart466545 o pay)) (Book.pair 466603 (okPart466585 o pay) (okPart466603 o pay))) (Book.pair 466680 (Book.pair 466662 (okPart466634 o pay) (okPart466662 o pay)) (Book.pair 466713 (okPart466680 o pay) (okPart466713 o pay)))))

end MelissenBridge.Graphs.C9
