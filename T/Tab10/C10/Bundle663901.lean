import T.Tab10.C10.Page663901
import T.Tab10.C10.Page663959
import T.Tab10.C10.Page664016
import T.Tab10.C10.Page664066
import T.Tab10.C10.Page664131
import T.Tab10.C10.Page664174
import T.Tab10.C10.Page664221
import T.Tab10.C10.Page664282
import T.Tab10.C10.Page664340
import T.Tab10.C10.Page664404
import T.Tab10.C10.Page664458
import T.Tab10.C10.Page664511
import T.Tab10.C10.Page664567
import T.Tab10.C10.Page664663
import T.Tab10.C10.Page664736
import T.Tab10.C10.Page664811

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub663901 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub663901.done (Solved 10 T B) :=
  (Book.pair 664340 (Book.pair 664131 (Book.pair 664016 (Book.pair 663959 (okPart663901 o pay) (okPart663959 o pay)) (Book.pair 664066 (okPart664016 o pay) (okPart664066 o pay))) (Book.pair 664221 (Book.pair 664174 (okPart664131 o pay) (okPart664174 o pay)) (Book.pair 664282 (okPart664221 o pay) (okPart664282 o pay)))) (Book.pair 664567 (Book.pair 664458 (Book.pair 664404 (okPart664340 o pay) (okPart664404 o pay)) (Book.pair 664511 (okPart664458 o pay) (okPart664511 o pay))) (Book.pair 664736 (Book.pair 664663 (okPart664567 o pay) (okPart664663 o pay)) (Book.pair 664811 (okPart664736 o pay) (okPart664811 o pay)))))

end MelissenBridge.Graphs.C10
